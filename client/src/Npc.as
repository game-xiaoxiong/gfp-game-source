package
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.display.Loader;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.text.TextFieldAutoSize;

   // NPC：形象 + 名字 + 点击交互
   public class Npc extends Sprite
   {
      public var npcId:String;       // 官方 NPC 编号（如 10001 武圣爷爷）
      public var npcName:String;
      public var kind:String;        // "task" | "shop" | "dungeon"
      public var shopId:String;      // kind=shop 时对应 shops.json 的商店id
      public var iconId:String;      // role/icon 素材 id（空则用 npcId）
      public var onClick:Function;

      private var body:MovieClip;
      private var label:TextField;
      private var shadow:Sprite;
      private var idleT:int = 0;

      public function Npc(id:String, name:String, k:String, shop:String = "", icon:String = "")
      {
         super();
         this.npcId = id;
         this.npcName = name;
         this.kind = k;
         this.shopId = shop;
         this.iconId = icon != "" ? icon : id;
         this.buttonMode = true;
         this.mouseChildren = false;
         // 地面阴影
         shadow = new Sprite();
         shadow.graphics.beginFill(0x000000, 0.28);
         shadow.graphics.drawEllipse(-30, -4, 60, 12);
         shadow.graphics.endFill();
         addChild(shadow);
         buildLabel();
         var self:Npc = this;
         this.addEventListener(MouseEvent.CLICK, function(e:MouseEvent):void {
            if (onClick != null) onClick(self);
         });
         addEventListener(Event.ENTER_FRAME, onNpcFrame);
      }

      // 轻微呼吸 + 上下浮动
      private function onNpcFrame(e:Event):void
      {
         idleT++;
         if (body) {
            body.y = -body.height + Math.sin(idleT * 0.06) * 2.5;
            body.scaleY = 1 + Math.sin(idleT * 0.06) * 0.015;
         }
      }

      private function buildLabel():void
      {
         label = new TextField();
         label.text = npcName;
         label.textColor = 0xffffcc;
         label.autoSize = TextFieldAutoSize.LEFT;
         label.selectable = false;
         label.y = -(140);
         label.x = -label.width / 2;
         var tf:TextFormat = new TextFormat();
         tf.size = 13; tf.bold = true;
         label.defaultTextFormat = tf;
         addChild(label);
      }

      public function loadBody(onDone:Function):void
      {
         var loader:Loader = new Loader();
         var ctx:LoaderContext = new LoaderContext(false, new ApplicationDomain());
         loader.contentLoaderInfo.addEventListener(Event.COMPLETE, function(e:Event):void {
            var dom:ApplicationDomain = loader.contentLoaderInfo.applicationDomain;
            if (dom.hasDefinition("item")) {
               var cls:Class = dom.getDefinition("item") as Class;
               body = new cls() as MovieClip;
               body.scaleX = 1.0; body.scaleY = 1.0;
               body.y = -body.height;
               addChild(body);
               if (onDone) onDone();
            }
         });
         loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR, function(e:Event):void {
            trace("[Npc] body load fail id=" + npcId);
         });
         // NPC 形象：role/icon/<iconId>
         loader.load(new URLRequest(GameConfig.SWF_ROOT + "/res/role/icon/" + iconId + ".swf"), ctx);
      }
   }
}
