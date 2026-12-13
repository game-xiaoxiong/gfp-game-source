# 功夫派 · 离线版

> 完全离线的《功夫派》本地化项目：真实资源服务器 + 协议桩 + 独立重制版 AS3 客户端。
> 服务端与客户端**数据同源**、规则**逐条对齐**，并提供服务端**权威状态**。

---

## 目录结构

```
gfp-loc/
├── client/                 # 重制版 AS3 客户端
│   ├── src/               # ActionScript 源码（Main.as / GameState.as / NetApi.as ...）
│   ├── data/              # 游戏数据 JSON（真理源）
│   ├── build/             # 构建输出（Main.swf）
│   └── build.cmd          # 编译脚本
├── server/                 # 服务端（Node.js）
│   ├── server.js          # HTTP 资源服务器 + 路由
│   ├── stub.js            # 登录/游戏 TCP 协议桩（官方客户端）
│   ├── gameproto.js       # 协议处理器（22xx/91xx）
│   ├── api.js             # 权威状态 HTTP API（M3）
│   ├── data.js            # 统一数据加载器（M1）
│   ├── statcalc.js        # 属性/成长计算（M2）
│   ├── gamestate.js       # 游戏状态 + 持久化（M2）
│   ├── taskengine.js      # 任务链 4→6→7（M2）
│   ├── combat.js          # 战斗/掉落规则（M2）
│   ├── clientlogic.js     # 91xx 自定义协议适配（M2）
│   ├── config.js/json     # 外部化配置（M4）
│   ├── logger.js          # 分级日志（M4）
│   ├── config/            # 官方配置 + cdn-cache
│   ├── swf/               # SWF 资源
│   └── unpacked/          # 解包资源
├── shared/
│   ├── data/              # 单一真理源（client/data 同步而来 + ride_map）
│   └── state/             # 服务端权威存档 gs_<uid>.json
├── tools/                  # 同步 / 测试 / 验收工具
├── start-all.bat/.ps1     # 一键启动（端口检测 + 健康检查）
├── setup-env.bat/.ps1     # 环境变量配置
├── build-client.bat       # 编译客户端
├── start-server.bat       # 仅启动服务端
├── run-client.bat         # 仅打开客户端
├── PROGRESS.md            # 里程碑进度
├── M3-INTEGRATION.md      # 权威模式客户端接入说明
└── README.md
```

---

## 两个客户端

| 客户端 | 入口 | 说明 |
|--------|------|------|
| **官方客户端** `Client.swf` | `/game.html` | 真实 SWF，走 TCP 协议连 `stub.js/gameproto.js` |
| **重制版客户端** `Main.swf` | `/game-custom.html` | `client/src` 源码，本地存档或服务端权威 |

---

## 快速开始

```bat
start-all.bat            :: 默认：服务端 + 打开重制版（权威模式）
start-all.bat official   :: 打开官方客户端
start-all.bat local      :: 打开重制版（本地存档模式）
```

也可用 PowerShell：`.\start-all.ps1`。脚本会检测端口、启动服务端、健康检查（HTTP 200）后再打开客户端。

分步：
```bat
start-server.bat        :: 仅服务端（stub 8001 + http 8000）
build-client.bat        :: 编译重制版（需 FLEXSDK/JAVA）
run-client.bat          :: 仅打开客户端
```

---

## 环境要求与配置

必需：Java 8、Flex SDK 4.16.1、PlayerGlobal32 SWC、Node.js。

```bat
:: setup-env.bat（管理员）按实际路径修改后运行
set FLEXSDK=E:\path\flex416
set PLAYERGLOBAL=E:\path\playerglobal32_0.swc
set JAVA=E:\path\jre8\bin\java.exe
set NODE=E:\path\nodejs\node.exe
```

---

## 数据统一（M1）

- **真理源**：`client/data/*.json`（8 个）。
- `tools/sync-data.js`：`client/data` → `shared/data`（并从 XML 补 `ride_map.json`）。
- `server/data.js`：服务端统一读取 `shared/data`（不再解析 XML）。
- 校验：`node tools/verify-data-parity.js`（逐字节一致）。

服务端把 `/offline/data/*` 映射到 `shared/data/*`，客户端与服务器共用同一份数据。

---

## 服务端权威模式（M3）

启动：`http://127.0.0.1:8000/game-custom.html?server=1&uid=1`

- 服务端是唯一权威：客户端只提交意图（taskId/itemId/monsterId），金额/经验/掉落由服务端计算。
- 存档：`shared/state/gs_<uid>.json`。
- 断线重连：HTTP 无状态，重新拉 `/api/state` 即恢复。
- 客户端集成细节见 `M3-INTEGRATION.md`。

### HTTP API（同源 JSON）

| 接口 | 方法 | 说明 |
|------|------|------|
| `/api/state` | GET/POST | 读取 / 新建角色 |
| `/api/task/sync` | GET | 任务快照 |
| `/api/task/accept` `/api/task/complete` | POST | 接/交任务 |
| `/api/potion` `/api/equip` `/api/unequip` | POST | 用药/穿戴/卸下 |
| `/api/attack` `/api/kill` | POST | 攻击 / 击杀结算 |
| `/api/item/add` `/api/buy` | POST | 发放物品 / 购买 |

> 防作弊：`/api/kill` 按 `monsterId` 计算、`/api/buy` 按 `shopProducts` 定价，客户端传入的金额/价格被忽略。

---

## 配置与日志（M4）

- 配置：`server/config.json`（端口、CDN、日志级别），环境变量可覆盖：
  `GFP_CDN` / `GFP_LOG_LEVEL` / `GFP_STUB_PORT` / `GFP_HTTP_PORT`。
- 日志：`server/server.log`（分级 INFO/WARN/ERROR）；协议追踪：`server/stub.log`。
- 异常兜底：服务端注册 `uncaughtException`/`unhandledRejection`，单点错误不拖垮服务。

---

## 开发与验收

```bat
build-client.bat        :: 编译（需构建环境）
tools\verify-all.bat    :: 全量验收（无需 Flash）
```

`tools\verify-all.bat` 包含：
1. 数据一致性（`verify-data-parity`）
2. 规则镜像（`test-gamelogic`，54 项）
3. 协议行为（`test-protocol`，45 项）
4. 协议注册（`verify-protocol`）
5. 权威 API（`test-api`，29 项）

---

## 端口

| 服务 | 端口 | 说明 |
|------|------|------|
| 登录/游戏桩 | 8001 | 官方客户端 TCP 协议 |
| HTTP 资源/API | 8000 | SWF/XML/JSON 资源 + `/api/*` |

---

## 里程碑

- ✅ M1 数据统一
- ✅ M2 协议补全（91xx + 规则镜像）
- ✅ M3 状态权威（HTTP API + 客户端接入）
- ✅ M4 体验打磨（配置/日志/启动/文档）

详见 `PROGRESS.md`。

---

## 常见问题

- **编译失败**：检查 `FLEXSDK/PLAYERGLOBAL/JAVA`；看 `client/build/mxmlc-out.txt`。
- **客户端连不上**：确认服务端 8000/8001 已监听；查看 `server/server.log`。
- **资源 404**：服务端自动从 CDN 代理并缓存到 `server/config/cdn-cache/`，首次较慢。
- **权威模式不生效**：需先用构建环境编译重制版（`build-client.bat`）使 `NetApi` 生效。

---

## 许可证

本项目仅供学习研究使用，请勿用于商业用途。
