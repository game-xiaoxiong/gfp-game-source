package com.gfp.core.ui
{
   import com.gfp.core.config.xml.RoleXMLInfo;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.UIManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.model.MapModel;
   import com.gfp.core.model.SpriteModel;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import org.taomee.motion.TTween;
   import org.taomee.motion.TweenEvent;
   import org.taomee.motion.easing.Expo;
   import org.taomee.utils.DisplayUtil;
   
   public class SPCircle
   {
      
      private static const endX:int = 915;
      
      private static const endY:int = 515;
      
      private static var _glowFilter:GlowFilter = new GlowFilter();
      
      public var speed:int = 3;
      
      private var _mainUI:Sprite;
      
      private var vx:Number = 0;
      
      private var vy:Number = 0;
      
      private var friction:Number = 0.6;
      
      private var angle:Number = Math.random() * (2 * Math.PI);
      
      private var dx:int = 2;
      
      private var dy:int = 1;
      
      private var maxX:int;
      
      private var maxY:int;
      
      private var minX:int;
      
      private var minY:int;
      
      private var _tween:TTween;
      
      private var _orderID:int;
      
      private var _target:SpriteModel;
      
      private var _endTimeOut:uint;
      
      public function SPCircle(param1:int, param2:Point)
      {
         super();
         this._mainUI = UIManager.getSprite("Add_SP_animat");
         this._mainUI.cacheAsBitmap = true;
         this._orderID = param1;
         this.maxX = LayerManager.stageWidth;
         this.minX = 0;
         this.maxY = LayerManager.stageHeight;
         this.minY = 0;
         _glowFilter.color = RoleXMLInfo.getColor(MainManager.roleType);
         this._mainUI.filters = [_glowFilter];
         var _loc3_:int = param2.x - 40 + 50 * Math.random();
         var _loc4_:int = param2.y - 100 + 100 * Math.random();
         this._mainUI.x = _loc3_;
         this._mainUI.y = _loc4_;
         LayerManager.topLevel.addChild(this._mainUI);
         this.beginEffect();
      }
      
      public function beginEffect() : void
      {
         this._mainUI.addEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         var _loc1_:uint = 1800 + this._orderID * 300;
         _loc1_ = _loc1_ > 3000 ? 3000 : _loc1_;
         this._endTimeOut = setTimeout(this.effectEnd,_loc1_);
      }
      
      private function effectEnd() : void
      {
         clearTimeout(this._endTimeOut);
         this._mainUI.removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         this._tween = new TTween(this._mainUI);
         this._tween.addEventListener(TweenEvent.MOTION_FINISH,this.onTweenEnd);
         this._tween.init({
            "y":endY,
            "x":endX,
            "scaleX":1.5,
            "scaleY":1.5
         },{
            "y":Expo.easeIn,
            "x":Expo.easeIn,
            "scaleX":Expo.easeIn,
            "scaleY":Expo.easeIn
         },800);
         this._tween.start();
      }
      
      private function onTweenEnd(param1:TweenEvent) : void
      {
         var _loc3_:UINumber = null;
         this._tween.removeEventListener(TweenEvent.MOTION_FINISH,this.onTweenEnd);
         var _loc2_:MapModel = MapManager.currentMap;
         if(_loc2_)
         {
            _loc3_ = new UINumber();
            _loc3_.setSpNum(1);
            LayerManager.topLevel.addChild(_loc3_);
            _loc3_.start(endX + 40,endY - 30);
         }
         this.destroy();
      }
      
      private function brownEffect() : void
      {
         this.vx += Math.random() * 10 - 5;
         this.vy += Math.random() * 10 - 5;
         this._mainUI.x += this.vx;
         this._mainUI.y += this.vy;
         this.vx *= this.friction;
         this.vy *= this.friction;
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         this.randomEffect();
      }
      
      private function randomEffect() : void
      {
         this._mainUI.x += Math.cos(this.angle) * this.dx;
         this._mainUI.y += Math.sin(this.angle) * this.dy;
         if(this._mainUI.x > this.maxX)
         {
            this.dx *= -1;
            this._mainUI.x -= this.speed;
            this.chageAngle();
         }
         if(this._mainUI.x < this.minX)
         {
            this.dx *= -1;
            this._mainUI.x += this.speed;
         }
         if(this._mainUI.y > this.maxY)
         {
            this.dy *= -1;
            this._mainUI.y -= this.speed;
            this.chageAngle();
         }
         if(this._mainUI.y < this.minY)
         {
            this.dy *= -1;
            this._mainUI.y += this.speed;
         }
      }
      
      private function chageAngle() : void
      {
         this.angle = Math.random() * (2 * Math.PI);
         this.angle = this.angle < 1 ? 1 : this.angle;
      }
      
      private function destroy() : void
      {
         DisplayUtil.removeForParent(this._mainUI);
         if(this._tween)
         {
            this._tween.destroy();
            this._tween = null;
         }
         this._mainUI = null;
      }
   }
}

