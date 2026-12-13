# 客户端主导·服务端对齐开发计划

> 目标：以 `client/src/` 为唯一真理源，重构 `server/` 使其完全对齐客户端逻辑与数据  
> 原则：**客户端不改、服务端全改、数据单向流 (客户端 → 服务端)**

---

## 📅 总体里程碑

| 阶段 | 时间窗 | 核心交付 | 验收标准 |
|------|--------|----------|----------|
| **M1 数据统一** | 1-2 天 | XML→JSON 生成管线、统一数据源 | 客户端/服务端读同一份 JSON，零差异 |
| **M2 协议补全** | 2-3 天 | 任务、战斗、掉落、属性同步协议 | 客户端全流程无 UNHANDLED，日志零报错 |
| **M3 状态权威** | 2-3 天 | 服务端持久化 GameState、验证关键动作 | 断线重连状态不丢、作弊无效 |
| **M4 体验打磨** | 1-2 天 | 启动脚本、日志、异常兜底、文档 | `start-all.bat` 一键跑通、零手工配置 |

**预计总工期：6-10 天**

---

## 🎯 M1 数据统一 (第 1-2 天)

### 目标
消除 **Schema 不匹配** - 客户端 JSON 与服务端 XML 双源问题。

### 任务清单

| # | 任务 | 产出文件 | 备注 |
|---|------|----------|------|
| 1.1 | 编写 `tools/xml2json.js` 解析 `server/config/*.xml` | `tools/xml2json.js` | 复用 `gameproto.js` 现有 XML 解析正则 |
| 1.2 | 生成统一数据文件到 `shared/data/` | `shared/data/items_nor.json`<br>`shared/data/items_attire.json`<br>`shared/data/monsters.json`<br>`shared/data/npcs.json`<br>`shared/data/dialogs.json`<br>`shared/data/shops.json`<br>`shared/data/tasks.json`<br>`shared/data/shopProducts.json` | 目录结构见下 |
| 1.3 | 修改 `server/gameproto.js` 读取 `shared/data/*.json` | 替换所有 `fs.readFileSync(...xml)` | 删除 `ITEM_PRICES`、`ITEM_EQUIP_PARTS` 等 Map 构建逻辑 |
| 1.4 | 修改 `client/build.cmd` 复制 `shared/data/` 到 `client/build/data/` | 客户端运行时读 `DataStore.as` 加载同一份 JSON | 保持 `Models.loadFromJson()` 逻辑不变 |
| 1.5 | 删除 `server/config/*.xml` 读取代码 | 精简 `gameproto.js` ~300 行 | 保留 `Server.xml`/`gf.xml`/`dll.xml` (服务器配置类) |

### 目录结构
```
gfp-loc/
├── shared/
│   └── data/                    # 统一数据源 (单一真理源)
│       ├── items_nor.json
│       ├── items_attire.json
│       ├── monsters.json
│       ├── npcs.json
│       ├── dialogs.json
│       ├── shops.json
│       ├── tasks.json
│       └── shopProducts.json
├── client/
│   ├── src/
│   └── build/
│       └── data/ → ../../shared/data/  (构建时复制)
└── server/
    └── gameproto.js  →  require('../../shared/data/...')
```

### 验收
```bash
# 运行对比脚本
node tools/verify-data-parity.js
# 输出: "ALL OK: 8 files, 0 diffs"
```

---

## 🎯 M2 协议补全 (第 3-5 天)

### 目标
实现客户端**全流程所需**的服务端协议处理器，消除 `UNHANDLED`。

### 优先级矩阵

| 优先级 | 协议 | 客户端调用点 | 服务端实现内容 |
|--------|------|-------------|----------------|
| **P0** | `TASK_SYNC` (新) | 登录后、打开任务面板、任务变更时 | 全量下发 `tasksAccepted`/`tasksDone`/`taskProgress` |
| **P0** | `2201 TASK_ACCEPT` | `DialogPanel.as:acceptTask()` | 校验前置任务、写入 `taskState`、返回任务 ID |
| **P0** | `2202 TASK_COMPLETE` | `DialogPanel.as:completeTask()` | 校验完成条件、发放奖励 (钱/经验/物品)、标记完成 |
| **P0** | `2203 TASK_GET_BUF` | 客户端定时轮询 | 返回当前任务进度缓冲区 (≥4 字节) |
| **P0** | `2001 MAP_ENTER` | `Main.as:loadMapScene()` | 下发地图 ID、出生坐标、NPC 列表、怪物刷新点 |
| **P0** | `2052 GET_MORE_USERINFO` | 登录、进图、属性面板 | 下发含装备加成的最终属性 (HP/ATK/DEF/等级/经验) |
| **P1** | `2454 ACTION_SKILL` | `Player.as:tryAttack()` | 接收攻击指令、服务端判定命中、广播 `2512` 伤害 + `2505` 结算 |
| **P1** | `2507 MONSTER_ATTACK` | 怪物 AI | 服务端主动推送怪物攻击帧 (替代存根定时器) |
| **P1** | `2457 ITEM_PICKUP` | `Main.as:onMonsterKilled()` | 击杀后服务端推送掉落物品、客户端拾取确认 |
| **P1** | `2605 BAG_GETITEM` | 打开背包 | 合并返回 `PURCHASED` + 掉落拾取 + 任务奖励物品 |
| **P1** | `2606 BAG_GETEQUIP` | 打开装备面板 | 合并返回基础装备 + 购买装备 + 穿戴状态 |
| **P2** | `2604 CHANGE_CLOTH` | `InventoryPanel.as:equip/unequip` | 更新 `EQUIPPED`、重算属性、触发 2052 变更通知 |
| **P2** | `2609 BAG_USEMEDICINE` | `InventoryPanel.as:usePotion()` | 扣减物品、回血/加蓝、返回剩余数量 |
| **P2** | `2601/2602 BUY_ITEM/EQUIP` | `ShopPanel.as:buy()` | 扣钱、加物品/装备、持久化 |

### 新增协议设计：`TASK_SYNC` (建议 cmdID = 2210)

```javascript
// 请求: 无体
// 响应: TaskSyncInfo
//   u32 acceptedCount
//   acceptedCount × (u32 taskId, u32 progress)
//   u32 doneCount
//   doneCount × u32 taskId
```

### 实现位置
- `server/gameproto.js` → `handlers` 对象新增上述 cmdID
- `server/gameproto.js` → 新增 `taskState` 持久化模块 (`task_state.json`)
- `server/stub.js` → 处理游戏服连接时的加密帧路由

### 验收
```bash
# 启动服务端，客户端跑完 Demo 模式 (start-all.bat)
# 检查 stub.log: 
#   - 无 "UNHANDLED cmd=2201/2202/2454/2457"
#   - 有 "S>C cmd=2210 TASK_SYNC len=XX"
#   - 任务 4→6→7 完整流程可跑通
```

---

## 🎯 M3 状态权威 (第 6-8 天)

### 目标
服务端成为**唯一状态权威**，客户端变为「预测 + 校正」模式。

### 核心模块

| 模块 | 文件 | 职责 |
|------|------|------|
| **GameState 持久化** | `server/gamestate.js` (新) | 加载/保存 `shared/data/game_state_<userID>.json` |
| **战斗权威** | `server/combat.js` (新) | 怪物 HP、位置、AI、伤害判定、掉落计算 |
| **任务引擎** | `server/taskengine.js` (新) | 任务链定义、前置校验、完成判定、奖励发放 |
| **属性计算器** | `server/statcalc.js` (新) | 基础属性 + 装备加成 + 等级成长 = 最终属性 |

### 数据流向

```
客户端 (预测)                          服务端 (权威)
    │                                      │
    ├─ 2454 ACTION_SKILL (技能、目标) ───►│
    │                                      ├─ 校验距离、CD、资源
    │                                      ├─ 计算伤害、暴击、闪避
    │                                      ├─ 扣减怪物 HP
    │                                      ├─ 判定击杀 → 计算掉落/经验/钱
    │                                      ├─ 更新任务进度
    │                                      └─ 广播:
    │                                        ├─ 2512 BRUISE (伤害飘字)
    │                                        ├─ 2505 FIGHT_AWARD (击杀结算: exp/money/items)
    │                                        ├─ 2457 ITEM_PICKUP (掉落物品)
    │                                        └─ 2052 GET_MORE_USERINFO (属性变更)
    │                                      │
    ◄── 2512/2505/2457/2052 ──────────────┤
    │                                      │
    └─ 校正本地状态 (HP、怪物死亡、掉落) ───┘
```

### 关键改动

| 文件 | 变更 |
|------|------|
| `server/stub.js` | 移除 `battleState` 本地模拟，改调 `combat.js` |
| `server/gameproto.js` | 2052 返回 `statcalc.computeFinalStats(state)` |
| `server/gameproto.js` | 2605/2606 读取 `gamestate.getInventory()` |
| `server/gamestate.js` | 定时/事件驱动 `fs.writeFileSync()` (防丢档) |

### 验收
- 杀怪、掉落、升级、任务完成**断电重启后不丢**
- 客户端修改内存 (CE 等) 无法改变服务端判定结果
- 多客户端连接同一账号 (后续扩展) 状态一致

---

## 🎯 M4 体验打磨 (第 9-10 天)

### 任务清单

| # | 任务 | 产出 |
|---|------|------|
| 4.1 | 完善 `start-all.bat` / `start-all.ps1` | 一键启动、端口冲突检测、进程守护 |
| 4.2 | 统一日志格式 + 分级 | `server/logger.js`、客户端 `ExternalInterface` 接管 |
| 4.3 | 异常兜底 | 协议解析失败不崩、资源 404 自动代理、TCP 断线重连 |
| 4.4 | 配置文件外部化 | `server/config/server.yaml` (端口、CDN、数据路径) |
| 4.5 | 更新 `README.md` | 架构图、数据流向、开发/调试指南 |
| 4.6 | 编写 `tools/verify-protocol.js` | 自动化协议覆盖率检查 |

### 启动脚本增强

```bat
@echo off
REM start-all.bat 增强版
title 功夫派离线版 - 统一启动器

REM 1. 环境检查
call setup-env.bat >nul 2>&1
if not defined FLEXSDK (echo [ERR] FLEXSDK 未配置 & pause & exit /b 1)
if not defined JAVA_HOME (echo [ERR] JAVA_HOME 未配置 & pause & exit /b 1)

REM 2. 编译客户端 (增量)
cd /d %~dp0client
if not exist build\Main.swf call build.cmd

REM 3. 启动服务端 (后台)
cd /d %~dp0server
start "GFP-Server" cmd /c "node server.js 8001 8000"

REM 4. 等待端口就绪
:WAIT
timeout /t 1 >nul
powershell -c "Test-NetConnection 127.0.0.1 -Port 8000" | find "True" >nul || goto WAIT

REM 5. 启动客户端
start "GFP-Client" "http://127.0.0.1:8000/game.html"

echo [OK] 全栈启动完成
echo   资源服务器: http://127.0.0.1:8000
echo   协议存根:   127.0.0.1:8001
echo.
echo 按任意键关闭所有进程...
pause >nul
taskkill /f /fi "WINDOWTITLE eq GFP-Server*"
taskkill /f /fi "WINDOWTITLE eq GFP-Client*"
```

---

## 🛠️ 辅助工具清单 (并行开发)

| 工具 | 用途 | 优先级 |
|------|------|--------|
| `tools/xml2json.js` | M1 核心 | P0 |
| `tools/verify-data-parity.js` | M1 验收 | P0 |
| `tools/verify-protocol.js` | M2/M4 验收 | P1 |
| `tools/generate-task-chain.js` | 从 `GameConfig.TASK_CHAIN` 生成服务端任务定义 | P1 |
| `tools/extract-client-protocols.js` | 静态扫描 AS3 发送的所有 cmdID | P1 |

---

## 📋 逐日执行检查表

### Day 1 (M1)
- [ ] 创建 `shared/data/` 目录
- [ ] 编写 `xml2json.js` 解析 8 个 XML
- [ ] 生成 8 个 JSON 到 `shared/data/`
- [ ] 修改 `gameproto.js` 读 JSON
- [ ] 修改 `build.cmd` 复制数据
- [ ] 运行 `verify-data-parity.js` ✅

### Day 2 (M1 收尾 + M2 开始)
- [ ] 删除 `gameproto.js` 中 XML 解析代码
- [ ] 设计 `TASK_SYNC` 协议结构
- [ ] 创建 `server/taskengine.js` 框架
- [ ] 实现 `2201/2202/2203/2210` handlers

### Day 3 (M2 战斗/地图)
- [ ] 创建 `server/combat.js` 框架
- [ ] 实现 `2001 MAP_ENTER` 下发 NPC/怪物刷新点
- [ ] 实现 `2454 ACTION_SKILL` → 伤害判定
- [ ] 实现 `2507 MONSTER_ATTACK` 服务端主动推送
- [ ] 实现 `2457 ITEM_PICKUP` 掉落推送

### Day 4 (M2 背包/属性)
- [ ] 实现 `2052 GET_MORE_USERINFO` 含装备加成
- [ ] 创建 `server/statcalc.js` 属性计算器
- [ ] 实现 `2605/2606` 合并返回
- [ ] 实现 `2604/2609/2601/2602` 装备/物品操作

### Day 5 (M2 联调)
- [ ] `start-all.bat` 跑通 Demo 模式
- [ ] 修复所有 `UNHANDLED`
- [ ] 任务 4→6→7 完整流程验证

### Day 6 (M3 状态持久化)
- [ ] 创建 `server/gamestate.js` (JSON 文件存储)
- [ ] 重构 `taskengine/combat/statcalc` 读写 `gamestate`
- [ ] 实现定时保存 + 关键事件保存

### Day 7 (M3 权威校验)
- [ ] 客户端预测 + 服务端校正流程联调
- [ ] 作弊测试 (修改内存 HP/钱/经验 → 服务端拦截)
- [ ] 断电重启状态恢复测试

### Day 8 (M3 收尾 + M4 开始)
- [ ] 优化存储性能 (批量写入、增量)
- [ ] 完善异常处理、日志分级

### Day 9 (M4 打磨)
- [ ] 重写 `start-all.bat` / `start-all.ps1`
- [ ] 配置外部化 `server.yaml`
- [ ] 统一日志系统

### Day 10 (M4 验收交付)
- [ ] 运行 `verify-protocol.js` 100% 覆盖
- [ ] 更新 `README.md` 架构文档
- [ ] 录制演示视频 / 截图
- [ ] 标记 Release v1.0

---

## 🚨 风险与对策

| 风险 | 影响 | 对策 |
|------|------|------|
| AS3 客户端协议细节未文档化 | 协议实现偏差 | 优先跑 Demo 捕获真实帧、参考 `diag-login.js` |
| 经验曲线差异导致等级不同步 | 升级显示异常 | M2 强制对齐 `GameConfig.expToNext()` 与 `EXP_TM_ARR` |
| 怪物 AI 客户端/服务端行为不一致 | 走位/攻击不同步 | 服务端权威位置，客户端仅渲染插值 |
| `SharedObject` 与 JSON 双写冲突 | 存档损坏 | M3 后客户端改为只读服务端状态、本地仅缓存 |
| 资源 SWF 缺失导致客户端报错 | 无法进入游戏 | `server.js` CDN 代理已完善、保留 |

---

## 📦 交付物清单

| 交付物 | 位置 | 说明 |
|--------|------|------|
| 统一数据源 | `shared/data/*.json` | 8 个核心数据文件 |
| 数据生成工具 | `tools/xml2json.js` | 可复用、可增量 |
| 服务端核心模块 | `server/gamestate.js`<br>`server/combat.js`<br>`server/taskengine.js`<br>`server/statcalc.js` | 单一职责、可测试 |
| 协议处理器 | `server/gameproto.js::handlers` | 覆盖客户端 100% 调用 |
| 启动脚本 | `start-all.bat` / `start-all.ps1` | 一键全栈 |
| 验收工具 | `tools/verify-*.js` | CI 可集成 |
| 架构文档 | `README.md` / `DEVELOPMENT_PLAN.md` | 维护指南 |

---

## ✅ 完成定义 (Definition of Done)

> 当满足**所有**条件时，项目视为「客户端主导·服务端对齐」完成：

1. **数据零差异** - `verify-data-parity.js` 通过
2. **协议零 UNHANDLED** - `stub.log` 无 `UNHANDLED` 记录 (除明确忽略的社交/PvP 协议)
3. **全流程可玩** - `start-all.bat` → 进游戏 → 完成任务链 4→6→7 → 关闭 → 重启 → 状态完整保留
4. **作弊无效** - 客户端内存修改 HP/钱/经验/物品，服务端判定不受影响
5. **一键启动** - 无需手工配置环境变量、端口、路径
6. **文档齐全** - 新开发者阅读 `README.md` 可在 10 分钟内跑通并理解架构

---

## 🔗 相关文档

- `CLIENT_SERVER_COMPARISON.md` - 现状对比基线
- `README.md` - 运行指南 (待更新)
- `OFFLINE-PROGRESS.md` - 历史里程碑记录

---

> **执行建议**：按 Day 1-10 顺序执行，每日下班前运行验收脚本。遇阻塞优先解除依赖 (如 XML 解析先行)。M1/M2 可并行由两人分工 (数据管线 / 协议实现)。