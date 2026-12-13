package
{
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;

   // 商店面板：列出商品（药品 + 装备），点击购买
   public class ShopPanel extends Sprite
   {
      public var state:GameState;
      public var onClose:Function;
      // M3 服务端权威模式
      public var serverMode:Boolean = false;
      public var onServerRefresh:Function;
      private var listSprite:Sprite;
      private var infoText:TextField;

      public function ShopPanel(st:GameState)
      {
         super();
         this.state = st;
         this.visible = false;
         build();
      }

      private function build():void
      {
         var bg:Sprite = new Sprite();
         bg.graphics.beginFill(0x1a1a2e, 0.96);
         bg.graphics.drawRect(0, 0, 700, 460);
         bg.graphics.endFill();
         bg.graphics.lineStyle(2, 0x7788bb);
         bg.graphics.drawRect(0, 0, 700, 460);
         addChild(bg);
         this.x = (960 - 700) / 2;
         this.y = (600 - 460) / 2 + 20;

         var title:TextField = mk(20, 14, "商店", 0xffffcc, 18, true);
         addChild(title);
         infoText = mk(20, 40, "", 0xaaddaa, 14);
         addChild(infoText);
         listSprite = new Sprite();
         listSprite.x = 20; listSprite.y = 70;
         listSprite.mask = null;
         addChild(listSprite);

         var close:Sprite = addBtn("关闭", 600, 18, function():void { hide(); });
      }

      // 显示商品（药品 = shopProducts；装备 = shops.json items 映射）
      public function show():void
      {
         clearList();
         var y:Number = 0;
         // 药品（shopProducts）
         for (var i:int = 0; i < Models.shopProducts.length; i++) {
            var p:Object = Models.shopProducts[i];
            var it:Object = Models.item(p.itemId);
            var nm:String = it ? it.name : p.name;
            var price:Number = p.price || 1;
            var row:Object = addRow(y, nm, price, p.itemId, function(id:int, pr:Number, rn:String):void { buy(id, pr, rn); });
            y += 34;
         }
         // 装备（老狸猫商人 10012 的 items）——用 items_attire 查名称价格
         var shop:Object = Models.shops["10012"];
         if (shop && shop.items) {
            for (var j:int = 0; j < shop.items.length; j++) {
               var eid:int = shop.items[j];
               var eq:Object = Models.item(eid);
               if (!eq) continue;
               var ep:Number = eq.price || 100;
               var row2:Object = addRow(y, eq.name + "（装备）", ep, eid, function(id:int, pr:Number, rn:String):void { buy(id, pr, rn); });
               y += 34;
            }
         }
         this.visible = true;
      }

      private function buy(id:int, price:Number, nm:String):void
      {
         if (serverMode) {
            NetApi.buy(id, 1, function(o:Object):void {
               if (o != null && o.ok == true) {
                  infoText.text = "已购买（服务端）：" + nm;
                  if (onServerRefresh != null) onServerRefresh();
               } else infoText.text = "购买失败（服务端）";
            });
            return;
         }
         if (state.money < price) { infoText.text = "功夫豆不足！需要 " + price; return; }
         state.money -= price;
         state.addItem(id, 1);
         infoText.text = "已购买：" + nm + "（-" + price + " 功夫豆）";
         state.persist();
         if (onRefresh) onRefresh();
      }

      public var onRefresh:Function;

      private function addRow(y:Number, name:String, price:Number, itemId:int, cb:Function):Object
      {
         var row:Sprite = new Sprite();
         row.graphics.beginFill(0x2a2a44, 0.8);
         row.graphics.drawRect(0, y, 660, 30);
         row.graphics.endFill();
         row.graphics.lineStyle(1, 0x556688);
         row.graphics.drawRect(0, y, 660, 30);
         row.buttonMode = true;
         listSprite.addChild(row);
         var t:TextField = mk(10, y + 6, name, 0xeeeeee, 13);
         listSprite.addChild(t);
         var p:TextField = mk(430, y + 6, price + " 豆", 0xffdd66, 13);
         listSprite.addChild(p);
         row.addEventListener(MouseEvent.CLICK, function(e:MouseEvent):void {
            cb(itemId, price, name);
         });
         return {};
      }

      private function clearList():void
      {
         while (listSprite.numChildren > 0) listSprite.removeChildAt(0);
      }

      private function addBtn(txt:String, x:Number, y:Number, cb:Function):Sprite
      {
         var b:Sprite = new Sprite();
         b.graphics.beginFill(0x4466aa, 0.9);
         b.graphics.drawRect(x, y, 70, 26);
         b.graphics.endFill();
         b.buttonMode = true;
         var t:TextField = mk(x + 8, y + 4, txt, 0xffffff, 13);
         addChild(b); addChild(t);
         b.addEventListener(MouseEvent.CLICK, function(e:MouseEvent):void { cb(); });
         return b;
      }

      private function mk(x:Number, y:Number, s:String, c:uint, size:int = 14, bold:Boolean = false):TextField
      {
         var t:TextField = new TextField();
         t.text = s; t.textColor = c; t.x = x; t.y = y; t.selectable = false;
         var tf:TextFormat = new TextFormat(); tf.size = size; tf.bold = bold;
         t.defaultTextFormat = tf;
         return t;
      }

      public function hide():void { this.visible = false; }
   }
}
