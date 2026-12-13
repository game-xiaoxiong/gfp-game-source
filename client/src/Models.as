package
{
   // 数据模型（从 JSON 解析）
   public class Models
   {
      // ---------- 物品 ----------
      public static var items:Object = {};        // id -> {id,name,price,...}
      public static var attires:Object = {};      // id -> 装备

      public static function item(id:int):Object { return items[id] || attires[id] || null; }
      public static function itemName(id:int):String
      {
         var it:Object = item(id);
         return it ? it.name : ("物品" + id);
      }

      // ---------- 任务 ----------
      public static var tasks:Object = {};        // id -> task
      public static function task(id:int):Object { return tasks[id]; }

      // ---------- 商店商品 ----------
      public static var shopProducts:Array = [];  // [{name,icon,items:[{id,name,price(首个store)},...]}]

      // ---------- 怪物 ----------
      public static var monsters:Object = {};     // id -> monster
      public static function monster(id:int):Object { return monsters[id]; }

      // ---------- NPC ----------
      public static var npcs:Object = {};         // id -> {mapId,x,y,...}
      public static var dialogs:Object = {};      // id -> {name,first,tasks}
      public static var shops:Object = {};        // 商店id -> {name,items}

      // 从 JSON 对象填充
      public static function loadFromJson(name:String, obj:Object):void
      {
         switch (name) {
            case "items_nor.json": items = obj; break;
            case "items_attire.json": attires = obj; break;
            case "tasks.json": tasks = obj; break;
            case "shopProducts.json":
               shopProducts = [];
               var prods:Array = (obj as Object).products || [];
               for (var i:int = 0; i < prods.length; i++) {
                  var p:Object = prods[i];
                  var entry:Object = { name: p.name, icon: p.icon, itemId: 0, price: 0 };
                  if (p.items && p.items.length > 0) entry.itemId = p.items[0].id;
                  if (p.stores && p.stores.length > 0) entry.price = p.stores[0].price;
                  shopProducts.push(entry);
               }
               break;
            case "monsters.json": monsters = obj; break;
            case "npcs.json": npcs = obj; break;
            case "dialogs.json": dialogs = obj; break;
            case "shops.json": shops = obj; break;
         }
      }

      public static function files():Array
      {
         return ["items_nor.json", "items_attire.json", "tasks.json", "shopProducts.json",
            "monsters.json", "npcs.json", "dialogs.json", "shops.json"];
      }
   }
}
