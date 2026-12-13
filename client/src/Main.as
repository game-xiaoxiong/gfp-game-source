package
{
   import flash.display.Sprite;
   import flash.display.MovieClip;
   import flash.display.Loader;
   import flash.display.DisplayObject;
   import flash.display.StageScaleMode;
   import flash.display.StageAlign;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.ui.Keyboard;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.text.TextFieldAutoSize;
   import flash.geom.Rectangle;
   import flash.external.ExternalInterface;
   import flash.utils.setTimeout;

   // 主程序：地图/NPC/战斗/任务链(4→6→7)/掉落/商店/背包/demo
   public class Main extends Sprite
   {
      private var state:GameState;
      private var scene:Sprite;
      private var mapLayer:Sprite;
      private var entityLayer:Sprite;
      private var uiLayer:Sprite;
      private var player:Player;
      private var monsters:Array;
      private var npcs:Array;
      private var hud:Hud;
      private var dialog:DialogPanel;
      private var shop:ShopPanel;
      private var taskPanel:TaskPanel;
      private var inventory:InventoryPanel;
      private var charSelect:CharSelect;
      private var camX:Number = 0, camY:Number = 0;
      private var keys:Object = {};
      private var status:TextField;
      private var loading:Boolean = false;
      private var inDungeon:Boolean = false;
      private var lastHitText:TextField;

      // demo（URL ?demo=1 自动演示任务链 4→6→7）
      private var demo:Boolean = false;
      private var demoTick:int = 0;
      private var demoNextStep:int = 0;
      // M3 服务端权威模式（flashvars server=1）
      private var serverMode:Boolean = false;

      public function Main()
      {
         stage.scaleMode = StageScaleMode.NO_SCALE;
         stage.align = StageAlign.TOP_LEFT;

         scene = new Sprite();
         addChild(scene);
         mapLayer = new Sprite();
         entityLayer = new Sprite();
         scene.addChild(mapLayer);
         scene.addChild(entityLayer);

         status = new TextField();
         status.text = "正在加载数据...";
         status.textColor = 0xffffff;
         status.x = 10; status.y = 600 - 30;
         status.width = 940;
         addChild(status);

         uiLayer = new Sprite();
         addChild(uiLayer);

         var ds:DataStore = new DataStore();
         ds.addEventListener(DataStore.LOADED, onDataLoaded);
         ds.start();

         stage.addEventListener(KeyboardEvent.KEY_DOWN, onKey);
         stage.addEventListener(KeyboardEvent.KEY_UP, onKeyUp);
         addEventListener(Event.ENTER_FRAME, onFrame);
      }

      // ================= 数据/存档 =================
      private function onDataLoaded(e:Event):void
      {         demo = (loaderInfo.parameters.demo == "1");
         if (demo) state = new GameState();   // demo 用全新状态，避免旧存档干扰
         else state = new GameState();        // 占位，进入角色选择后再加载实际角色
         status.text = "数据加载完成，开始游戏...";

         hud = new Hud(state);
         hud.onOpenInventory = function():void { inventory.show(); };
         hud.onOpenTask = function():void { taskPanel.show(); };
         hud.onBackTown = function():void { enterTown(); };
         hud.onOpenChars = function():void { showCharSelect(); };
         uiLayer.addChild(hud);

         dialog = new DialogPanel(state);
         dialog.onAccept = acceptTask;
         dialog.onComplete = completeTask;
         dialog.onOpenShop = function(npc:Npc):void { shop.show(); };
         dialog.onEnterDungeon = function():void { enterDungeon(); };
         uiLayer.addChild(dialog);

         shop = new ShopPanel(state);
         shop.onRefresh = function():void { hud.redraw(); };
         uiLayer.addChild(shop);

         taskPanel = new TaskPanel(state);
         uiLayer.addChild(taskPanel);

         inventory = new InventoryPanel(state);
         inventory.onRefresh = function():void { hud.redraw(); };
         uiLayer.addChild(inventory);

         lastHitText = new TextField();
         lastHitText.textColor = 0xffdd55;
         lastHitText.selectable = false;
         lastHitText.x = 20; lastHitText.y = 600 - 52;
         addChild(lastHitText);

         // M3 权威状态：服务端模式（flashvars: server=1&uid=N）
         // 从服务端拉取权威状态，替代本地 SharedObject；不可用时回退本地角色选择。
         if (loaderInfo.parameters.server == "1") {
            serverMode = true;
            NetApi.uid = parseInt(loaderInfo.parameters.uid, 10);
            if (isNaN(NetApi.uid) || NetApi.uid <= 0) NetApi.uid = 1;
            // 面板走服务端结算
            if (inventory != null) { inventory.serverMode = true; inventory.onServerRefresh = refreshFromServer; }
            if (shop != null) { shop.serverMode = true; shop.onServerRefresh = refreshFromServer; }
            status.text = "正在从服务端加载权威状态...";
            NetApi.getState(onServerState);
            return;
         }

         if (demo) {
            // demo：自动创建 1 号英雄并进入游戏
            var d:Object = Save.loadAll();
            state = new GameState();
            state.roleId = 1; state.name = GameConfig.heroName(1);
            d.slots = [{ name: state.name, roleId: 1, state: state.toObj() }];
            d.current = 0;
            Save.saveAll(d);
            enterTown(true);
            demoNextStep = 0; demoTick = 0; log("start");
         } else {
            // 测试钩子：autoslot=N 直接继续第 N 个角色；autocreate=R 直接创建 R 号英雄
            var p:Object = loaderInfo.parameters;
            if (p.autoslot !== undefined && p.autoslot != "") {
               onSlotContinue(parseInt(p.autoslot, 10));
            } else if (p.autocreate !== undefined && p.autocreate != "") {
               onSlotCreate(parseInt(p.autocreate, 10), GameConfig.heroName(parseInt(p.autocreate, 10)));
            } else {
               // 正常：进入角色选择/创建界面
               showCharSelect();
            }
         }
      }

      // M3：把服务端权威状态"就地"写入现有 state 对象（保持面板引用一致）
      private function applyServerState(o:Object):void
      {
         if (o == null) return;
         if (o.money != null) state.money = o.money;
         if (o.exp != null) state.exp = o.exp;
         if (o.level != null) state.level = o.level;
         if (o.name != null) state.name = o.name;
         if (o.roleId != null) state.roleId = o.roleId;
         state.inventory = o.inventory != null ? o.inventory : {};
         state.equips = o.equips != null ? o.equips : {};
         state.taskProgress = o.taskProgress != null ? o.taskProgress : {};
         state.tasksAccepted = o.tasksAccepted != null ? o.tasksAccepted : {};
         state.tasksDone = o.tasksDone != null ? o.tasksDone : {};
         if (o.mapId != null) state.mapId = o.mapId;
         if (o.px != null) state.px = o.px;
         if (o.py != null) state.py = o.py;
         state.recomputeStats();
         if (o.hp != null) state.hp = Math.min(o.hp, state.maxHp); else state.hp = state.maxHp;
         if (hud != null) hud.redraw();
         if (player != null) { player.state = state; player.redrawHp(); }
         if (inventory != null && inventory.visible) inventory.show();
         if (taskPanel != null && taskPanel.visible) taskPanel.show();
      }

      // 从服务端全量刷新（击杀/交任务/买卖后调用）
      private function refreshFromServer():void
      {
         if (!serverMode) return;
         NetApi.getState(function(o:Object):void {
            if (o != null && o.ok == true && o.state != null) applyServerState(o.state);
         });
      }

      // M3：首次进入时应用服务端权威状态并进入场景
      private function onServerState(o:Object):void
      {
         if (o == null || o.ok != true || o.state == null) {
            status.text = "服务端不可用，回退本地模式。";
            serverMode = false;
            showCharSelect();
            return;
         }
         applyServerState(o.state);
         if (state.name == null || state.name == "") state.name = GameConfig.heroName(state.roleId);
         hideCharSelect();
         status.text = "欢迎，" + state.name + "（服务端权威模式）";
         if (state.mapId === GameConfig.MAP_DUNGEON) enterDungeon(true);
         else enterTown(true);
      }

      // ================= 角色选择/创建 =================
      private function showCharSelect():void
      {
         if (charSelect) { if (charSelect.parent) charSelect.parent.removeChild(charSelect); charSelect = null; }
         // 关闭其它面板
         if (dialog) dialog.hide();
         if (shop) shop.hide();
         if (taskPanel) taskPanel.hide();
         if (inventory) inventory.hide();
         var d:Object = Save.loadAll();
         charSelect = new CharSelect(d.slots);
         charSelect.onContinue = onSlotContinue;
         charSelect.onCreate = onSlotCreate;
         addChild(charSelect);
         status.text = "";
      }

      private function hideCharSelect():void
      {
         if (charSelect) {
            if (charSelect.parent) charSelect.parent.removeChild(charSelect);
            charSelect = null;
         }
      }

      // 继续已有角色
      private function onSlotContinue(idx:int):void
      {
         var d:Object = Save.loadAll();
         if (idx < 0 || idx >= d.slots.length) return;
         var slot:Object = d.slots[idx];
         state = GameState.fromObj(slot.state);
         state.name = slot.name || GameConfig.heroName(state.roleId);
         state.roleId = slot.roleId || state.roleId;
         d.current = idx;
         Save.saveAll(d);
         hideCharSelect();
         hud.state = state;
         hud.redraw();
         if (state.mapId === GameConfig.MAP_DUNGEON) enterDungeon(true);
         else enterTown(true);
      }

      // 创建新角色
      private function onSlotCreate(roleId:int, name:String):void
      {
         var d:Object = Save.loadAll();
         if (d.slots.length >= GameConfig.MAX_SLOTS) return;
         state = new GameState();
         state.roleId = roleId;
         state.name = (name != "" ? name : GameConfig.heroName(roleId));
         d.slots.push({ name: state.name, roleId: roleId, state: state.toObj() });
         d.current = d.slots.length - 1;
         Save.saveAll(d);
         hideCharSelect();
         hud.state = state;
         hud.redraw();
         status.text = "欢迎，" + state.name + "！去找武圣爷爷接任务吧。";
         enterTown(true);
      }

      // ================= Demo 自动演示 =================
      private function log(msg:String):void
      {
         trace("[DEMO] " + msg);
         try { ExternalInterface.call("gfpLog", msg); } catch (e:*) {}
      }

      private function runDemo():void
      {
         try { runDemoInner(); } catch (e:*) { log("DEMO ERROR: " + e); }
      }

      private function stepWait(target:int):Boolean
      {
         if (demoTick >= target) { demoTick = 0; return true; }
         return false;
      }

      private function runDemoInner():void
      {
         demoTick++;
         // 0: 到武圣爷爷 → 对话
         if (demoNextStep === 0 && stepWait(50)) {
            player.x = 1420; player.y = 520;
            onNpcClick(findNpc("10001")); log("open 武圣"); demoNextStep = 1;
         }
         // 1: 接任务 4
         else if (demoNextStep === 1 && stepWait(40)) {
            acceptTask(4); dialog.hide(); log("accept 4"); demoNextStep = 2;
         }
         // 2: 到右奇老师 → 对话
         else if (demoNextStep === 2 && stepWait(40)) {
            player.x = 1720; player.y = 720;
            onNpcClick(findNpc("10004")); log("open 右奇"); demoNextStep = 3;
         }
         // 3: 交任务 4 + 接任务 6
         else if (demoNextStep === 3 && stepWait(40)) {
            completeTask(4); dialog.hide(); acceptTask(6);
            log("complete4 accept6"); demoNextStep = 4;
         }
         // 4: 到副本入口 → 对话
         else if (demoNextStep === 4 && stepWait(40)) {
            player.x = 2450; player.y = 680;
            onNpcClick(findNpc("9999")); demoNextStep = 5;
         }
         // 5: 进副本
         else if (demoNextStep === 5 && stepWait(40)) {
            enterDungeon(); log("enter dungeon"); demoNextStep = 6;
         }
         // 6: 打猴子直到徽章掉落
         else if (demoNextStep === 6) {
            if (demoTick % 8 === 0) {
               var t:Monster = nearestMonster();
               if (t) { player.x = t.x - 40; player.y = t.y; doAttack(); }
            }
            if (state.itemCount(GameConfig.DROP_BADGE) >= 1 || demoTick > 2000) {
               enterTown(); demoNextStep = 7; demoTick = 0;
               log("back badge=" + state.itemCount(GameConfig.DROP_BADGE));
            }
         }
         // 7: 到瑶瑶 → 对话
         else if (demoNextStep === 7 && stepWait(50)) {
            player.x = 1920; player.y = 900;
            onNpcClick(findNpc("10003")); log("open 瑶瑶"); demoNextStep = 8;
         }
         // 8: 交任务 6 + 接任务 7
         else if (demoNextStep === 8 && stepWait(40)) {
            completeTask(6); dialog.hide(); acceptTask(7);
            log("complete6 accept7"); demoNextStep = 9;
         }
         // 9: 到副本入口
         else if (demoNextStep === 9 && stepWait(40)) {
            player.x = 2450; player.y = 680;
            onNpcClick(findNpc("9999")); demoNextStep = 10;
         }
         // 10: 进副本
         else if (demoNextStep === 10 && stepWait(40)) {
            enterDungeon(); log("enter dungeon 2"); demoNextStep = 11;
         }
         // 11: 打 Boss(熊猫) 直到琥珀之力
         else if (demoNextStep === 11) {
            if (demoTick % 8 === 0) {
               var b:Monster = findBoss();
               if (b) { player.x = b.x - 40; player.y = b.y; doAttack(); }
            }
            if (state.itemCount(GameConfig.DROP_AMBER) >= 1 || demoTick > 2500) {
               enterTown(); demoNextStep = 12; demoTick = 0;
               log("back amber=" + state.itemCount(GameConfig.DROP_AMBER));
            }
         }
         // 12: 到瑶瑶交任务 7
         else if (demoNextStep === 12 && stepWait(50)) {
            player.x = 1920; player.y = 900;
            onNpcClick(findNpc("10003")); demoNextStep = 13;
         }
         else if (demoNextStep === 13 && stepWait(40)) {
            completeTask(7); dialog.hide();
            log("DONE money=" + state.money + " exp=" + Math.round(state.exp) + " lv=" + state.level);
            demoNextStep = 99;
         }
      }

      private function findNpc(id:String):Npc
      {
         for (var i:int = 0; i < npcs.length; i++) {
            if (npcs[i].npcId === id) return npcs[i] as Npc;
         }
         return null;
      }

      private function nearestMonster():Monster
      {
         if (!player) return null;
         var best:Monster = null, bd:Number = 1000000000;
         for (var i:int = 0; i < monsters.length; i++) {
            var m:Monster = monsters[i];
            if (m.dead) continue;
            var d:Number = (m.x - player.x) * (m.x - player.x) + (m.y - player.y) * (m.y - player.y);
            if (d < bd) { bd = d; best = m; }
         }
         return best;
      }

      private function findBoss():Monster
      {
         for (var i:int = 0; i < monsters.length; i++) {
            if (monsters[i].isBoss && !monsters[i].dead) return monsters[i] as Monster;
         }
         return nearestMonster();
      }

      // ================= 场景 =================
      private function enterTown(resume:Boolean = false):void
      {
         inDungeon = false;
         if (dialog) dialog.hide();
         if (!resume) state.mapId = GameConfig.MAP_TOWN;
         loadMapScene(GameConfig.MAP_TOWN);
      }

      private function enterDungeon(resume:Boolean = false):void
      {
         inDungeon = true;
         if (dialog) dialog.hide();
         if (!resume) state.mapId = GameConfig.MAP_DUNGEON;
         loadMapScene(GameConfig.MAP_DUNGEON);
      }

      private function loadMapScene(mapId:String):void
      {
         loading = true;
         clearEntity();
         var loader:Loader = new Loader();
         loader.contentLoaderInfo.addEventListener(Event.COMPLETE, function(e:Event):void {
            try {
               var mc:DisplayObject = loader.content;
               mapLayer.addChild(mc);
               if (mapId === GameConfig.MAP_TOWN) placeTown();
               else placeDungeon();
               loading = false;
               status.text = mapId === GameConfig.MAP_TOWN
                  ? "主城 - 找武圣爷爷接任务，找商人买药，或下副本" : "副本 - 击败怪物！";
               log("map loaded " + mapId);
            } catch (err:*) {
               log("MAP ERR " + mapId + " : " + err);
               loading = false;
            }
         });
         loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR, function(e:Event):void {
            status.text = "地图加载失败: " + mapId;
            loading = false;
         });
         loader.load(new URLRequest(GameConfig.SWF_ROOT + "/res/map/swf/" + mapId + ".swf"));
      }

      private function clearEntity():void
      {
         while (entityLayer.numChildren > 0) entityLayer.removeChildAt(0);
         while (mapLayer.numChildren > 0) mapLayer.removeChildAt(0);
         monsters = [];
         npcs = [];
         player = null;
      }

      private function placeTown():void
      {
         player = new Player(state);
         player.x = state.px; player.y = state.py;
         player.setKeys(keys);
         player.onAttack = onPlayerAttack;
         player.loadBody(null);
         entityLayer.addChild(player);

         var cfg:Array = GameConfig.NPCS;
         for (var i:int = 0; i < cfg.length; i++) {
            var n:Object = cfg[i];
            addNpc(n.id, n.name, n.kind, n.shop || "", n.x, n.y, n.icon);
         }
      }

      private function placeDungeon():void
      {
         player = new Player(state);
         player.x = 250; player.y = 520;
         player.setKeys(keys);
         player.onAttack = onPlayerAttack;
         player.loadBody(null);
         entityLayer.addChild(player);

         var spawns:Array = [
            { id: 1, x: 900, y: 420 }, { id: 1, x: 1000, y: 700 }, { id: 1, x: 1200, y: 380 },
            { id: 1, x: 1350, y: 620 },
            { id: 2, x: 1450, y: 760 }, { id: 2, x: 1600, y: 500 },
            { id: 3, x: 1950, y: 500, boss: true }
         ];
         for (var i:int = 0; i < spawns.length; i++) {
            var sp:Object = spawns[i];
            var def:Object = Models.monster(sp.id);
            if (!def) def = { id: sp.id, name: "怪物" + sp.id, hp: 200, atk: 10, speed: 100, length: 70 };
            var m:Monster = new Monster(def, sp.boss === true);
            m.x = sp.x; m.y = sp.y;
            m.loadBody(null);
            entityLayer.addChild(m);
            monsters.push(m);
         }
      }

      private function addNpc(id:String, name:String, kind:String, shopId:String, x:Number, y:Number, icon:String):void
      {
         var n:Npc = new Npc(id, name, kind, shopId, icon);
         n.x = x; n.y = y;
         n.loadBody(null);
         n.onClick = onNpcClick;
         entityLayer.addChild(n);
         npcs.push(n);
      }

      private function onNpcClick(n:Npc):void
      {
         if (loading) return;
         var d:Object = Models.dialogs[n.npcId];
         dialog.show(n, d);
      }

      // ================= 输入 =================
      private function onKey(e:KeyboardEvent):void { keys[e.keyCode] = true; if (e.keyCode === Keyboard.SPACE) doAttack(); }
      private function onKeyUp(e:KeyboardEvent):void { keys[e.keyCode] = false; }

      private function doAttack():void
      {
         if (!player || loading) return;
         player.tryAttack();
      }

      private function onPlayerAttack(p:Player):void
      {
         for (var i:int = 0; i < monsters.length; i++) {
            var m:Monster = monsters[i];
            if (m.dead) continue;
            var dx:Number = m.x - p.x, dy:Number = m.y - p.y;
            var dist:Number = Math.sqrt(dx * dx + dy * dy);
            if (dist < 90) {
               var dmg:Number = state.atk + Math.floor(Math.random() * 6);
               var killed:Boolean = m.takeDamage(dmg);
               showHit(m.x, m.y - 60, "-" + dmg);
               if (killed) onMonsterKilled(m);
               break;
            }
         }
      }

      // ================= 击杀/掉落 =================
      private function onMonsterKilled(m:Monster):void
      {
         var def:Object = m.def;
         if (serverMode) {
            NetApi.kill(def.id, m.isBoss, function(o:Object):void {
               if (o != null && o.ok == true) {
                  if (o.ups > 0) showHit(player.x, player.y - 90, "升级! Lv" + o.level);
                  showHit(m.x, m.y - 80, "+" + o.money + "豆 +" + o.exp + "经验");
                  if (o.drops != null && o.drops.length > 0)
                     showHit(player.x, player.y - 100, "获得 " + o.drops.length + " 件");
                  refreshFromServer();
               }
            });
            log("kill " + def.id + " " + def.name + " (server)");
            m.die(function():void {
               setTimeout(function():void { if (m.parent) m.parent.removeChild(m); }, 500);
            });
            if (inDungeon) {
               var alive0:int = 0;
               for (var j:int = 0; j < monsters.length; j++) if (!monsters[j].dead) alive0++;
               if (alive0 === 0) status.text = "副本通关！点击'回主城'继续。";
            }
            return;
         }
         // 金钱
         var moneyGain:Number = GameConfig.MONSTER_MONEY_MIN +
            Math.floor(Math.random() * (GameConfig.MONSTER_MONEY_MAX - GameConfig.MONSTER_MONEY_MIN + 1));
         if (m.isBoss) moneyGain *= GameConfig.BOSS_MONEY_MULT;
         state.money += moneyGain;
         // 经验（用覆盖表或默认）
         var expGain:Number = 0;
         if (def.yieldingExp > 0) expGain = def.yieldingExp * (m.isBoss ? 3 : 1);
         else {
            var st:Object = GameConfig.MONSTER_STATS[String(def.id)];
            expGain = st ? st.exp : 30;
            if (m.isBoss) expGain *= 3;
         }
         var ups:int = state.addExp(expGain);

         // 掉落判定（demo 模式保证必掉，便于自动验证）
         var task6:Boolean = state.tasksAccepted[6] === true && !state.tasksDone[6];
         var task7:Boolean = state.tasksAccepted[7] === true && !state.tasksDone[7];
         if (task6) { if (demo) rollDrop(GameConfig.DROP_BADGE, 10000); else rollDrop(GameConfig.DROP_BADGE, GameConfig.DROP_BADGE_ODDS); }
         if (task7 && m.isBoss) rollDrop(GameConfig.DROP_AMBER, GameConfig.DROP_AMBER_ODDS);
         if (m.isBoss) rollDrop(GameConfig.DROP_ARMOR, GameConfig.DROP_ARMOR_ODDS);
         rollDrop(GameConfig.DROP_POTION, GameConfig.DROP_POTION_ODDS);
         rollDrop(GameConfig.DROP_POTION2, GameConfig.DROP_POTION2_ODDS);

         if (ups > 0) showHit(player.x, player.y - 90, "升级! Lv" + state.level);
         showHit(m.x, m.y - 80, "+" + moneyGain + "豆 +" + expGain + "经验");
         log("kill " + def.id + " " + def.name);
         state.persist();
         hud.redraw();

         m.die(function():void {
            setTimeout(function():void {
               if (m.parent) m.parent.removeChild(m);
            }, 500);
         });

         if (inDungeon) {
            var alive:int = 0;
            for (var i:int = 0; i < monsters.length; i++) if (!monsters[i].dead) alive++;
            if (alive === 0) status.text = "副本通关！点击'回主城'继续。";
         }
      }

      private function rollDrop(itemId:int, odds:int):void
      {
         if (Math.random() * 10000 < odds) {
            state.addItem(itemId, 1);
            showHit(player.x, player.y - 100, "获得:" + Models.itemName(itemId));
         }
      }

      private function showHit(x:Number, y:Number, txt:String):void
      {
         lastHitText.x = x - 30;
         lastHitText.y = y;
         lastHitText.text = txt;
         lastHitText.textColor = 0xffdd55;
      }

      // ================= 任务链 =================
      private function chainTask(tid:int):Object
      {
         var chain:Array = GameConfig.TASK_CHAIN;
         for (var i:int = 0; i < chain.length; i++) {
            if (chain[i].id === tid) return chain[i];
         }
         return null;
      }

      private function taskComplete(t:Object):Boolean
      {
         if (t.type == "dialog") return true;
         if (t.type == "collect") return state.itemCount(t.itemId) >= t.count;
         return false;
      }

      private function acceptTask(tid:int):void
      {
         var t:Object = chainTask(tid);
         if (!t) return;
         if (serverMode) {
            NetApi.taskAccept(tid, function(o:Object):void {
               if (o != null && o.ok == true) {
                  state.tasksAccepted[tid] = true;
                  status.text = "已接任务（服务端）：" + t.name;
                  hud.redraw();
                  if (taskPanel != null && taskPanel.visible) taskPanel.show();
               } else status.text = "接取失败";
            });
            return;
         }
         state.tasksAccepted[tid] = true;
         state.persist();
         status.text = "已接任务：" + t.name;
         hud.redraw();
      }

      private function completeTask(tid:int):void
      {
         var t:Object = chainTask(tid);
         if (!t) return;
         if (serverMode) {
            NetApi.taskComplete(tid, function(o:Object):void {
               if (o != null && o.ok == true) {
                  status.text = "任务完成（服务端）：+" + o.money + "豆 +" + o.exp + "经验";
                  refreshFromServer();
               } else status.text = "任务未完成";
            });
            return;
         }
         if (!taskComplete(t)) { status.text = "任务未完成"; return; }
         if (t.money) state.money += t.money;
         if (t.exp) state.addExp(t.exp);
         if (t.item && t.item.give_id) state.addItem(t.item.give_id, 1);
         if (t.type == "collect") state.removeItem(t.itemId, t.count);
         state.tasksDone[tid] = true;
         state.persist();
         hud.redraw();
         status.text = "任务完成：" + t.name + "！奖励已发放。";
      }

      // ================= 主循环 =================
      private function onFrame(e:Event):void
      {
         // 角色选择界面打开时暂停游戏
         if (loading || !player || charSelect) return;
         player.update();
         for (var i:int = 0; i < monsters.length; i++) {
            var m:Monster = monsters[i];
            if (m.dead) continue;
            var dmg:Number = m.update(player.x, player.y);
            if (dmg > 0) {
               player.takeDamage(dmg);
               showHit(player.x, player.y - 60, "-" + dmg);
               hud.redraw();
               if (state.hp <= 0) { onPlayerDeath(); break; }
            }
         }
         updateCamera();
         if (demo) runDemo();
      }

      private function updateCamera():void
      {
         if (!player) return;
         var targetX:Number = player.x - 480;
         var targetY:Number = player.y - 300;
         camX += (targetX - camX) * 0.12;
         camY += (targetY - camY) * 0.12;
         scene.x = -camX;
         scene.y = -camY;
      }

      private function onPlayerDeath():void
      {
         log("PLAYER DEATH hp=" + state.hp);
         status.text = "你被击败了！已送你回主城（HP 恢复）。";
         state.hp = state.maxHp;
         state.persist();
         enterTown();
      }
   }
}
