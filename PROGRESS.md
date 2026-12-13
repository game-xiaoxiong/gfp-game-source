# 开发进度跟踪

> 对照 `DEVELOPMENT_PLAN.md` 的里程碑执行记录

---

## ✅ M1 数据统一（已完成 · 2026-12-13）

### 交付物
| 文件 | 说明 |
|------|------|
| `shared/data/*.json` | 8 个核心数据 + `ride_map.json`，单一真理源 |
| `server/data.js` | 统一数据加载器（JSON 索引 + 查询接口） |
| `tools/sync-data.js` | client/data → shared/data 同步；XML 提取 RideID |
| `tools/verify-data-parity.js` | 一致性校验（8 JSON + ride_map + data.js 可加载） |
| `server/game-custom.html` | 重制版 AS3 客户端启动页 |

### 代码改动
| 文件 | 改动 |
|------|------|
| `server/gameproto.js` | 删除 XML 解析（~19 行），改 `require('./data')` 提供 `ITEM_PRICES/ITEM_EQUIP_PARTS/ITEM_RIDE_IDS` |
| `server/server.js` | 新增 `/offline/data/*` → `shared/data`；`/offline/build/*` → `client/build`；`/game-custom.html` |
| `client/build.cmd` | 编译前自动执行 `node tools/sync-data.js` |

### 验收结果
```
node tools/verify-data-parity.js
  [ OK ] items_nor.json / items_attire.json / monsters.json / npcs.json
  [ OK ] dialogs.json / shops.json / tasks.json / shopProducts.json
  [ OK ] ride_map.json (1 entries)
  [ OK ] server/data.js 可加载，物品 3074 个，价格索引 3074 条
ALL OK: 数据完全一致
```

- XML ↔ JSON 价格/装备部位：3075 项中 3074 项一致；1 项（1300301 豆沙月饼）客户端有意设为 0，符合"客户端为真理源"。
- 路由实测：`/offline/data/items_nor.json` 200(115072B)、`/offline/build/Main.swf` 200(23275B)、`/game-custom.html` 200。
- `gameproto.js` 加载正常，257 个协议处理器，`getItemPrice(1)=10`、`getItemPrice(100001)=800`。

---

## ✅ M2 协议补全（已完成 · 2026-12-13）

### 架构说明（重要）
存在两个客户端：
1. **官方客户端** `Client.swf`（`game.html` 加载）→ 通过 TCP 协议连 `stub.js/gameproto.js`（使用官方 22xx 等命令，**未改动，零回归**）。
2. **重制版客户端** `Main.swf`（`game-custom.html` 加载，源码 `client/src`）→ 独立运行，用 `SharedObject` 存档，从 `/offline/data` 读 JSON。

本计划"客户端"指**重制版**。为**不破坏官方客户端**，M2 采用**独立命令命名空间 91xx**（官方客户端不使用）暴露重制版规则，使服务端成为其权威。

### 交付物
| 文件 | 说明 |
|------|------|
| `server/statcalc.js` | 等级/经验/属性成长（镜像 GameConfig+GameState） |
| `server/gamestate.js` | 玩家状态 + 物品/装备/药品操作 + 持久化到 `shared/state/` |
| `server/taskengine.js` | 任务链 4→6→7（镜像 TASK_CHAIN + Main.as） |
| `server/combat.js` | 战斗/掉落（镜像 Monster.update + Main.onMonsterKilled + 掉落表） |
| `server/clientlogic.js` | 91xx 协议适配层 |
| `tools/test-gamelogic.js` | 规则镜像无头测试（54 项） |
| `tools/test-protocol.js` | 协议行为测试（45 项） |
| `tools/verify-protocol.js` | 协议注册校验 |
| `tools/verify-all.bat` | 一键全量验收 |

### 协议（91xx，body 大端序）
| cmd | 说明 | 请求 → 响应 |
|-----|------|------------|
| 9101 | 接任务 | [u32 taskId] → [u32 ok][u32 taskId] |
| 9102 | 交任务 | [u32 taskId] → [u32 ok][u32 tid][u32 money][u32 exp][u32 level][u32 ups] |
| 9103 | 任务同步 | [] → [u32 nA]+(id,progress)* + [u32 nD]+id* |
| 9104 | 属性 | [] → [money][lv][exp][hp][maxHp][atk][def] |
| 9105 | 用药 | [u32 itemId] → [u32 ok][u32 hp][u32 count] |
| 9106 | 穿戴 | [u32 itemId] → [u32 ok][atk][def][maxHp] |
| 9107 | 卸下 | [u32 part] → [u32 ok][atk][def][maxHp] |
| 9108 | 攻击 | [] → [u32 dmg] |
| 9109 | 击杀 | [u32 monsterId][u32 isBoss] → [u32 money][u32 exp][u32 ups][u32 dropCount]+itemId* |

### 验收结果
```
tools\verify-all.bat -> ALL VERIFY PASSED
  数据一致性: ALL OK
  规则镜像:   ALL OK (54 checks)
  协议行为:   ALL OK (45 checks)
  协议注册:   ALL OK
```
关键断言：任务链 4→6→7 最终 money=2247 / level=3 / exp=2500；徽章/琥珀正确扣除；装备 Lv3 atk 38→49；Boss 掉落 4 件。

### 任务清单
| # | 任务 | 状态 |
|---|------|------|
| 2.1 | `server/gamestate.js` | ✅ |
| 2.2 | `server/statcalc.js` | ✅ |
| 2.3 | `server/taskengine.js` | ✅ |
| 2.4 | 任务协议 9101/9102/9103（TASK_SYNC 以 9103 实现） | ✅ |
| 2.5 | 战斗/掉落 9108/9109（规则镜像 combat.js） | ✅ |
| 2.6 | 属性下发 9104（含装备加成） | ✅ |
| 2.7 | `tools/verify-protocol.js` + `verify-all.bat` | ✅ |

> 注：官方客户端仍走原有 22xx 处理器（stub.js 的 Object.assign 保持优先级），91xx 为新增命名空间，互不影响。

---

## ✅ M3 状态权威（已完成 · 2026-12-13）

### 服务端权威
| 项 | 交付 | 状态 |
|----|------|------|
| 权威 HTTP API | `server/api.js` + `server.js` 路由（state/task/potion/equip/attack/kill/item/buy） | ✅ 已测试(29项) |
| 权威购买 | `/api/buy` 服务端按 shopProducts 定价 | ✅ |
| 防作弊 | kill/equip/task/buy 均服务端校验（客户端金额/价格被忽略） | ✅ |
| 断线重连 | HTTP 无状态，重新 `getState` 即恢复 | ✅ |
| 持久化 | `shared/state/gs_<uid>.json` | ✅ |

### 客户端接入（代码完成，待构建机编译）
| 项 | 交付 | 状态 |
|----|------|------|
| 网络库 | `client/src/NetApi.as` | ✅ |
| 初始状态同步 | `Main.onServerState` + `applyServerState`（就地写 state，面板引用一致） | ✅ |
| 接任务/交任务 | `acceptTask`/`completeTask` serverMode 分支 → `NetApi.task*` | ✅ |
| 击杀结算 | `onMonsterKilled` serverMode → `NetApi.kill` + 全量刷新 | ✅ |
| 用药/穿戴 | `InventoryPanel` serverMode → `NetApi.potion/equip` | ✅ |
| 购买 | `ShopPanel` serverMode → `NetApi.buy` | ✅ |
| 全量刷新 | `refreshFromServer` → `getState` → `applyServerState` | ✅ |
| 启动页 | `game-custom.html` 透传 `?server=1&uid=1` | ✅ |
| 集成文档 | `M3-INTEGRATION.md` | ✅ |

### 验收
```
tools\verify-all.bat -> ALL VERIFY PASSED
  1/5 数据一致性   ALL OK
  2/5 规则镜像     ALL OK (54 checks)
  3/5 协议行为     ALL OK (45 checks)
  4/5 协议注册     ALL OK
  5/5 权威 API     ALL OK (29 checks)
```
AS3 括号平衡检查：17 个源文件全部通过（无编译环境下的兜底）。

### 待办（唯一）
- 在具备 Java/Flex SDK 的构建机执行 `client\build.cmd` 编译验证 AS3（本机无 JDK/SDK）。
- 注意：服务端模式下客户端本地不再发奖/扣减，奖励由服务端 `getState` 回灌，避免双算；战斗瞬时伤害仍由客户端驱动动画（服务端权威奖励/状态）。

---

## ✅ M4 体验打磨（已完成 · 2026-12-13）

| 项 | 交付 | 状态 |
|----|------|------|
| 配置外部化 | `server/config.json` + `server/config.js`（端口/CDN/日志级别，环境变量可覆盖） | ✅ |
| 分级日志 | `server/logger.js`（debug/info/warn/error，写 `server.log`） | ✅ |
| 异常兜底 | `server.js` 注册 `uncaughtException`/`unhandledRejection`；API 全 try/catch | ✅ |
| 一键启动 | `start-all.bat` / `start-all.ps1`（Node 检查 + 端口检测 + 健康检查 + 三种模式） | ✅ |
| 文档 | `README.md` 重写（架构/数据流/权威模式/验收/FAQ） | ✅ |
| 验收工具 | `tools/verify-all.bat`（5 套） | ✅ |

### 验收
```
tools\verify-all.bat -> ALL VERIFY PASSED
  1/5 数据一致性   ALL OK
  2/5 规则镜像     ALL OK (54 checks)
  3/5 协议行为     ALL OK (45 checks)
  4/5 协议注册     ALL OK
  5/5 权威 API     ALL OK (29 checks)
```

> 遗留：重制版 AS3 需在具备 Java/Flex SDK 的构建机执行 `build-client.bat` 编译（本机无 JDK/SDK）。
