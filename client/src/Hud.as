package
{
   import flash.display.Sprite;
   import flash.display.Graphics;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.text.TextFieldAutoSize;
   import flash.events.MouseEvent;

   // 顶部 HUD：HP 条 + 功夫豆 + 等级 + 按钮
   public class Hud extends Sprite
   {
      public var state:GameState;
      public var onOpenInventory:Function; // 打开背包/装备
      public var onOpenTask:Function;   // 打开任务日志
      public var onBackTown:Function;   // 返回主城
      public var onOpenChars:Function;  // 打开角色选择（切换/创建）

      private var hpText:TextField;
      private var moneyText:TextField;
      private var lvText:TextField;
      private var hpFill:Sprite;
      private var hpBarBg:Sprite;

      public function Hud(st:GameState)
      {
         super();
         this.state = st;
         build();
      }

      private function build():void
      {
         var bg:Sprite = new Sprite();
         bg.graphics.beginFill(0x000000, 0.55);
         bg.graphics.drawRect(0, 0, 960, 42);
         bg.graphics.endFill();
         addChild(bg);

         // HP 条
         hpBarBg = new Sprite();
         hpBarBg.graphics.beginFill(0x333333);
         hpBarBg.graphics.drawRect(14, 12, 180, 16);
         hpBarBg.graphics.endFill();
         addChild(hpBarBg);
         hpFill = new Sprite();
         addChild(hpFill);
         hpText = mkText(18, 12, "", 0xffffff);
         addChild(hpText);

         // 功夫豆 / 等级
         moneyText = mkText(220, 12, "", 0xffdd66);
         addChild(moneyText);
         lvText = mkText(430, 12, "", 0x99ddff);
         addChild(lvText);

         // 按钮
         addBtn("背包", 540, function():void { if (onOpenInventory) onOpenInventory(); });
         addBtn("任务", 610, function():void { if (onOpenTask) onOpenTask(); });
         addBtn("回主城", 680, function():void { if (onBackTown) onBackTown(); });
         addBtn("角色", 750, function():void { if (onOpenChars) onOpenChars(); });

         redraw();
      }

      private function addBtn(txt:String, x:Number, cb:Function):void
      {
         var b:Sprite = new Sprite();
         b.graphics.beginFill(0x4466aa, 0.9);
         b.graphics.drawRect(x, 8, 60, 24);
         b.graphics.endFill();
         b.buttonMode = true;
         var t:TextField = mkText(x + 6, 12, txt, 0xffffff);
         addChild(b);
         addChild(t);
         b.addEventListener(MouseEvent.CLICK, function(e:MouseEvent):void { cb(); });
      }

      private function mkText(x:Number, y:Number, s:String, c:uint):TextField
      {
         var t:TextField = new TextField();
         t.text = s;
         t.textColor = c;
         t.x = x; t.y = y;
         t.selectable = false;
         var tf:TextFormat = new TextFormat();
         tf.size = 13; tf.bold = true;
         t.defaultTextFormat = tf;
         return t;
      }

      public function redraw():void
      {
         var ratio:Number = state.maxHp > 0 ? state.hp / state.maxHp : 0;
         hpFill.graphics.clear();
         hpFill.graphics.beginFill(ratio > 0.4 ? 0x33cc33 : 0xcc3333);
         hpFill.graphics.drawRect(15, 13, 178 * Math.max(0, ratio), 14);
         hpFill.graphics.endFill();
         hpText.text = "HP " + Math.round(state.hp) + "/" + state.maxHp;
         moneyText.text = "功夫豆 " + state.money;
         lvText.text = "Lv " + state.level + "  经验 " + state.exp;
      }
   }
}
