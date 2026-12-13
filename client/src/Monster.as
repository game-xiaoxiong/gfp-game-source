package
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.display.Loader;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.text.TextFieldAutoSize;

   // 怪物：HP + 简单 AI（追击 + 近战）
   public class Monster extends Sprite
   {
      public var def:Object;          // monsters.json 条目
      public var hp:Number;
      public var maxHp:Number;
      public var dead:Boolean = false;
      public var isBoss:Boolean = false;

      private var body:MovieClip;
      private var hpBar:Sprite;
      private var shadow:Sprite;
      private var atkCd:int = 0;
      private var hitFlash:int = 0;
      private var idleT:int = 0;
      private var baseBodyY:Number = 0;
      private var baseScale:Number = 1;
      private var attackAnim:int = 0;
      private var dieT:int = -1;

      public function Monster(defObj:Object, boss:Boolean = false)
      {
         super();
         this.def = defObj;
         this.isBoss = boss;
         this.maxHp = defObj.hp > 0 ? defObj.hp : 200;
         this.hp = maxHp;
         this.mouseChildren = false;
         // 地面阴影
         shadow = new Sprite();
         shadow.graphics.beginFill(0x000000, 0.28);
         var sw:Number = (defObj.length || 70) * 0.5;
         shadow.graphics.drawEllipse(-sw, -4, sw * 2, 10);
         shadow.graphics.endFill();
         addChild(shadow);
         buildHpBar();
      }

      private function buildHpBar():void
      {
         hpBar = new Sprite();
         hpBar.y = -(def.height || 120) * (isBoss ? 0.9 : 0.6) - 18;
         addChild(hpBar);
         redrawHp();
      }

      public function redrawHp():void
      {
         hpBar.graphics.clear();
         hpBar.graphics.beginFill(0x000000, 0.6);
         hpBar.graphics.drawRect(-30, 0, 60, 6);
         hpBar.graphics.endFill();
         var ratio:Number = maxHp > 0 ? hp / maxHp : 0;
         hpBar.graphics.beginFill(0xdd2222);
         hpBar.graphics.drawRect(-29, 1, 58 * ratio, 4);
         hpBar.graphics.endFill();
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
               var sc:Number = isBoss ? 1.4 : 1.0;
               body.scaleX = sc; body.scaleY = sc;
               body.y = -body.height * sc;
               baseBodyY = body.y;
               baseScale = sc;
               addChild(body);
               if (onDone) onDone();
            }
         });
         loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR, function(e:Event):void {
            trace("[Monster] body load fail id=" + def.id);
         });
         loader.load(new URLRequest(GameConfig.SWF_ROOT + "/res/judian/monster/" + def.id + ".swf"), ctx);
      }

      // 追击玩家；返回是否造成伤害
      public function update(px:Number, py:Number):Number
      {
         // 死亡淡出动画（优先处理）
         if (dieT >= 0) {
            dieT++;
            if (body) {
               body.alpha = Math.max(0, 1 - dieT * 0.12);
               body.scaleX = baseScale * (1 - dieT * 0.05);
               body.scaleY = baseScale * (1 - dieT * 0.05);
            }
            if (dieT > 12) return 0;
            return 0;
         }
         if (dead) return 0;
         if (atkCd > 0) atkCd--;
         if (hitFlash > 0) {
            hitFlash--;
            if (body) { body.alpha = 0.6 + 0.4 * Math.sin(hitFlash * 2.2); if (hitFlash === 0) body.alpha = 1; }
         }
         idleT++;
         // 攻击前扑动画
         if (attackAnim > 0) {
            attackAnim--;
            if (body) {
               var dir:Number = body.scaleX < 0 ? -1 : 1;
               var af:Number = attackAnim / 8;
               body.scaleX = dir * baseScale * (1 + (1 - af) * 0.18);
               body.rotation = dir * (1 - af) * 14;
               if (attackAnim === 0) { body.scaleX = dir * baseScale; body.rotation = 0; }
            }
         }
         var dist:Number = Math.sqrt((this.x - px) * (this.x - px) + (this.y - py) * (this.y - py));
         var atkRange:Number = 55 + (def.length || 70);
         var speed:Number = (def.speed || 100) * 0.25;
         // 索敌范围（超出则原地待机，避免全部围攻）
         var aggro:Number = (def.visualField || 420);
         // 待机轻微呼吸
         if (body && attackAnim <= 0 && dist > atkRange) {
            body.scaleY = baseScale + Math.sin(idleT * 0.12) * 0.02;
            body.y = baseBodyY + Math.sin(idleT * 0.08) * 2;
         }
         if (dist > aggro) return 0;
         if (dist > atkRange) {
            // 追击
            var nx:Number = (px - this.x) / dist, ny:Number = (py - this.y) / dist;
            this.x += nx * speed;
            this.y += ny * speed;
            if (body) body.scaleX = (nx < 0 ? -1 : 1) * baseScale;
         } else {
            // 近战攻击（伤害下调，保证玩家可通关）
            if (atkCd <= 0) {
               atkCd = Math.max(60, def.atkDuration || 800) * 0.05;
               attackAnim = 8; // 攻击前扑动画
               var dmg:Number = (def.atk || 8) * 0.4 * (isBoss ? 1.2 : 1);
               return dmg > 1 ? dmg : 2;
            }
         }
         return 0;
      }

      public function takeDamage(dmg:Number):Boolean
      {
         if (dead) return false;
         hp -= dmg;
         hitFlash = 6;
         // 受击抖动
         if (body) { body.x = (Math.random() < 0.5 ? -1 : 1) * 4; }
         redrawHp();
         if (hp <= 0) { hp = 0; dead = true; return true; }
         return false;
      }

      // 击杀动画（淡出 + 缩小消失）
      public function die(onDone:Function):void
      {
         dieT = 0;
         if (onDone) onDone();
      }
   }
}
