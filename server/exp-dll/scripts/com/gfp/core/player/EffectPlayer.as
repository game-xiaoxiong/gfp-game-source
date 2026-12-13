package com.gfp.core.player
{
   import com.gfp.core.action.data.EffectInfo;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.utils.Direction;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import org.taomee.motion.ActionTween;
   import org.taomee.motion.Tweenables;
   
   public class EffectPlayer extends BaseMoviePlayer
   {
      
      private var _tweens:Array = [];
      
      private var _info:EffectInfo;
      
      private var _target:IActionSprite;
      
      public function EffectPlayer()
      {
         super();
      }
      
      public static function play(param1:IActionSprite, param2:EffectInfo) : void
      {
         param2.offY += param1.y;
         var _loc3_:EffectPlayer = new EffectPlayer();
         if(param1.direction == Direction.LEFT)
         {
            param2.offX *= -1;
            param2.offX += param1.x;
            _loc3_.show(param2,param1,-1);
         }
         else
         {
            param2.offX += param1.x;
            _loc3_.show(param2,param1);
         }
      }
      
      override public function destroy() : void
      {
         this.clearTween();
         super.destroy();
         this._tweens = null;
         this._info = null;
      }
      
      override protected function getNeedScaleX() : Number
      {
         if(this._info)
         {
            return super.getNeedScaleX() / this._info.scaleX;
         }
         return super.getNeedScaleX();
      }
      
      override protected function getNeedScaleY() : Number
      {
         if(this._info)
         {
            return super.getNeedScaleY() / this._info.scaleY;
         }
         return super.getNeedScaleY();
      }
      
      public function show(param1:EffectInfo, param2:IActionSprite, param3:int = 1, param4:int = 0) : void
      {
         var _loc5_:ActionTween = null;
         this._info = param1;
         this._target = param2;
         _duration = this._info.duration;
         _repeatCount = this._info.repeat;
         _offsetY = param4;
         scaleX = param3 / this.getNeedScaleX();
         scaleY = 1 / this.getNeedScaleY();
         y = this._info.offY;
         x = this._info.offX;
         if(scaleX < 0)
         {
            param1.fx = x - param1.fx;
            param1.fy = y - param1.fy;
         }
         else
         {
            param1.fx = x + param1.fx;
            param1.fy = y - param1.fy;
         }
         loadData(ClientConfig.getEffectBmp(this._info.id));
         if(param1.fx != 0)
         {
            _loc5_ = new ActionTween(this);
            _loc5_.init(Tweenables.X,param1.fx,param1.funcX,this._info.duration);
            _loc5_.start();
            this._tweens.push(_loc5_);
         }
         if(param1.fy != 0)
         {
            _loc5_ = new ActionTween(this);
            _loc5_.init(Tweenables.Y,param1.fy,param1.funcY,this._info.duration);
            _loc5_.start();
            this._tweens.push(_loc5_);
         }
         if(param2.parent)
         {
            param2.parent.addChild(this);
         }
         _isPlaying = true;
      }
      
      override protected function onAdded(param1:Event) : void
      {
         var _loc2_:uint = 0;
         var _loc3_:int = 0;
         super.onAdded(param1);
         if(this._info.layer != 0)
         {
            _loc2_ = uint(this._target.parent.getChildIndex(DisplayObject(this._target)));
            _loc3_ = Math.min(_loc2_ + this._info.layer,this._target.parent.numChildren - 1);
            _loc3_ = _loc3_ > 0 ? _loc3_ : 0;
            this._target.parent.setChildIndex(this,_loc3_);
         }
      }
      
      override protected function execTickFront(param1:int) : void
      {
         var interval:int = param1;
         super.execTickFront(interval);
         this._tweens.forEach(function(param1:ActionTween, param2:int, param3:Array):void
         {
            param1.time = interval;
         });
      }
      
      private function clearTween() : void
      {
         this._tweens.forEach(function(param1:ActionTween, param2:int, param3:Array):void
         {
            param1.destroy();
         });
         this._tweens = [];
      }
   }
}

