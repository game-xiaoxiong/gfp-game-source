package
{
   import flash.net.SharedObject;

   // 本地存档（SharedObject，v3 多角色）
   // 结构: { slots: [{ name, roleId, state:{...} }, ...], current: int }
   public class Save
   {
      private static var so:SharedObject;

      private static function getSO():SharedObject
      {
         if (!so) so = SharedObject.getLocal(GameConfig.SAVE_KEY);
         return so;
      }

      // 读取全部存档（slots 数组 + 当前索引）
      public static function loadAll():Object
      {
         var so:SharedObject = getSO();
         var d:Object = so.data.save || {};
         if (!d.slots) d.slots = [];
         if (d.current === undefined) d.current = -1;
         return d;
      }

      // 保存全部存档
      public static function saveAll(data:Object):void
      {
         var so:SharedObject = getSO();
         so.data.save = data;
         try { so.flush(); } catch (e:*) {}
      }

      // 单角色存档（当前索引）——兼容旧调用
      public static function persist(state:Object):void
      {
         var d:Object = loadAll();
         if (d.current >= 0 && d.current < d.slots.length) {
            d.slots[d.current].state = state;
         } else if (d.slots.length > 0) {
            d.current = d.slots.length - 1;
            d.slots[d.current].state = state;
         }
         saveAll(d);
      }

      public static function clear():void
      {
         var so:SharedObject = getSO();
         if (so) { so.clear(); }
      }
   }
}
