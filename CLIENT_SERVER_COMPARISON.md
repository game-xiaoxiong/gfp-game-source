# 客户端 vs 服务端 功能对比文档

> 基于 `client/src/` (AS3) 与 `server/` (Node.js) 代码库的完整分析  
> 生成时间：2026-12-13

---

## 📋 目录

1. [核心架构差异](#核心架构差异)
2. [❌ 客户端有、服务端缺失的关键功能](#-客户端有服务端缺失的关键功能)
3. [⚠️ 部分实现/不一致的功能](#️-部分实现不一致的功能)
4. [✅ 服务端有、客户端缺失的功能](#-服务端有客户端缺失的功能)
5. [📊 数据 Schema 不匹配](#-数据-schema-不匹配)
6. [🎯 优先修复建议](#-优先修复建议)
7. [💡 架构建议](#-架构建议)

---

## 核心架构差异

| 维度 | 客户端 (AS3) | 服务端 (Node.js) |
|------|-------------|-----------------|
| **运行模式** | 单机完整游戏循环 | 协议存根 + 状态持久化 |
| **游戏逻辑** | 本地全部实现 (移动、战斗、任务、掉落) | 仅处理协议帧，无游戏循环 |
| **状态存储** | `SharedObject` (Flash 本地存储) | JSON 文件 (`inventory.json`, `growth.json` 等) |
| **数据来源** | JSON 文件 (`items_nor.json`, `tasks.json` 等) | XML 配置 (`items_nor.xml`, `dll.xml` 等) |
| **网络协议** | TCP 二进制帧 (18 字节头 + 加密体) | 同协议，实现 200+ 处理器 |

---

## ❌ 客户端有、服务端缺失的关键功能

### 1. 战斗系统
| 客户端实现 (`Main.as`, `Player.as`, `Monster.as`) | 服务端现状 |
|---------------------------------------------------|-----------|
| 实时战斗：玩家攻击、怪物 AI、命中检测、伤害计算 | **仅存根**：2507 怪物攻击定时器（伪造），无技能系统 |
| 怪物 AI：仇恨范围、追击、近战攻击、死亡动画 | **存根**：基础 HP 跟踪，无寻路 |
| 战斗状态：`inDungeon`、玩家死亡 → 回城复活 | **部分**：2404 FIGHT_BEGIN、2456 STAGE_QUIT |

### 2. 地图/场景管理
| 客户端实现 | 服务端现状 |
|-----------|-----------|
| 双地图：主城(1)、副本(2) + SWF 加载 | **无** - 服务端无地图概念 |
| NPC 布局来源 `GameConfig.NPCS` | **无** - NPC 仅在存根作为对话处理器 |
| 摄像机跟随、实体层管理 | **无** |

### 3. 任务链 (4→6→7)
| 客户端实现 (`Main.as`, `DialogPanel.as`, `TaskPanel.as`) | 服务端现状 |
|----------------------------------------------------------|-----------|
| 完整任务链：接取→收集/击杀/对话→完成→奖励 | **仅存根**：2201 TASK_ACCEPT、2202 TASK_COMPLETE 返回空体 |
| 进度追踪：`state.tasksAccepted`、`state.tasksDone`、`state.taskProgress` | **无** |
| 物品收集追踪 (徽章 1500063、琥珀 100611) | **无** |

### 4. 掉落/战利品系统
| 客户端实现 (`Main.as:onMonsterKilled`) | 服务端现状 |
|----------------------------------------|-----------|
| 击杀掉落：药水、徽章、护甲、琥珀 (按概率) | **部分**：2186 TRIGGER_BOX 给 1 药水、2457 ITEM_PICKUP |
| 击杀获得金钱/经验 + 升级判定 | **无** |

### 5. 角色成长
| 客户端实现 (`GameConfig.as`, `GameState.as`) | 服务端现状 (`gameproto.js`) |
|---------------------------------------------|----------------------------|
| 升级曲线：`LEVEL_EXP_BASE + n²×LEVEL_EXP_GROWTH` | **不同**：使用官方 `EXP_TM_ARR` 经验表 |
| 每级属性成长 (HP/ATK/DEF) | **无** - 存根固定 300 HP、10 ATK |
| 装备属性来自 `Models.attires` | **部分**：2606 BAG_GETEQUIP 返回装备列表 |

---

## ⚠️ 部分实现/不一致的功能

### 6. 背包/物品系统
| 功能 | 客户端 | 服务端 | 差异 |
|------|--------|--------|------|
| 普通物品定义 | `items_nor.json` → `Models.items` | `items_nor.xml` → `ITEM_PRICES` Map | **Schema 不同**：客户端 JSON、服务端 XML |
| 装备定义 | `items_attire.json` → `Models.attires` | `items_attire.xml` → `ITEM_EQUIP_PARTS` Map | **数据源不同** |
| 商品列表 | `shopProducts.json` → `Models.shopProducts` | `store_item_map.json` → `STORE_MAP` | **来源不同** |
| 使用/穿戴逻辑 | `state.usePotion()`、`state.equip()` | 2609 BAG_USEMEDICINE、2604 CHANGE_CLOTH | **部分匹配** |
| 强化材料 | 未区分 | `isStrengthenMaterial()` 过滤器 | **服务端更详细** |

### 7. 技能系统
| 客户端 | 服务端 |
|--------|--------|
| AS3 中**无可见技能系统** | 2702 SKILL_LIST 返回 6 个硬编码技能 (100801-100806) |
| | 2701 SKILL_QUICK、2704 LEARN_SKILL 已实现 |

### 8. 召唤兽/伙伴
| 客户端 | 服务端 |
|--------|--------|
| **无** | 完整系统：孵化(2301)、进化(2307)、喂养(2303)、超进化(2323) |
| | 持久化状态在 `summon.json` |

### 9. 日常活动
| 客户端 | 服务端 |
|--------|--------|
| **无** | 2209 DAILY_ACTIVITY、2261 BATCH_DAILY_ACTIVITY (含领取限制) |

---

## ✅ 服务端有、客户端缺失的功能 (MMO 系统)

| 功能 | 服务端实现 | 客户端状态 |
|------|-----------|-----------|
| **商城/购物车** | 2816 BUY_MALL_ITEMS、2819 BUY_SHOPPING_CART | ❌ |
| **装备修理** | 2615 EQUIP_SERVICE | ❌ |
| **坐骑/乘骑系统** | 2121 CHANGE_ROLE、2123 CHANGE_RIDE、2124 RIDE_LIST | ❌ |
| **强化材料** | 2626 BAG_MATERIALS | ❌ |
| **邮件系统** | 2671 MAIL_LIST | ❌ |
| **好友/组队/帮派** | 2151-2152、2227-2238、2830-2847 | ❌ |
| **PvP/竞技场** | 2451 PVP_MOVE、4238、4240、4261 | ❌ |
| **小游戏** | 3010、3017、3030-3033(雪人)、4268、4271 | ❌ |
| **聊天** | 4018 CHAT | ❌ |
| **VIP/充值系统** | 2055 VIP_MONTH_NUM、2141-2143、2624、2635 | ❌ |

---

## 📊 数据 Schema 不匹配详情

### 物品数据来源对比
| 数据类型 | 客户端来源 | 服务端来源 |
|---------|-----------|-----------|
| 普通物品 | `items_nor.json` → `Models.items` | `items_nor.xml` → `ITEM_PRICES` Map |
| 装备物品 | `items_attire.json` → `Models.attires` | `items_attire.xml` → `ITEM_EQUIP_PARTS` Map |
| 商品列表 | `shopProducts.json` → `Models.shopProducts` | `store_item_map.json` → `STORE_MAP` |
| 怪物属性 | `monsters.json` + `GameConfig.MONSTER_STATS` 覆盖 | 仅在存根 `battleState` 中 |
| NPC/对话 | `npcs.json`、`dialogs.json` | **未解析** |
| 任务定义 | `tasks.json` → `Models.tasks` + `GameConfig.TASK_CHAIN` | **未解析** |

### 存档/状态存储
| 客户端 | 服务端 |
|--------|--------|
| `SharedObject` (Flash 本地存储) | JSON 文件：`inventory.json`、`growth.json`、`role.json`、`summon.json`、`daily_state.json` |
| `GameState.toObj()` / `fromObj()` | 各系统独立持久化 |

---

## 🎯 优先修复建议 (单机离线模式)

| 优先级 | 缺口 | 预估工作量 | 说明 |
|--------|------|-----------|------|
| **P0** | 任务链 4→6→7 | 中 | 服务端需跟踪任务状态、验证完成、发放奖励 |
| **P0** | 战斗权威化 | 高 | 怪物 HP/伤害移至服务端，发送 2507/2512/2505 帧 |
| **P1** | 掉落通知 | 中 | 怪物死亡时服务端发送 2457 ITEM_PICKUP |
| **P1** | 经验/等级同步 | 低 | 对齐经验曲线：客户端公式 vs 服务端 `EXP_TM_ARR` 表 |
| **P2** | 装备属性加成 | 中 | 服务端计算穿戴装备总属性，在 2052/2001 下发 |
| **P2** | 场景/地图同步 | 中 | 服务端告知客户端地图 ID、NPC 坐标、刷怪点 |

### 多联机/完整功能 (未来扩展)

| 功能 | 服务端就绪度 | 客户端需求 |
|------|-------------|-----------|
| 商城/购物车 | ✅ 协议完整 | 需 UI |
| 召唤兽系统 | ✅ 协议完整 | 需完整系统 |
| 日常活动 | ✅ 协议完整 | 需 UI |
| 技能系统 | ✅ 列表协议 | 需技能栏/施法 |
| PvP/组队 | ✅ 存根协议 | 需网络层 |

---

## 💡 架构建议

### 1. 统一数据源
```
方案 A: 服务端解析 XML → 生成 JSON 供客户端构建
方案 B: 客户端 JSON 作为源 → 服务端读取 JSON (需添加 JSON 加载器)
```
**推荐方案 A** - 服务端已有 XML 解析，只需在启动时生成 `client/src/assets/data/*.json`

### 2. 协议分层
```
客户端游戏逻辑层 (现有) 
    ↓ 本地事件总线
网络同步层 (新增) → 发送关键动作给服务端 → 服务端权威验证 → 广播结果
```

### 3. 关键协议扩展点

| 新增/修改协议 | 用途 |
|--------------|------|
| `TASK_SYNC` (新) | 任务状态全量同步 (登录时、变更时) |
| `COMBAT_ACTION` (扩展 2454) | 客户端上报技能释放 → 服务端广播伤害 |
| `MONSTER_SPAWN` (新) | 服务端下发怪物刷新信息 (ID、位置、属性) |
| `DROP_NOTIFY` (复用 2457) | 服务端主动推送掉落 |
| `PLAYER_STATS` (扩展 2052) | 下发含装备加成的最终属性 |

### 4. 最小可行同步流程

```
1. 登录成功 (103) → 服务端发送 2052 (含等级/经验/属性)
2. 进入地图 (2001) → 服务端下发地图 ID、出生点、NPC 列表
3. 任务面板打开 → 请求 TASK_SYNC → 服务端返回 tasksAccepted/tasksDone/taskProgress
4. 击杀怪物 → 客户端发 2454 → 服务端验证 → 广播 2512(伤害) + 2505(结算) + 2457(掉落)
5. 完成任务 → 客户端发 2202 → 服务端验证进度 → 发奖励 + 更新任务状态
```

---

## 📁 相关文件速查

### 客户端核心
- `client/src/Main.as` - 主循环、场景、战斗、任务、掉落
- `client/src/GameState.as` - 玩家状态、存档序列化
- `client/src/GameConfig.as` - 常量、升级曲线、任务链、NPC、掉落表
- `client/src/Models.as` - 数据模型 (JSON 解析)
- `client/src/Player.as` / `Monster.as` / `Npc.as` - 实体逻辑
- `client/src/DialogPanel.as` / `TaskPanel.as` - 任务 UI
- `client/src/InventoryPanel.as` / `ShopPanel.as` - 背包/商店

### 服务端核心
- `server/gameproto.js` - 协议编解码、200+ 处理器、物品/装备/召唤/日常系统
- `server/stub.js` - TCP 存根、登录协议、战斗帧处理
- `server/server.js` - HTTP 资源服务器、CDN 代理、配置改写
- `server/main.js` - Electron 宿主、自动化测试

### 配置文件
- `server/config/gf.xml` / `dll.xml` / `Server.xml` - 游戏配置
- `server/config/cdn-cache/` - 缓存的 SWF 资源
- `server/inventory.json` / `growth.json` / `role.json` / `summon.json` - 持久化状态

---

## 📝 更新记录

| 日期 | 版本 | 说明 |
|------|------|------|
| 2026-12-13 | 1.0 | 初版：完整对比客户端 AS3 与服务端 Node.js 功能 |

---

> **注**：本文档基于静态代码分析生成，运行时行为可能有差异。建议配合 `start-all.bat` 实测验证。