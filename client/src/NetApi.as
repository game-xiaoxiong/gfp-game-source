package
{
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLRequestMethod;
   import flash.events.Event;
   import flash.events.IOErrorEvent;

   // M3 权威状态客户端（HTTP 同源 JSON API）
   // 服务端为唯一权威：客户端只提交意图(taskId/itemId/monsterId)，金额/经验/掉落由服务端计算。
   // 断线重连：任何时刻调用 getState() 重新拉取即可恢复。
   // 用法：NetApi.uid = 1; NetApi.getState(onState); NetApi.taskComplete(4, onReward);
   public class NetApi
   {
      public static var uid:int = 1;
      private static var base:String = "/api";

      // POST JSON
      private static function post(path:String, params:Object, onOk:Function):void
      {
         var req:URLRequest = new URLRequest(base + path);
         req.method = URLRequestMethod.POST;
         req.contentType = "application/json";
         try { req.data = JSON.stringify(params); } catch (e:*) {}
         var loader:URLLoader = new URLLoader();
         loader.addEventListener(Event.COMPLETE, function(e:Event):void {
            var obj:Object = null;
            try { obj = JSON.parse(loader.data as String); } catch (err:*) {}
            if (onOk != null) onOk(obj);
         });
         loader.addEventListener(IOErrorEvent.IO_ERROR, function(e:Event):void {
            if (onOk != null) onOk(null);
         });
         loader.load(req);
      }

      // GET
      private static function get(path:String, params:Object, onOk:Function):void
      {
         var qs:String = "?uid=" + uid;
         if (params != null) {
            for (var k:String in params) qs += "&" + k + "=" + params[k];
         }
         var loader:URLLoader = new URLLoader();
         loader.addEventListener(Event.COMPLETE, function(e:Event):void {
            var obj:Object = null;
            try { obj = JSON.parse(loader.data as String); } catch (err:*) {}
            if (onOk != null) onOk(obj);
         });
         loader.addEventListener(IOErrorEvent.IO_ERROR, function(e:Event):void {
            if (onOk != null) onOk(null);
         });
         loader.load(new URLRequest(base + path + qs));
      }

      // ---- 状态 ----
      public static function getState(onOk:Function):void { get("/state", null, onOk); }
      public static function createState(roleId:int, name:String, onOk:Function):void {
         post("/state", { uid: uid, roleId: roleId, name: name }, onOk);
      }

      // ---- 任务 ----
      public static function taskSync(onOk:Function):void { get("/task/sync", null, onOk); }
      public static function taskAccept(tid:int, onOk:Function):void { post("/task/accept", { uid: uid, taskId: tid }, onOk); }
      public static function taskComplete(tid:int, onOk:Function):void { post("/task/complete", { uid: uid, taskId: tid }, onOk); }

      // ---- 物品/装备 ----
      public static function potion(itemId:int, onOk:Function):void { post("/potion", { uid: uid, itemId: itemId }, onOk); }
      public static function equip(itemId:int, onOk:Function):void { post("/equip", { uid: uid, itemId: itemId }, onOk); }
      public static function unequip(part:int, onOk:Function):void { post("/unequip", { uid: uid, part: part }, onOk); }
      public static function addItem(itemId:int, count:int, onOk:Function):void { post("/item/add", { uid: uid, itemId: itemId, count: count }, onOk); }
      public static function buy(itemId:int, count:int, onOk:Function):void { post("/buy", { uid: uid, itemId: itemId, count: count }, onOk); }

      // ---- 战斗 ----
      public static function attack(onOk:Function):void { post("/attack", { uid: uid }, onOk); }
      public static function kill(monsterId:int, isBoss:Boolean, onOk:Function):void {
         post("/kill", { uid: uid, monsterId: monsterId, isBoss: isBoss }, onOk);
      }
   }
}
