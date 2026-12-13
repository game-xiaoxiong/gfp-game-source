# M3 状态权威 · 客户端接入指南

> 服务端为唯一权威；客户端只提交"意图"，金额/经验/掉落由服务端计算并持久化。
> 传输：同源 HTTP JSON（页面从 `127.0.0.1:8000` 加载，API 同源，无 CORS）。
> 断线重连：HTTP 无状态，任意时刻重新 `getState()` 即可恢复。

---

## 一、已完成的接入（默认可用）

### 1. 服务端权威 API（已测试）
`server/api.js` + `server/server.js` 路由。测试：`node tools/test-api.js`（25 项）。

| 接口 | 方法 | 说明 |
|------|------|------|
| `/api/state` | GET/POST | 读取 / 新建重置角色 |
| `/api/task/sync` | GET | 任务快照 |
| `/api/task/accept` | POST | 接任务（服务端校验前置） |
| `/api/task/complete` | POST | 交任务（服务端发奖） |
| `/api/potion` | POST | 用药（服务端扣减/回血） |
| `/api/equip` `/api/unequip` | POST | 穿戴/卸下（服务端重算属性） |
| `/api/attack` | POST | 攻击伤害（服务端计算） |
| `/api/kill` | POST | 击杀结算（服务端计算钱/经验/掉落） |
| `/api/item/add` | POST | 服务端发放物品 |
| `/api/buy` | POST | 购买（服务端按 shopProducts 定价） |

### 2. 客户端网络库
`client/src/NetApi.as`（自包含，默认包，无需 import）。

### 3. 初始状态同步（已接入 Main.as）
`Main.as` 在 `onDataLoaded` 末尾新增服务端模式分支：
```as3
if (loaderInfo.parameters.server == "1") {
   NetApi.uid = parseInt(loaderInfo.parameters.uid, 10);
   if (isNaN(NetApi.uid) || NetApi.uid <= 0) NetApi.uid = 1;
   NetApi.getState(onServerState);
   return;
}
```
`onServerState` 用 `GameState.fromObj(o.state)` 覆盖本地状态并进主城。服务端不可用时回退 `showCharSelect()`。

### 4. 启动方式
- 本地模式（默认）：`http://127.0.0.1:8000/game-custom.html`
- 权威模式：`http://127.0.0.1:8000/game-custom.html?server=1&uid=1`

（`game-custom.html` 会把 URL 查询串透传为 flashvars。）

---

## 二、已接入：变更操作走服务端（防双算）

> **状态：已在源码实现**（`Main.as` / `InventoryPanel.as` / `ShopPanel.as`），需在构建机编译。
> **关键原则**：服务端模式下客户端不再本地发奖/扣减；操作后调用 `refreshFromServer()`（`getState` → `applyServerState` 就地写回 state）刷新显示，避免双算。

实现要点：
- `Main.serverMode`：`server=1` 时置真；`onDataLoaded` 里给 `inventory/shop` 设 `serverMode=true` 与 `onServerRefresh=refreshFromServer`。
- `applyServerState(o)`：把服务端 state **就地**写入现有 `state` 对象（`state.inventory=...` 等），保持所有面板引用一致；随后 `recomputeStats()` + `hud.redraw()` + 可见面板 `show()` + `player.redrawHp()`。
- `acceptTask` / `completeTask`：serverMode 分支调用 `NetApi.taskAccept/taskComplete`，成功后 `refreshFromServer()`。
- `onMonsterKilled`：serverMode 分支调用 `NetApi.kill(def.id, isBoss, cb)`，`cb` 里飘字并 `refreshFromServer()`；**跳过**本地 money/exp/rollDrop。
- `InventoryPanel`：`serverMode` 时穿戴/用药走 `NetApi.equip/potion`，回调 `onServerRefresh()`。
- `ShopPanel`：`serverMode` 时购买走 `NetApi.buy(id, 1, cb)`，回调 `onServerRefresh()`。

以下为参考片段（最终实现以源码为准）：

### 2.1 接任务（`Main.acceptTask`）
```as3
private function acceptTask(tid:int):void
{
   if (serverMode) {
      NetApi.taskAccept(tid, function(o:Object):void {
         if (o != null && o.ok == true) {
            state.tasksAccepted[tid] = true;   // 仅更新显示，奖励由服务端
            hud.redraw();
            status.text = "已接任务（服务端）";
         } else status.text = "接取失败";
      });
      return;
   }
   // ...原有本地逻辑...
}
```

### 2.2 交任务（`Main.completeTask`）
服务端已在 `/api/task/complete` 内完成 加钱/加经验/发物品/扣收集物/标记完成。
```as3
private function completeTask(tid:int):void
{
   if (serverMode) {
      NetApi.taskComplete(tid, function(o:Object):void {
         if (o != null && o.ok == true) {
            state.money += o.money;                 // 显示同步
            state.addExp(o.exp);                    // 本地仅用于 HUD 显示
            state.tasksDone[tid] = true;
            hud.redraw();
            status.text = "任务完成（服务端）：+" + o.money + "豆 +" + o.exp + "经验";
         } else status.text = "任务未完成";
      });
      return;
   }
   // ...原有本地逻辑...
}
```
> 注：`state.addExp` 会再次触发升级逻辑；为避免与服务端等级不一致，推荐**直接用服务端返回的 `level`/`ups` 覆盖**，或改为拉取 `getState()` 全量覆盖。最稳妥：
```as3
NetApi.taskComplete(tid, function(o:Object):void {
   if (o && o.ok) { NetApi.getState(onServerState); }  // 全量权威刷新
});
```

### 2.3 击杀结算（`Main.onMonsterKilled`）
服务端模式下**移除**本地 `money/exp/rollDrop`，改为：
```as3
private function onMonsterKilled(m:Monster):void
{
   if (serverMode) {
      NetApi.kill(m.def.id, m.isBoss, function(o:Object):void {
         if (o != null && o.ok == true) {
            showHit(m.x, m.y - 80, "+" + o.money + "豆 +" + o.exp + "经验");
            if (o.drops != null && o.drops.length > 0) {
               // 服务端已入背包；此处仅提示
               showHit(player.x, player.y - 100, "获得 " + o.drops.length + " 件");
            }
            NetApi.getState(onServerState); // 权威刷新（钱/经验/背包）
         }
      });
      m.die(function():void { setTimeout(function():void {
         if (m.parent) m.parent.removeChild(m);
      }, 500); });
      if (inDungeon) { /* 通关判定同原逻辑 */ }
      return;
   }
   // ...原有本地结算...
}
```

### 2.4 用药 / 穿戴（`InventoryPanel`）
面板持有 `state`，可加 `serverMode` 分支，或统一在 `Main` 暴露回调。最小改法：
```as3
// 穿戴
if (Main.serverMode) { NetApi.equip(iid, function(o:Object):void {
   if (o && o.ok) { NetApi.getState(Main.instance.onServerState); }
}); } else { /* 原逻辑 */ }
```
> 因 `InventoryPanel` 不持有 `Main` 引用，推荐把 `serverMode` 与刷新回调通过构造器传入，或统一由 `Main` 处理面板事件（`inventory.onEquip = ...`）。

---

## 三、断线重连

HTTP 无状态。重连后调用一次：
```as3
NetApi.getState(onServerState);
NetApi.taskSync(function(o:Object):void {
   // o.snapshot.accepted / o.snapshot.done 覆盖任务面板显示
});
```
即可与服务端对齐，无需会话恢复。

---

## 四、防作弊要点（已由服务端保证）

| 作弊尝试 | 服务端处理 |
|----------|-----------|
| 客户端传 `money=99999999` | `/api/kill` 忽略，按 `monsterId` 计算 |
| 未持有物品就穿戴 | `/api/equip` 校验 `inventory` |
| 前置未完成就交任务 | `/api/task/complete` 校验 `tasksAccepted` + 收集物 |
| 直接改等级 | 客户端无法写；只能通过服务端结算累计 |

---

## 五、编译与验证

> 本机无 Java/Flex SDK，AS3 改动需在具备构建环境的机器上编译。

1. 编译客户端：
   ```bat
   client\build.cmd
   ```
   （需 `FLEXSDK` / `PLAYERGLOBAL` / `JAVA` 环境变量，见 `setup-env.bat`）
2. 启动服务端并打开权威模式：
   ```bat
   start-all.bat
   ```
   浏览器访问：`http://127.0.0.1:8000/game-custom.html?server=1&uid=1`
3. 全量验收（服务端，无需 Flash）：
   ```bat
   tools\verify-all.bat
   ```
   含：数据一致性 / 规则镜像 / 协议行为 / 协议注册 / 权威 API。

---

## 六、状态存储

- 服务端权威状态：`shared/state/gs_<uid>.json`
- 客户端本地缓存：`SharedObject`（`gfp_offline_save_v3`），权威模式下仅作离线回退
