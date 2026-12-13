package
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.display.Loader;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.IOErrorEvent;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.ui.Keyboard;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.text.TextFieldAutoSize;
   import flash.geom.Rectangle;
   import flash.utils.setTimeout;

   // 玩家：移动 + 攻击 + 属性（立绘形象 + 程序化动作：呼吸/走路摆动/攻击前冲/受击闪白/死亡淡出）
   public class Player extends Sprite
   {
      public var state:GameState;
      private var body:MovieClip;
      private var shadow:Sprite;
      private var hpBar:Sprite;
      private var keys:Object = {};
      private var attackCd:int = 0;
      private var attackAnim:int = 0;
      private var hitFlash:int = 0;
      private var bobT:int = 0;
      private var moving:Boolean = false;
      private var baseBodyY:Number = 0;
      private var baseScale:Number = 1;
      private var idleT:int = 0;
      public var onAttack:Function;   // 攻击回调（Main/Battle 处理命中）

      // 攻击特效（多帧 effect 动画）
      private var fxClass:Class;
      private var fxLayer:Sprite;
      private var fxUrl:String = "/swf/res/effect/1003.swf";

      private var WALK_SPEED:Number = 3.4;

      public function Player(st:GameState)
      {
         super();
         this.state = st;
         this.mouseChildren = false;
         buildShadow();
         buildHpBar();
         fxLayer = new Sprite();
         addChild(fxLayer);
         loadAttackFx();
      }

      // 地面阴影（增加立体感）
      private function buildShadow():void
      {
         shadow = new Sprite();
         shadow.graphics.beginFill(0x000000, 0.3);
         shadow.graphics.drawEllipse(-26, -6, 52, 14);
         shadow.graphics.endFill();
         addChildAt(shadow, 0);
      }

      private function buildHpBar():void
      {
         hpBar = new Sprite();
         hpBar.y = -58;
         addChild(hpBar);
         redrawHp();
      }

      public function redrawHp():void
      {
         hpBar.graphics.clear();
         hpBar.graphics.beginFill(0x000000, 0.6);
         hpBar.graphics.drawRect(-25, 0, 50, 5);
         hpBar.graphics.endFill();
         var ratio:Number = state.maxHp > 0 ? state.hp / state.maxHp : 1;
         hpBar.graphics.beginFill(ratio > 0.4 ? 0x33cc33 : 0xcc3333);
         hpBar.graphics.drawRect(-24, 1, 48 * ratio, 3);
         hpBar.graphics.endFill();
      }

      // 加载立绘形象（role/prev/<roleId>，回退 role/icon）
      public function loadBody(onDone:Function):void
      {
         var loader:Loader = new Loader();
         var ctx:LoaderContext = new LoaderContext(false, new ApplicationDomain());
         loader.contentLoaderInfo.addEventListener(Event.COMPLETE, function(e:Event):void {
            var dom:ApplicationDomain = loader.contentLoaderInfo.applicationDomain;
            if (dom.hasDefinition("item")) {
               var cls:Class = dom.getDefinition("item") as Class;
               body = new cls() as MovieClip;
               body.scaleX = 0.62; body.scaleY = 0.62;
               baseScale = 0.62;
               // 让角色脚底对齐原点
               body.y = -body.height * 0.62;
               baseBodyY = body.y;
               addChild(body);
               if (onDone) onDone();
            }
         });
         loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR, function(e:Event):void {
            trace("[Player] body load fail");
         });
         loader.load(new URLRequest(GameConfig.heroPrev(state.roleId)), ctx);
      }

      // 加载攻击特效（多帧 effect）
      private function loadAttackFx():void
      {
         var loader:Loader = new Loader();
         var ctx:LoaderContext = new LoaderContext(false, new ApplicationDomain());
         loader.contentLoaderInfo.addEventListener(Event.COMPLETE, function(e:Event):void {
            var dom:ApplicationDomain = loader.contentLoaderInfo.applicationDomain;
            if (dom.hasDefinition("item")) {
               fxClass = dom.getDefinition("item") as Class;
            }
         });
         loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR, function(e:Event):void {
            trace("[Player] attack fx load fail " + fxUrl);
         });
         loader.load(new URLRequest(fxUrl), ctx);
      }

      public function setKeys(k:Object):void { keys = k; }

      public function update():void
      {
         var dx:Number = 0, dy:Number = 0;
         if (keys[Keyboard.LEFT] || keys[65]) dx -= 1;
         if (keys[Keyboard.RIGHT] || keys[68]) dx += 1;
         if (keys[Keyboard.UP] || keys[87]) dy -= 1;
         if (keys[Keyboard.DOWN] || keys[83]) dy += 1;
         moving = (dx !== 0 || dy !== 0);
         idleT++;

         // 攻击前冲（优先覆盖走路摆动）
         if (attackAnim > 0) {
            attackAnim--;
            if (body) {
               var dir:Number = body.scaleX < 0 ? -1 : 1;
               var f:Number = attackAnim / 10;
               // 前冲 + 压扁回弹 + 倾斜
               body.scaleX = dir * baseScale * (1 + (1 - f) * 0.22);
               body.scaleY = baseScale * (1 - (1 - f) * 0.18);
               body.rotation = dir * (1 - f) * 16;
               body.y = baseBodyY + (1 - f) * 4;
               if (attackAnim === 0) { body.scaleX = dir * baseScale; body.scaleY = baseScale; body.rotation = 0; body.y = baseBodyY; }
            }
         } else if (moving) {
            var len:Number = Math.sqrt(dx * dx + dy * dy);
            this.x += dx / len * WALK_SPEED;
            this.y += dy / len * WALK_SPEED;
            bobT++;
            // 朝向 + 走路摆动（程序化：上下颠簸 + 左右倾斜 + 前后挤压）
            if (body) {
               var facing:Number = dx < 0 ? -1 : 1;
               body.scaleX = facing * baseScale * (1 + Math.sin(bobT * 0.5) * 0.04);
               body.scaleY = baseScale * (1 - Math.sin(bobT * 0.5) * 0.05);
               body.y = baseBodyY + Math.abs(Math.sin(bobT * 0.5)) * -5 + Math.sin(bobT * 0.35) * 2;
               body.rotation = Math.sin(bobT * 0.5) * 6 * facing;
            }
         } else if (body) {
            // 待机：轻微呼吸 + 回正
            body.scaleX = (body.scaleX < 0 ? -1 : 1) * baseScale * (1 + Math.sin(idleT * 0.08) * 0.012);
            body.scaleY = baseScale * (1 + Math.sin(idleT * 0.08) * 0.02);
            body.y += (baseBodyY - body.y) * 0.25;
            body.rotation += (0 - body.rotation) * 0.25;
         }

         // 受击闪白 + 抖动
         if (hitFlash > 0) {
            hitFlash--;
            if (body) {
               body.alpha = 0.5 + 0.5 * Math.sin(hitFlash * 2.5);
               body.x = (Math.random() < 0.5 ? -1 : 1) * 2;
               if (hitFlash === 0) { body.alpha = 1; body.x = 0; }
            }
         }
         // 缓慢回血（每秒约 9 HP）
         if (state.hp < state.maxHp) {
            state.hp = Math.min(state.maxHp, state.hp + 0.15);
            redrawHp();
         }
         if (attackCd > 0) attackCd--;
      }

      // 尝试攻击
      public function tryAttack():Boolean
      {
         if (attackCd > 0) return false;
         attackCd = 22;
         attackAnim = 10;
         playAttackFx();
         if (onAttack != null) onAttack(this);
         return true;
      }

      // 播放攻击特效
      private function playAttackFx():void
      {
         if (!fxClass) return;
         var mc:MovieClip = new fxClass() as MovieClip;
         // 放在角色前方
         mc.x = (body && body.scaleX < 0 ? -1 : 1) * 45;
         mc.y = -30;
         mc.scaleX = (body && body.scaleX < 0 ? -1 : 1) * 0.9;
         mc.scaleY = 0.9;
         fxLayer.addChild(mc);
         mc.gotoAndPlay(1);
         var frames:int = mc.totalFrames > 0 ? mc.totalFrames : 20;
         setTimeout(function():void {
            if (mc.parent) mc.parent.removeChild(mc);
         }, frames * 30);
      }

      public function get isAttacking():Boolean { return attackAnim > 0; }

      public function takeDamage(dmg:Number):void
      {
         state.hp -= dmg;
         if (state.hp < 0) state.hp = 0;
         hitFlash = 8;
         redrawHp();
      }

      public function heal(amount:Number):void
      {
         state.hp += amount;
         if (state.hp > state.maxHp) state.hp = state.maxHp;
         redrawHp();
      }
   }
}
