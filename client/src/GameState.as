package
{
   // 游戏状态（可序列化到 SharedObject）
   public class GameState
   {
      public var money:Number = 200;        // 功夫豆
      public var exp:Number = 0;            // 当前等级内累计经验
      public var level:int = 1;             // 等级
      public var hp:Number = 400;           // 当前 HP
      public var maxHp:Number = 400;        // 最大 HP（含装备）
      public var atk:Number = 30;           // 攻击力（含装备）
      public var def:Number = 5;            // 防御（含装备）
      public var name:String = "";          // 角色名（可自定义）
      public var roleId:int = 1;            // 英雄 id（1-6，对应 GameConfig.HEROES）
      public var inventory:Object = {};     // 物品id -> 数量
      public var equips:Object = {};        // EquipPart -> itemId（穿戴中）
      public var taskProgress:Object = {};  // 任务id -> 进度（击杀/收集数）
      public var tasksAccepted:Object = {}; // 任务id -> true（已接）
      public var tasksDone:Object = {};     // 任务id -> true（已完成）
      public var mapId:String = GameConfig.MAP_TOWN;
      public var px:Number = 1500, py:Number = 620; // 玩家位置（主城出生点）

      public function GameState()
      {
         recomputeStats();
         hp = maxHp;
         if (name == "") name = GameConfig.heroName(roleId);
      }

      public function toObj():Object
      {
         return { money: money, exp: exp, level: level, hp: hp, maxHp: maxHp, atk: atk, def: def,
            name: name, roleId: roleId,
            inventory: inventory, equips: equips, taskProgress: taskProgress, tasksAccepted: tasksAccepted,
            tasksDone: tasksDone, mapId: mapId, px: px, py: py };
      }

      public static function fromObj(o:Object):GameState
      {
         var s:GameState = new GameState();
         if (!o) return s;
         s.money = o.money !== undefined ? o.money : s.money;
         s.exp = o.exp !== undefined ? o.exp : s.exp;
         s.level = o.level !== undefined ? o.level : s.level;
         s.name = o.name !== undefined ? o.name : s.name;
         s.roleId = o.roleId !== undefined ? o.roleId : (o.role || s.roleId);
         s.inventory = o.inventory || {};
         s.equips = o.equips || {};
         s.taskProgress = o.taskProgress || {};
         s.tasksAccepted = o.tasksAccepted || {};
         s.tasksDone = o.tasksDone || {};
         s.mapId = o.mapId || GameConfig.MAP_TOWN;
         s.px = o.px !== undefined ? o.px : 1500;
         s.py = o.py !== undefined ? o.py : 620;
         s.recomputeStats();
         // HP 保持比例（读档后）
         if (o.hp !== undefined) s.hp = Math.min(o.hp, s.maxHp);
         else s.hp = s.maxHp;
         return s;
      }

      // 重算基础+装备属性
      public function recomputeStats():void
      {
         var baseHp:Number = GameConfig.BASE_HP + (level - 1) * GameConfig.LEVEL_HP_GROWTH;
         var baseAtk:Number = GameConfig.BASE_ATK + (level - 1) * GameConfig.LEVEL_ATK_GROWTH;
         var baseDef:Number = GameConfig.BASE_DEF + (level - 1) * GameConfig.LEVEL_DEF_GROWTH;
         var eqAtk:Number = 0, eqDef:Number = 0, eqHp:Number = 0;
         for (var part:String in equips) {
            var it:Object = Models.attires[equips[part]];
            if (!it) continue;
            eqAtk += GameConfig.parseRange(it.atk);
            eqDef += GameConfig.parseRange(it.def);
            eqHp += (it.hp > 0 ? it.hp : 0);
         }
         maxHp = baseHp + eqHp;
         atk = baseAtk + eqAtk;
         def = baseDef + eqDef;
         if (hp > maxHp) hp = maxHp;
      }

      // 加经验并处理升级；返回升级次数
      public function addExp(amount:Number):int
      {
         exp += amount;
         var ups:int = 0;
         while (exp >= GameConfig.expToNext(level)) {
            exp -= GameConfig.expToNext(level);
            level++;
            ups++;
         }
         if (ups > 0) {
            recomputeStats();
            hp = maxHp; // 升级回满
         }
         return ups;
      }

      public function addItem(id:int, cnt:int):void
      {
         inventory[id] = (inventory[id] || 0) + cnt;
      }
      public function removeItem(id:int, cnt:int):Boolean
      {
         var have:int = inventory[id] || 0;
         if (have < cnt) return false;
         inventory[id] = have - cnt;
         return true;
      }
      public function itemCount(id:int):int { return inventory[id] || 0; }

      // 穿戴装备（返回是否成功）
      public function equip(itemId:int):Boolean
      {
         var it:Object = Models.attires[itemId];
         if (!it) return false;
         if (itemCount(itemId) < 1) return false;
         var part:int = it.equipPart;
         if (part <= 0) return false;
         removeItem(itemId, 1);
         equips[part] = itemId;
         recomputeStats();
         return true;
      }

      // 卸下装备
      public function unequip(part:int):void
      {
         if (equips[part] !== undefined) {
            addItem(equips[part], 1);
            delete equips[part];
            recomputeStats();
         }
      }

      // 使用药品（回血），items_nor 药品
      public function usePotion(itemId:int):Boolean
      {
         var it:Object = Models.items[itemId];
         if (!it || itemCount(itemId) < 1) return false;
         // 回血量按物品（次级回血丸 +200；无字段则 +150）
         var healAmt:Number = itemId === 1303001 ? 200 : (itemId === 1303002 ? 400 : 150);
         if (hp >= maxHp) return false;
         removeItem(itemId, 1);
         hp = Math.min(maxHp, hp + healAmt);
         return true;
      }

      public function persist():void { Save.persist(toObj()); }
   }
}
