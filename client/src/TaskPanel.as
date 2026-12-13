package
{
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.events.MouseEvent;

   // 任务日志：任务链 4→6→7 状态 + 进度 + 奖励
   public class TaskPanel extends Sprite
   {
      public var state:GameState;
      public var onClose:Function;

      public function TaskPanel(st:GameState)
      {
         super();
         this.state = st;
         this.visible = false;
         build();
      }

      private function build():void
      {
         var bg:Sprite = new Sprite();
         bg.graphics.beginFill(0x1a1a2e, 0.97);
         bg.graphics.drawRect(0, 0, 640, 440);
         bg.graphics.endFill();
         bg.graphics.lineStyle(2, 0x7788bb);
         bg.graphics.drawRect(0, 0, 640, 440);
         addChild(bg);
         this.x = (960 - 640) / 2;
         this.y = (600 - 440) / 2 + 20;

         var title:TextField = mk(20, 14, "任务日志", 0xffffcc, 18);
         addChild(title);
         var close:Sprite = addBtn("关闭", 540, 18, function():void { hide(); });
      }

      public function show():void
      {
         while (numChildren > 2) removeChildAt(numChildren - 1);
         var y:Number = 58;
         var chain:Array = GameConfig.TASK_CHAIN;
         var any:Boolean = false;
         for (var i:int = 0; i < chain.length; i++) {
            var t:Object = chain[i];
            var tid:int = t.id;
            var st:String, color:uint;
            if (state.tasksDone[tid]) { st = "✔ 已完成"; color = 0x77cc77; }
            else if (state.tasksAccepted[tid]) { st = "● 进行中"; color = 0xeeeeee; }
            else if (prevDone(tid)) { st = "○ 可接取"; color = 0xaaddaa; }
            else { st = "○ 未解锁"; color = 0x777788; }
            var prog:String = "";
            if (state.tasksAccepted[tid] && t.type == "collect") {
               var cur:int = state.itemCount(t.itemId);
               prog = "  (" + Math.min(cur, t.count) + "/" + t.count + ")";
            }
            var line:TextField = mk(20, y, st + "  " + t.name + "：" + t.desc + prog, color, 13);
            line.width = 600; line.wordWrap = true;
            addChild(line);
            y += line.height + 6;
            // 奖励行
            var rw:String = rewardStr(t);
            if (rw != "") {
               var r:TextField = mk(40, y, rw, 0xffcc88, 12);
               addChild(r);
               y += 20;
            }
            y += 10;
            any = true;
         }
         if (!any) {
            addChild(mk(20, y, "暂无任务", 0x999999, 14));
         }
         this.visible = true;
      }

      private function rewardStr(t:Object):String
      {
         var parts:Array = [];
         if (t.money > 0) parts.push("功夫豆×" + t.money);
         if (t.exp > 0) parts.push("经验×" + t.exp);
         if (t.item && t.item.name) parts.push(t.item.name + "×1");
         return parts.length > 0 ? "奖励：" + parts.join("  ") : "";
      }

      private function prevDone(tid:int):Boolean
      {
         var chain:Array = GameConfig.TASK_CHAIN;
         for (var i:int = 0; i < chain.length; i++) {
            if (chain[i].id === tid) {
               if (i === 0) return true;
               return state.tasksDone[chain[i - 1].id] === true;
            }
         }
         return true;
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

      private function mk(x:Number, y:Number, s:String, c:uint, size:int = 14):TextField
      {
         var t:TextField = new TextField();
         t.text = s; t.textColor = c; t.x = x; t.y = y; t.selectable = false;
         var tf:TextFormat = new TextFormat(); tf.size = size;
         t.defaultTextFormat = tf;
         return t;
      }

      public function hide():void { this.visible = false; }
   }
}
