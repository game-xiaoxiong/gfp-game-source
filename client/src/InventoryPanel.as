package
{
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;

   // 背包 + 装备面板：物品列表（使用/穿戴）+ 装备槽 + 属性
   public class InventoryPanel extends Sprite
   {
      public var state:GameState;
      public var onClose:Function;
      public var onRefresh:Function; // 刷新 HUD 等
      // M3 服务端权威模式
      public var serverMode:Boolean = false;
      public var onServerRefresh:Function;
      private var content:Sprite;
      private var infoText:TextField;

      private static const PART_NAMES:Array = ["帽子", "衣服", "手", "武器", "戒指", "下装", "鞋", "面具", "靴", "饰品"];

      public function InventoryPanel(st:GameState)
      {
         super();
         this.state = st;
         this.visible = false;
         build();
      }

      private function build():void
      {
         var bg:Sprite = new Sprite();
         bg.graphics.beginFill(0x141428, 0.97);
         bg.graphics.drawRect(0, 0, 720, 500);
         bg.graphics.endFill();
         bg.graphics.lineStyle(2, 0x7788bb);
         bg.graphics.drawRect(0, 0, 720, 500);
         addChild(bg);
         this.x = (960 - 720) / 2;
         this.y = (600 - 500) / 2 + 20;

         var title:TextField = mk(20, 12, "背包 / 装备", 0xffffcc, 18, true);
         addChild(title);
         infoText = mk(200, 16, "", 0xaaddaa, 13);
         addChild(infoText);
         addBtn("关闭", 620, 12, function():void { hide(); });

         content = new Sprite();
         content.x = 20; content.y = 50;
         addChild(content);
      }

      public function show():void
      {
         clearContent();
         var y:Number = 0;
         // ---- 装备槽 ----
         var eqTitle:TextField = mk(0, y, "已穿戴", 0xffdd88, 14, true);
         content.addChild(eqTitle);
         y += 24;
         for (var part:int = 1; part <= 10; part++) {
            var it:Object = Models.attires[state.equips[part]];
            var nm:String = it ? it.name : "(空)";
            var row:Sprite = mkRow(0, y, 460, 24, 0x222238);
            content.addChild(row);
            var lt:TextField = mk(8, y + 4, "[" + PART_NAMES[part - 1] + "] " + nm, it ? 0xffffff : 0x666688, 13);
            content.addChild(lt);
            if (it) {
               // 卸下按钮
               var ub:Sprite = mkBtn(400, y + 1, 52, "卸下", 0x884422, function():void {
                  state.unequip(part);
                  state.persist(); show(); if (onRefresh) onRefresh();
               });
               content.addChild(ub);
            }
            y += 26;
         }
         // ---- 物品列表 ----
         y += 12;
         var itTitle:TextField = mk(0, y, "背包物品", 0xffdd88, 14, true);
         content.addChild(itTitle);
         y += 24;
         var any:Boolean = false;
         for (var id:String in state.inventory) {
            var cnt:int = state.inventory[id];
            if (cnt <= 0) continue;
            var item:Object = Models.item(parseInt(id));
            var nm2:String = item ? item.name : ("物品" + id);
            var row2:Sprite = mkRow(0, y, 460, 28, 0x2a2a44);
            content.addChild(row2);
            // 图标
            var iconHolder:Sprite = new Sprite();
            iconHolder.x = 4; iconHolder.y = y + 1;
            content.addChild(iconHolder);
            ItemIcon.load(GameConfig.itemIcon(parseInt(id)), iconHolder, 24);
            var t2:TextField = mk(36, y + 5, nm2 + " ×" + cnt, 0xeeeeee, 13);
            content.addChild(t2);
            // 操作按钮
            var isEquip:Boolean = Models.attires[parseInt(id)] !== undefined;
            var btnLabel:String = isEquip ? "穿戴" : (parseInt(id) >= 1300000 ? "使用" : "—");
            if (btnLabel !== "—") {
               var ab:Sprite = mkBtn(400, y + 1, 52, btnLabel, isEquip ? 0x3355aa : 0x228833, function():void {
                  var iid:int = parseInt(id);
                  if (serverMode) {
                     var cb:Function = function(o:Object):void {
                        if (o != null && o.ok == true) { if (onServerRefresh != null) onServerRefresh(); }
                        else infoText.text = (isEquip ? "穿戴失败" : "无法使用");
                     };
                     if (isEquip) NetApi.equip(iid, cb); else NetApi.potion(iid, cb);
                     return;
                  }
                  if (isEquip) { if (!state.equip(iid)) infoText.text = "穿戴失败"; }
                  else { if (!state.usePotion(iid)) infoText.text = "无法使用"; }
                  state.persist(); show(); if (onRefresh) onRefresh();
               });
               content.addChild(ab);
            }
            any = true;
            y += 30;
         }
         if (!any) {
            var t3:TextField = mk(0, y, "背包空空如也，去商店买点东西或下副本打怪吧。", 0x8888aa, 13);
            content.addChild(t3);
         }
         // ---- 属性 ----
         var stat:TextField = mk(500, 50,
            "HP " + Math.round(state.hp) + "/" + Math.round(state.maxHp) +
            "\n攻击 " + state.atk + "\n防御 " + state.def +
            "\n等级 " + state.level + "\n经验 " + Math.round(state.exp) + "/" + GameConfig.expToNext(state.level) +
            "\n功夫豆 " + state.money, 0x99ddff, 14, true);
         stat.x = 500; stat.y = 50;
         addChild(stat);
         this.visible = true;
      }

      private function mkRow(x:Number, y:Number, w:Number, h:Number, c:uint):Sprite
      {
         var s:Sprite = new Sprite();
         s.graphics.beginFill(c, 0.85);
         s.graphics.drawRect(x, y, w, h);
         s.graphics.endFill();
         s.graphics.lineStyle(1, 0x556688);
         s.graphics.drawRect(x, y, w, h);
         return s;
      }

      private function mkBtn(x:Number, y:Number, w:Number, txt:String, c:uint, cb:Function):Sprite
      {
         var b:Sprite = new Sprite();
         b.graphics.beginFill(c, 0.95);
         b.graphics.drawRect(x, y, w, 22);
         b.graphics.endFill();
         b.buttonMode = true;
         var t:TextField = mk(x + 6, y + 3, txt, 0xffffff, 12);
         addChild(t);
         b.addEventListener(MouseEvent.CLICK, function(e:MouseEvent):void { cb(); });
         return b;
      }

      private function clearContent():void
      {
         while (content.numChildren > 0) content.removeChildAt(0);
         while (numChildren > 3) removeChildAt(numChildren - 1);
      }

      private function addBtn(txt:String, x:Number, y:Number, cb:Function):void
      {
         var b:Sprite = new Sprite();
         b.graphics.beginFill(0x4466aa, 0.9);
         b.graphics.drawRect(x, y, 70, 26);
         b.graphics.endFill();
         b.buttonMode = true;
         var t:TextField = mk(x + 8, y + 4, txt, 0xffffff, 13);
         addChild(b); addChild(t);
         b.addEventListener(MouseEvent.CLICK, function(e:MouseEvent):void { cb(); });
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
