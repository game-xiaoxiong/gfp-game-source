package
{
   import flash.display.Sprite;
   import flash.display.MovieClip;
   import flash.display.Loader;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.IOErrorEvent;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFieldType;

   // 角色创建 / 选择界面（支持多存档位：继续 或 新建）
   public class CharSelect extends Sprite
   {
      public var onContinue:Function;   // (slotIndex) -> void
      public var onCreate:Function;     // (roleId, name) -> void

      private var slots:Array;          // [{name, roleId, state}]
      private var mode:int = 0;         // 0=选择列表 1=创建
      private var container:Sprite;
      private var title:TextField;
      private var selectedRole:int = 1;
      private var nameInput:TextField;
      private var heroCards:Array = []; // 创建视图中的英雄卡片

      private static const W:Number = 960;
      private static const H:Number = 600;

      public function CharSelect(slots:Array)
      {
         super();
         this.slots = slots || [];
         this.selectedRole = 1;
         buildBg();
         container = new Sprite();
         addChild(container);
         if (this.slots.length === 0) showCreate();   // 无角色直接进入创建
         else showSelect();
      }

      private function buildBg():void
      {
         var bg:Sprite = new Sprite();
         bg.graphics.beginFill(0x0a0d16, 0.96);
         bg.graphics.drawRect(0, 0, W, H);
         bg.graphics.endFill();
         // 顶部装饰条
         bg.graphics.beginFill(0x334466, 0.5);
         bg.graphics.drawRect(0, 0, W, 64);
         bg.graphics.endFill();
         addChild(bg);
      }

      private function mkText(x:Number, y:Number, s:String, c:uint, size:Number = 16, bold:Boolean = true):TextField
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

      // ---------- 视图1：选择角色 ----------
      private function showSelect():void
      {
         mode = 0;
         clearContainer();
         container.addChild(mkText(24, 16, "功夫派 · 单机版", 0xffe080, 26));
         container.addChild(mkText(24, 48, "选择你的角色", 0xbbccff, 16));

         var cardW:Number = 200, cardH:Number = 210, gap:Number = 24;
         var x0:Number = 40, y0:Number = 110;
         var n:int = slots.length;
         var maxCols:int = 4;

         for (var i:int = 0; i < n; i++) {
            var col:int = i % maxCols, row:int = Math.floor(i / maxCols);
            var cx:Number = x0 + col * (cardW + gap);
            var cy:Number = y0 + row * (cardH + gap);
            addSlotCard(i, slots[i], cx, cy, cardW, cardH);
         }

         // 新建角色按钮
         if (n < GameConfig.MAX_SLOTS) {
            var col2:int = n % maxCols, row2:int = Math.floor(n / maxCols);
            var nx:Number = x0 + col2 * (cardW + gap);
            var ny:Number = y0 + row2 * (cardH + gap);
            addNewCard(nx, ny, cardW, cardH);
         } else {
            container.addChild(mkText(x0, y0 + (1) * (cardH + gap), "角色位已满（" + GameConfig.MAX_SLOTS + "）", 0xff8888, 14, false));
         }

         if (n === 0) {
            container.addChild(mkText(x0, y0, "还没有角色，点击下方“新建角色”开始。", 0x99aabb, 15, false));
         }
      }

      private function addSlotCard(idx:int, slot:Object, x:Number, y:Number, w:Number, h:Number):void
      {
         var card:Sprite = cardBox(x, y, w, h);
         // 立绘
         var holder:Sprite = new Sprite();
         holder.y = 8;
         card.addChild(holder);
         loadHeroImage(slot.roleId, 90, 120, function(img:DisplayObject):void {
            if (img) {
               var sc:Number = Math.min(90 / img.width, 120 / img.height);
               img.scaleX = sc; img.scaleY = sc;
               img.x = (w - img.width * sc) / 2;
               img.y = 0;
               holder.addChild(img);
            }
         });
         card.addChild(mkText(8, h - 52, slot.name, 0xffe080, 15));
         var st:Object = slot.state || {};
         card.addChild(mkText(8, h - 30, "Lv " + (st.level || 1) + "  功夫豆 " + (st.money || 0), 0xaaccee, 12, false));
         card.addChild(mkText(8, h - 12, "点击继续", 0x88cc88, 11, false));
         card.addEventListener(MouseEvent.CLICK, function(e:MouseEvent):void {
            if (onContinue != null) onContinue(idx);
         });
         container.addChild(card);
      }

      private function addNewCard(x:Number, y:Number, w:Number, h:Number):void
      {
         var card:Sprite = cardBox(x, y, w, h);
         var plus:TextField = mkText(0, h / 2 - 40, "＋", 0x88aadd, 44, false);
         plus.x = w / 2 - plus.width / 2;
         card.addChild(plus);
         card.addChild(mkText(0, h / 2 + 12, "新建角色", 0xbbddff, 16));
         card.addEventListener(MouseEvent.CLICK, function(e:MouseEvent):void { showCreate(); });
         container.addChild(card);
      }

      private function cardBox(x:Number, y:Number, w:Number, h:Number):Sprite
      {
         var c:Sprite = new Sprite();
         c.x = x; c.y = y;
         c.graphics.beginFill(0x1a2233, 0.95);
         c.graphics.lineStyle(2, 0x4466aa, 0.9);
         c.graphics.drawRect(0, 0, w, h);
         c.graphics.endFill();
         c.buttonMode = true;
         c.useHandCursor = true;
         return c;
      }

      // ---------- 视图2：创建角色 ----------
      private function showCreate():void
      {
         mode = 1;
         heroCards = [];
         clearContainer();
         container.addChild(mkText(24, 16, "创建角色", 0xffe080, 26));
         container.addChild(mkText(24, 48, "选择一名英雄，输入名字后开始冒险", 0xbbccff, 15));

         var heroes:Array = GameConfig.HEROES;
         var cardW:Number = 130, cardH:Number = 220, gap:Number = 18;
         var x0:Number = 60, y0:Number = 100;

         for (var i:int = 0; i < heroes.length; i++) {
            var hd:Object = heroes[i];
            var cx:Number = x0 + i * (cardW + gap);
            var card:Sprite = heroCard(hd, cx, y0, cardW, cardH);
            container.addChild(card);
            heroCards.push(card);
         }
         // 默认选中第一个
         highlight(heroCards[0] as Sprite);

         // 名字输入
         container.addChild(mkText(60, y0 + cardH + 30, "角色名字：", 0xbbccff, 16));
         nameInput = new TextField();
         nameInput.type = TextFieldType.INPUT;
         nameInput.text = GameConfig.heroName(selectedRole);
         nameInput.restrict = "a-zA-Z0-9\u4e00-\u9fa5 ";
         nameInput.maxChars = 8;
         nameInput.border = true;
         nameInput.borderColor = 0x4466aa;
         nameInput.background = true;
         nameInput.backgroundColor = 0x111827;
         nameInput.textColor = 0xffffff;
         nameInput.x = 160; nameInput.y = y0 + cardH + 26;
         nameInput.width = 200; nameInput.height = 26;
         nameInput.defaultTextFormat = (function():TextFormat { var f:TextFormat = new TextFormat(); f.size = 15; return f; })();
         container.addChild(nameInput);

         // 描述
         var desc:TextField = mkText(380, y0 + cardH + 26, heroDesc(), 0xaaccee, 14, false);
         desc.width = 300;
         desc.name = "desc";
         container.addChild(desc);

         // 按钮
         addBtn("开 始 游 戏", 300, y0 + cardH + 70, function():void {
            var nm:String = nameInput.text;
            if (nm == "") nm = GameConfig.heroName(selectedRole);
            if (onCreate != null) onCreate(selectedRole, nm);
         });
         addBtn("返 回", 480, y0 + cardH + 70, function():void { showSelect(); });
      }

      private function heroCard(hd:Object, x:Number, y:Number, w:Number, h:Number):Sprite
      {
         var c:Sprite = new Sprite();
         c.x = x; c.y = y;
         c.graphics.beginFill(0x1a2233, 0.95);
         c.graphics.lineStyle(2, 0x4466aa, 0.9);
         c.graphics.drawRect(0, 0, w, h);
         c.graphics.endFill();
         c.buttonMode = true;
         c.useHandCursor = true;
         // 立绘
         var holder:Sprite = new Sprite();
         holder.y = 6;
         c.addChild(holder);
         loadHeroImage(hd.roleId, 90, 120, function(img:DisplayObject):void {
            if (img) {
               var sc:Number = Math.min(90 / img.width, 120 / img.height);
               img.scaleX = sc; img.scaleY = sc;
               img.x = (w - img.width * sc) / 2;
               holder.addChild(img);
            }
         });
         c.addChild(mkText(0, h - 56, hd.name, 0xffe080, 14));
         c.addChild(mkText(0, h - 20, "Lv 1", 0xaaccee, 12, false));
         var self:Sprite = c;
         c.addEventListener(MouseEvent.CLICK, function(e:MouseEvent):void {
            selectedRole = hd.roleId;
            highlight(self);
            if (nameInput) nameInput.text = GameConfig.heroName(hd.roleId);
            var d:TextField = container.getChildByName("desc") as TextField;
            if (d) d.text = heroDesc();
         });
         return c;
      }

      private function highlight(c:Sprite):void
      {
         // 重置所有英雄卡片边框
         for (var i:int = 0; i < heroCards.length; i++) {
            var s:Sprite = heroCards[i] as Sprite;
            s.graphics.clear();
            s.graphics.beginFill(0x1a2233, 0.95);
            s.graphics.lineStyle(2, 0x4466aa, 0.9);
            s.graphics.drawRect(0, 0, s.width, s.height);
            s.graphics.endFill();
         }
         // 选中高亮
         c.graphics.clear();
         c.graphics.beginFill(0x25324d, 0.98);
         c.graphics.lineStyle(3, 0xffcc44, 1);
         c.graphics.drawRect(0, 0, c.width, c.height);
         c.graphics.endFill();
      }

      private function heroDesc():String
      {
         var hd:Object = GameConfig.hero(selectedRole);
         return hd ? hd.desc : "";
      }

      private function addBtn(txt:String, x:Number, y:Number, cb:Function):void
      {
         var b:Sprite = new Sprite();
         b.graphics.beginFill(0x4466aa, 0.95);
         b.graphics.drawRect(x, y, 160, 36);
         b.graphics.endFill();
         b.buttonMode = true;
         b.useHandCursor = true;
         var t:TextField = mkText(x + 80, y + 8, txt, 0xffffff, 15);
         t.x = x + 80 - t.width / 2;
         container.addChild(b);
         container.addChild(t);
         b.addEventListener(MouseEvent.CLICK, function(e:MouseEvent):void { cb(); });
      }

      // ---------- 立绘加载 ----------
      private function loadHeroImage(roleId:int, fitW:Number, fitH:Number, onDone:Function):void
      {
         var loader:Loader = new Loader();
         var ctx:LoaderContext = new LoaderContext(false, new ApplicationDomain());
         loader.contentLoaderInfo.addEventListener(Event.COMPLETE, function(e:Event):void {
            var dom:ApplicationDomain = loader.contentLoaderInfo.applicationDomain;
            if (dom.hasDefinition("item")) {
               var cls:Class = dom.getDefinition("item") as Class;
               var mc:MovieClip = new cls() as MovieClip;
               onDone(mc);
            } else onDone(null);
         });
         loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR, function(e:Event):void { onDone(null); });
         loader.load(new URLRequest(GameConfig.heroPrev(roleId)), ctx);
      }

      private function clearContainer():void
      {
         while (container.numChildren > 0) container.removeChildAt(0);
      }
   }
}
