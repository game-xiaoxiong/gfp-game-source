# 客户端—离线服务端协议差异扫描

扫描时间：2026-11-24T12:36:25.938Z

> 范围：反编译客户端的 CommandID 与调用引用（exp-app/exp-dll）对照当前实际使用的 offline-live `stub.js`/`gameproto.js`。
> 仓库中的 `offline/src` 是另一套 AS3 原型客户端，不是服务端实现；本仓库没有独立的旧版官方 Java 游戏服源码，因此不能据此做官方旧服源码逐函数对比。
> 注意：命令存在通用“空成功帧”兜底不等于功能实现；此扫描只统计显式处理器。配置数据、资源模块和完整游戏逻辑不由命令表覆盖。

## 汇总

| 项目 | 数量 |
|---|---:|
| commandDefinitions | 672 |
| uniqueCommandIDs | 668 |
| referencedIDs | 438 |
| referencedSendIDs | 231 |
| referencedMissingIDs | 0 |
| referencedMissingSendIDs | 0 |
| serverSpecific | 27 |
| gameprotoHandlers | 241 |
| missingOrFallback | 223 |
| serverPushOnly | 177 |
| runtimeUnhandledIDs | 1 |
| runtimeUnhandledRequests | 1 |

## 运行日志中的未处理命令（优先修复）

| 命令 | 客户端名称 | 请求次数 | 历史空兜底次数 | 当前服务端处理 | 客户端发送引用 | 主要调用文件 |
|---:|---|---:|---:|---|---:|---|
| 2520 | LUCKY_BOX_AWARD | 4 | 1 | stub-specific | 0 | exp-app/scripts/com/gfp/app/ClassRegister.as<br>exp-app/scripts/com/gfp/app/cmdl/TollgateLuckyBoxCmdListener.as |

## 静态客户端调用但服务端无请求处理器（按调用点优先级）

按命令名称粗分类（用于划分实现批次，不替代逐命令语义分析）：

| 命令 | 名称 | 发送引用 | 客户端总引用 | 注册响应类 | 主要调用文件 |
|---:|---|---:|---:|---|---|

## 近期客户端实际请求最多的命令

| 命令 | 名称 | 请求次数 | 有无显式处理 |
|---:|---|---:|---|
| 2104 | STAND | 195 | gameproto-handler |
| 2219 | SWAPACTION_TIMES | 193 | gameproto-handler |
| 2213 | DAILY_USE_TIME | 161 | gameproto-handler |
| 2451 | PVP_MOVE | 87 | gameproto-handler |
| 2220 | GET_BUFF_TIME | 38 | gameproto-handler |
| 2902 | GET_ACTIVITY_INFO | 33 | gameproto-handler |
| 4246 | ACTIVITY_SCORE_INFO | 33 | gameproto-handler |
| 2101 | MOUSE_MOVE | 32 | gameproto-handler |
| 2103 | MOVE | 31 | gameproto-handler |
| 107 | LIST_ROLE | 29 | stub-specific |
| 2003 | MAP_PLAYERLIST | 29 | gameproto-handler |
| 8113 | STATISTICS | 29 | gameproto-handler |
| 1001 | LOGIN_IN | 27 | stub-specific |
| 2202 | TASK_COMPLETE | 26 | stub-specific |
| 2608 | ITEM_QUICK | 23 | gameproto-handler |
| 1005 | SESSION_UPDATE | 22 | gameproto-handler |
| 2811 | GET_GF_COINS | 22 | gameproto-handler |
| 4272 | PUZZLE_INFO | 22 | gameproto-handler |
| 2001 | MAP_ENTER | 21 | gameproto-handler |
| 2052 | GET_MORE_USERINFO | 20 | gameproto-handler |
| 2312 | SUMMON_LIST_PROP | 20 | gameproto-handler |
| 2612 | BAG_QUESTDURATION | 19 | gameproto-handler |
| 2454 | ACTION_SKILL | 18 | stub-specific |
| 103 | MAIN_LOGIN_IN | 17 | stub-specific |
| 2820 | HONOR_LIST | 14 | stub-specific |
| 2921 | BAT_SWAP | 14 | stub-specific |
| 2204 | TASK_ADD_BUF | 13 | gameproto-handler |
| 2406 | STAGE_ENTRY | 13 | stub-specific |
| 108 | CREATE_ROLE | 12 | stub-specific |
| 2201 | TASK_ACCEPT | 12 | stub-specific |
| 1016 | REQ_IS_SET_PAY_PASSWORD | 11 | gameproto-handler |
| 2055 | VIP_MONTH_NUM | 11 | gameproto-handler |
| 2119 | EXPEDITION_INFO | 11 | gameproto-handler |
| 2124 | RIDE_LIST | 11 | gameproto-handler |
| 2254 | MASTER_GET_MASTER_INFO | 11 | gameproto-handler |
| 2305 | SUMMON_LIST | 11 | gameproto-handler |
| 2404 | FIGHT_READY_COMPLETE | 11 | stub-specific |
| 2545 | HEROMEET_SIMPLE_INFO | 11 | gameproto-handler |
| 2560 | CARD_REQUEST_DATA | 11 | gameproto-handler |
| 2605 | BAG_GETITEM | 11 | gameproto-handler |

## 差异状态解释

- `stub-specific`：stub.js 有状态化/专用响应逻辑。
- `gameproto-handler`：gameproto.js 有显式协议响应，但可能仍是静态或简化逻辑。
- `server-push-only`：客户端只注册监听器、未见客户端发送调用；按服务端推送命令处理，不应误判为请求缺 handler。
- `missing-empty-fallback`：无显式处理器；stub 当前可能用空体兜底，不能视为实现。
- `historical_unhandled_count`：现存 stub.log 曾记录的 UNHANDLED 次数；日志包含旧版本运行，不能单独证明当前代码仍未处理。
- `request_header_error_nonzero_count` 仅统计客户端请求帧头 error 字段非零；这是客户端请求上下文字段，不代表服务器报错。

## 逐命令完整清单

完整 672 条常量定义（668 个不同命令号）、客户端引用数、处理状态及运行计数见同目录 `protocol-diff.csv`。

## 当前已确认的高影响差异

- `2451 PVP_MOVE`：运行日志曾多次 UNHANDLED；现显式按单人离线模式空确认（移动本地执行，官方服广播用于同步其他玩家）。
- `2456 STAGE_QUIT`：显式返回客户端要求的 17 字节结果体，并清理桩侧战斗态；结算面板按钮依赖 2512 有效奖励数据才能安全销毁。
- `523` 战斗任务完成：任务 ID 必须从当前 accepted 任务动态获取，不能写死为 522，否则子任务重复触发副本。
- `108 CREATE_ROLE`：旧桩忽略创建请求，固定 `roleType=1`/昵称且只用内存计数；现从客户端请求解析角色类型、昵称并保存 `role.json`，107/1001/fight-ready 统一读取持久化角色。
- `2454 ACTION_SKILL`：只由实际技能动作造成伤害；不再用 STAND(2104) 当攻击，也移除了 2404 后的定时自动击杀。
- 背包交易/消耗/销毁/拾取：实现 `2601 BAG_BUYITEM`、`2602 BAG_BUYEQUIP`、`2607 BAG_USESKILLBOOK`、`2609 BAG_USEMEDICINE`、`2610/2611` 销毁道具/装备、`2457 ITEM_PICKUP`；道具、装备、金币和移除的初始装备持久化到 `inventory.json`，2605/2606/2612/2626 回读库存。击杀巴鲁推 2511 掉落，2457 拾取入包。
- 召唤兽：`1001`、`2305/2312` 回白玉狐及属性；`2301` 按 CoreDLL HatchItem 映射孵化；`2304/2306/2315/2319/3005` 状态操作持久化 `summon.json`；`2307` 按 SummonXML roleID+1/Type/NextLv/needItem 进化；`2459` 单人技能动作空确认。`2323` 强化、喂养/属性成长仍待补。
- `2209/2261 DAILY_ACTIVITY`：从客户端 BinaryData 294 导出 413 条 Restriction 定义，按 ID/type/cost/reward/Toplimit 结算并持久化日/周/月/终身领取次数；在线领奖与背包批量使用共用同一结算逻辑。`2289 GET_OFFLINE_EXP` 返回合法零收益结构。
- `2103 MOVE`/`2105 JUMP`：现为无其他玩家可转发时的显式空确认；`2055 VIP_MONTH_NUM` 回 66B，满足客户端 seek 到 offset 65 后 readByte 的结构。
- 移动速度：客户端 `UserModel.initial` 在 `serverSpeed==0` 时会按当前 `roleType` 读取 `RoleXMLInfo.getSpeed`；桩现在回 0，避免固定猜测值覆盖角色/怪物各自速度。
- WASD 键盘移动映射经用户确认无需修改；不把该项计为服务端功能差异。
- `2512 FIGHT_AWARD`：胜利前必须推完整 24×u32 `FightAwardInfo`；无该包会让 `FightAwardPanel.init()` 因 null 信息异常，按钮销毁路径也会二次异常。

## 修复策略

1. 先修真实客户端已触发且会阻断输入/退出/任务闭环的命令。
2. 对每个命令先从客户端 listener/Info 类确定请求和响应序列化，再实现状态变化与持久化。
3. 保留未知命令日志，不以空体假装成功；对不需要响应的单向命令显式标注。
4. 每项修改需有协议级测试和真实窗口验证；资源/活动/商城等需额外对照对应配置数据。
