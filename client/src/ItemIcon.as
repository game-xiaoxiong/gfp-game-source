package
{
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.geom.Rectangle;

   // 加载库 SWF 符号 "item" 并缩放到指定尺寸（带独立域，避免互相污染）
   public class ItemIcon
   {
      public static function load(url:String, holder:Sprite, size:Number, onDone:Function = null):void
      {
         var loader:Loader = new Loader();
         var ctx:LoaderContext = new LoaderContext(false, new ApplicationDomain());
         loader.contentLoaderInfo.addEventListener(Event.COMPLETE, function(e:Event):void {
            try {
               var dom:ApplicationDomain = loader.contentLoaderInfo.applicationDomain;
               if (dom.hasDefinition("item")) {
                  var cls:Class = dom.getDefinition("item") as Class;
                  var mc:MovieClip = new cls() as MovieClip;
                  var sc:Number = Math.min(size / mc.width, size / mc.height);
                  mc.scaleX = sc; mc.scaleY = sc;
                  mc.x = (size - mc.width * sc) / 2;
                  mc.y = (size - mc.height * sc) / 2;
                  holder.addChild(mc);
                  if (onDone) onDone(mc);
               } else if (onDone) onDone(null);
            } catch (err:*) { if (onDone) onDone(null); }
         });
         loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR, function(e:Event):void {
            if (onDone) onDone(null);
         });
         loader.load(new URLRequest(url), ctx);
      }
   }
}
