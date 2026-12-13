package
{
   import flash.display.Sprite;
   import flash.display.Graphics;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.text.TextFieldAutoSize;
   import flash.events.MouseEvent;

   // NPC 对话/任务面板（正式任务链）
   public class DialogPanel extends Sprite
   {
      public var onAccept:Function;  // (taskId)
      public var onComplete:Function;// (taskId)
      public var onOpenShop:Function;// (npc)
      public var onEnterDungeon:Function;
      public var onClose:Function;

      private var state:GameState;
      private var body:Sprite;
      private var title:TextField;
      private var bodyTxt:TextField;

      public function DialogPanel(st:GameState)
      {
         super();
         this.state = st;
         this.visible = false;
         build();
      }

      private function build():void
      {
         body = new Sprite();
         body.graphics.beginFill(0x222233, 0.96);
         body.graphics.drawRect(0, 0, 660, 360);
         body.graphics.endFill();
         body.graphics.lineStyle(2, 0x8888aa);
         body.graphics.drawRect(0, 0, 660, 360);
         addChild(body);
         this.x = (960 - 660) / 2;
         this.y = (600 - 360) / 2 + 30;
         this.mouseChildren = true;
      }

      // 显示对话。npc: Npc
      public function show(npc:Npc, dialog:Object):void
      {
         clearChildren();
         title = mk(20, 14, npc.npcName, 0xffffcc, 18, true);
         addChild(title);

         var txt:String = "";
         if (dialog && dialog.first) txt = dialog.first;
         else if (npc.kind == "shop") txt = "想要点什么吗？";
         else if (npc.kind == "dungeon") txt = "准备好了吗？进入副本挑战吧！";
         else txt = "你好，勇士！";
         bodyTxt = mk(24, 50, txt, 0xdddddd, 14);
         bodyTxt.width = 612;
         bodyTxt.height = 100;
         bodyTxt.wordWrap = true;
         addChild(bodyTxt);

         var y:Number = 168;
         if (npc.kind == "task") {
            y = showTaskOptions(npc, y);
         } else if (npc.kind == "shop") {
            addBtn("打开商店", y, function():void {
               hide();
               if (onOpenShop) onOpenShop(npc);
            });
            y += 36;
         } else if (npc.kind == "dungeon") {
            addBtn("进入副本", y, function():void {
               hide();
               if (onEnterDungeon) onEnterDungeon();
            });
            y += 36;
         }
         addBtn("关闭", 300, function():void { hide(); });
         this.visible = true;
      }

      // 遍历任务链，显示当前 NPC 相关的任务操作
      private function showTaskOptions(npc:Npc, y:Number):Number
      {
         var chain:Array = GameConfig.TASK_CHAIN;
         var any:Boolean = false;
         for (var i:int = 0; i < chain.length; i++) {
            var t:Object = chain[i];
            var tid:int = t.id;
            if (state.tasksDone[tid]) continue;
            if (!state.tasksAccepted[tid]) {
               // 未接：检查是否是接取 NPC 且前置完成
               if (t.acceptNpc === npc.npcId && prevDone(tid)) {
                  addBtn("接取任务：" + t.name + "（" + t.desc + "）", y, function():void {
                     if (onAccept) onAccept(tid);
                     hide();
                  });
                  y += 36; any = true;
               }
            } else {
               // 已接：检查是否是交付 NPC
               if (t.overNpc === npc.npcId) {
                  if (taskComplete(t)) {
                     addBtn("完成任务：" + t.name + "（领取奖励）", y, function():void {
                        if (onComplete) onComplete(tid);
                        hide();
                     });
                     y += 36; any = true;
                  } else {
                     addBtn("任务进行中：" + t.name + "（" + t.desc + "）", y, function():void { hide(); });
                     y += 36; any = true;
                  }
               }
            }
         }
         if (!any) {
            addBtn("（暂时没有可做的任务）", y, function():void { hide(); });
            y += 36;
         }
         return y;
      }

      // 前置任务是否完成（任务链线性）
      public function prevDone(tid:int):Boolean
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

      // 任务是否满足完成条件
      public function taskComplete(t:Object):Boolean
      {
         if (t.type == "dialog") return true; // 对话任务：到达即完成
         if (t.type == "collect") {
            return state.itemCount(t.itemId) >= t.count;
         }
         return false;
      }

      private function addBtn(txt:String, y:Number, cb:Function):void
      {
         var b:Sprite = new Sprite();
         b.graphics.beginFill(0x3355aa, 0.9);
         b.graphics.drawRect(24, y, 590, 28);
         b.graphics.endFill();
         b.buttonMode = true;
         var t:TextField = mk(32, y + 5, txt, 0xffffff, 13);
         addChild(b);
         addChild(t);
         b.addEventListener(MouseEvent.CLICK, function(e:MouseEvent):void { cb(); });
      }

      private function mk(x:Number, y:Number, s:String, c:uint, size:int = 14, bold:Boolean = false):TextField
      {
         var t:TextField = new TextField();
         t.text = s;
         t.textColor = c;
         t.x = x; t.y = y;
         t.selectable = false;
         var tf:TextFormat = new TextFormat();
         tf.size = size; tf.bold = bold;
         t.defaultTextFormat = tf;
         return t;
      }

      private function clearChildren():void
      {
         while (numChildren > 0) removeChildAt(0);
      }

      public function hide():void { this.visible = false; }
   }
}
