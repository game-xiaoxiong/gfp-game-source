package
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;

   // 加载所有 JSON 数据，完成后回调
   public class DataStore extends EventDispatcher
   {
      public static const LOADED:String = "loaded";

      private var files:Array;
      private var done:int = 0;

      public function DataStore()
      {
         super();
      }

      public function start():void
      {
         files = Models.files();
         for (var i:int = 0; i < files.length; i++) loadOne(files[i]);
      }

      private function loadOne(name:String):void
      {
         var loader:URLLoader = new URLLoader();
         loader.addEventListener(Event.COMPLETE, function(e:Event):void {
            try {
               var obj:Object = JSON.parse(loader.data as String);
               Models.loadFromJson(name, obj);
            } catch (err:*) {
               trace("[DataStore] JSON parse fail: " + name);
            }
            done++;
            if (done >= files.length) dispatchEvent(new Event(LOADED));
         });
         loader.addEventListener(IOErrorEvent.IO_ERROR, function(e:Event):void {
            trace("[DataStore] load fail: " + name);
            done++;
            if (done >= files.length) dispatchEvent(new Event(LOADED));
         });
         loader.load(new URLRequest(GameConfig.DATA_ROOT + "/" + name));
      }
   }
}
