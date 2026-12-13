package
{
   // 游戏配置常量 + 数值表（正式可玩版）
   public class GameConfig
   {
      // 资源根（HTTP 服务根=gfp-loc，SWF 位于 /offline/build/）
      public static const SWF_ROOT:String = "/swf";
      public static const DATA_ROOT:String = "/offline/data";

      // 地图
      public static const MAP_TOWN:String = "1";    // 主城（武圣大殿）
      public static const MAP_DUNGEON:String = "2"; // 副本（沙地试炼场）

      // 玩家职业（兼容旧字段，实际以 GameState.roleId 为准）
      public static const PLAYER_ROLE:int = 1;
      public static const PLAYER_ICON:String = "1";

      // ---------- 可创建角色（6 名英雄） ----------
      // roleId / name(默认名) / icon(role/icon) / prev(role/prev 立绘) / desc
      public static const HEROES:Array = [
         { roleId: 1, name: "灵猴", icon: "1", prev: "1", desc: "敏捷的灵猴，身手矫健。" },
         { roleId: 2, name: "兔娘", icon: "2", prev: "2", desc: "温柔的兔娘，善用巧劲。" },
         { roleId: 3, name: "熊猫侠", icon: "3", prev: "3", desc: "憨厚的熊猫，皮糙肉厚。" },
         { roleId: 4, name: "龙太子", icon: "4", prev: "4", desc: "高贵的龙人，御气如风。" },
         { roleId: 5, name: "虎少侠", icon: "5", prev: "5", desc: "勇猛的虎侠，力大无穷。" },
         { roleId: 6, name: "九尾狐", icon: "6", prev: "6", desc: "灵动的狐仙，来去无踪。" }
      ];
      // 最大可创建角色数（多存档位）
      public static const MAX_SLOTS:int = 4;

      // 窗口/可视区
      public static const VIEW_W:Number = 960;
      public static const VIEW_H:Number = 600;

      // 存档键（v3 支持多角色）
      public static const SAVE_KEY:String = "gfp_offline_save_v3";

      // ---------- 玩家升级曲线 ----------
      // 升级到 Lv(n+1) 所需经验 = LEVEL_EXP_BASE + n*n*LEVEL_EXP_GROWTH
      public static const LEVEL_EXP_BASE:int = 1500;
      public static const LEVEL_EXP_GROWTH:int = 500;
      // 每级属性成长
      public static const LEVEL_HP_GROWTH:Number = 60;
      public static const LEVEL_ATK_GROWTH:Number = 4;
      public static const LEVEL_DEF_GROWTH:Number = 2;

      // 玩家基础属性（Lv1）
      public static const BASE_HP:Number = 400;
      public static const BASE_ATK:Number = 30;
      public static const BASE_DEF:Number = 5;

      // ---------- 怪物战斗数值覆盖（官方新手怪 atk/exp=0，此处给合理值） ----------
      // id -> {hp, atk, exp, speed}
      public static const MONSTER_STATS:Object = {
         "1": { hp: 180, atk: 10, exp: 60,  speed: 110 },  // 猴子
         "2": { hp: 160, atk: 9,  exp: 55,  speed: 115 },  // 兔子
         "3": { hp: 220, atk: 14, exp: 80,  speed: 105 },  // 熊猫（Boss）
         "4": { hp: 200, atk: 12, exp: 70,  speed: 120 }   // 少女
      };

      // ---------- 副本掉落表（概率为 0~10000 万分比） ----------
      // 普通怪：药 / 奇灵散 / 徽章（任务6）
      public static const DROP_POTION:int = 1303001;   // 次级回血丸
      public static const DROP_POTION2:int = 1400004;  // 奇灵散
      public static const DROP_BADGE:int = 1500063;    // 巴鲁的徽章（任务6）
      public static const DROP_AMBER:int = 100611;     // 琥珀之力（任务7 Boss）
      public static const DROP_ARMOR:int = 100580;     // 稚菊服（装备）

      // 每击杀掉落判定
      public static const DROP_POTION_ODDS:int = 3000;  // 30% 药
      public static const DROP_POTION2_ODDS:int = 1500; // 15% 奇灵散
      public static const DROP_BADGE_ODDS:int = 2500;   // 25% 徽章（任务6进行中）
      public static const DROP_AMBER_ODDS:int = 10000;  // Boss 必掉琥珀（任务7进行中）
      public static const DROP_ARMOR_ODDS:int = 5000;   // Boss 50% 掉装备

      // 击杀金钱
      public static const MONSTER_MONEY_MIN:int = 8;
      public static const MONSTER_MONEY_MAX:int = 25;
      public static const BOSS_MONEY_MULT:Number = 3;

      // ---------- 主城 NPC（id 对应官方编号，形象用 role/icon/<iconId>） ----------
      // kind: task|shop|dungeon ; 位置为地图1坐标
      public static const NPCS:Array = [
         { id: "10001", name: "武圣爷爷", kind: "task", icon: "1002", x: 1380, y: 460 },
         { id: "10004", name: "右奇老师", kind: "task", icon: "1003", x: 1720, y: 720 },
         { id: "10003", name: "瑶瑶",     kind: "task", icon: "1004", x: 1920, y: 900 },
         { id: "10002", name: "药师",     kind: "shop", shop: "10002", icon: "1005", x: 1620, y: 880 },
         { id: "10012", name: "老狸猫商人", kind: "shop", shop: "10012", icon: "1012", x: 1820, y: 470 },
         { id: "9999",  name: "副本入口", kind: "dungeon", icon: "1006", x: 2480, y: 650 }
      ];

      // ---------- 任务链（官方主线 4→6→7） ----------
      // acceptNpc: 接取NPC; overNpc: 交付NPC; type: dialog|kill|collect
      public static const TASK_CHAIN:Array = [
         { id: 4, name: "寻找右奇", acceptNpc: "10001", overNpc: "10004",
           type: "dialog", desc: "去跟右奇老师对话",
           money: 241, exp: 2000, item: { give_id: 100580, name: "稚菊服" } },
         { id: 6, name: "巴鲁的徽章", acceptNpc: "10004", overNpc: "10003",
           type: "collect", itemId: 1500063, count: 1, monsterId: 1,
           desc: "在副本击败猴子，收集巴鲁的徽章",
           money: 600, exp: 3000 },
         { id: 7, name: "神秘宝箱", acceptNpc: "10003", overNpc: "10003",
           type: "collect", itemId: 100611, count: 1, monsterId: 3, bossOnly: true,
           desc: "击败副本首领熊猫，获得琥珀之力",
           money: 1206, exp: 1000 }
      ];

      // 物品工具
      public static function itemIcon(id:int):String
      {
         var it:Object = Models.attires[id];
         var rid:int = it ? (it.resID || 0) : 0;
         var iconId:int = rid > 0 ? rid : id;
         return GameConfig.SWF_ROOT + "/res/item/icon/" + iconId + ".swf";
      }

      // 解析装备属性范围 "10 12" -> 平均
      public static function parseRange(s:String):Number
      {
         if (!s) return 0;
         var parts:Array = s.split(" ");
         var sum:Number = 0, n:int = 0;
         for (var i:int = 0; i < parts.length; i++) {
            if (parts[i] != "") { sum += parseFloat(parts[i]); n++; }
         }
         return n > 0 ? Math.round(sum / n) : 0;
      }

      // 升级经验需求：Lv(n) 升到下一级
      public static function expToNext(level:int):Number
      {
         return LEVEL_EXP_BASE + (level - 1) * (level - 1) * LEVEL_EXP_GROWTH;
      }

      // 按 roleId 取英雄定义
      public static function hero(roleId:int):Object
      {
         for (var i:int = 0; i < HEROES.length; i++) {
            if (HEROES[i].roleId === roleId) return HEROES[i];
         }
         return HEROES[0];
      }
      public static function heroName(roleId:int):String { return hero(roleId).name; }
      // 玩家立绘（role/prev/<prevId>）
      public static function heroPrev(roleId:int):String
      {
         return GameConfig.SWF_ROOT + "/res/role/prev/" + hero(roleId).prev + ".swf";
      }
      public static function heroIcon(roleId:int):String
      {
         return GameConfig.SWF_ROOT + "/res/role/icon/" + hero(roleId).icon + ".swf";
      }
   }
}
