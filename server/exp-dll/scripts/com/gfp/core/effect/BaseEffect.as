package com.gfp.core.effect
{
   import com.gfp.core.model.IActionSprite;
   import flash.events.EventDispatcher;
   import flash.utils.getQualifiedClassName;
   
   public class BaseEffect extends EventDispatcher implements IEffect
   {
      
      protected var _target:IActionSprite;
      
      protected var _delay:int;
      
      protected var _duration:int;
      
      protected var _runnedTime:int;
      
      protected var _isPlaying:Boolean;
      
      protected var _params:Object;
      
      public function BaseEffect(param1:IActionSprite = null, param2:int = 1000, param3:int = 0)
      {
         super();
         this._target = param1;
         this._duration = param2;
         this._delay = param3;
      }
      
      public function set params(param1:Object) : void
      {
         this._params = param1;
      }
      
      public function get name() : String
      {
         var _loc1_:String = getQualifiedClassName(this);
         var _loc2_:int = _loc1_.lastIndexOf("::");
         return _loc1_.substring(_loc2_ != -1 ? _loc2_ + 2 : 0);
      }
      
      final public function start() : void
      {
         this._runnedTime = 0;
         this._isPlaying = false;
         this.startTimer();
         this.onTick(0);
         dispatchEvent(new EffectEvent(EffectEvent.EFFECT_START));
      }
      
      private function startTimer() : void
      {
         this._target.tick.addCallback(this.onTick);
      }
      
      private function stopTimer() : void
      {
         this._target.tick.removeCallback(this.onTick);
      }
      
      private function onTick(param1:int) : void
      {
         this._runnedTime += param1;
         if(this._isPlaying)
         {
            if(this._runnedTime >= this._duration)
            {
               this.end();
            }
            else
            {
               this.onPlaying(param1);
            }
         }
         else if(this._runnedTime >= this._delay)
         {
            this._isPlaying = true;
            this._runnedTime = 0;
            this.doStart();
         }
      }
      
      protected function doStart() : void
      {
      }
      
      protected function end() : void
      {
         this.stopTimer();
         dispatchEvent(new EffectEvent(EffectEvent.EFFECT_END));
         this.doEnd();
      }
      
      protected function doEnd() : void
      {
         this.destroy();
      }
      
      protected function onPlaying(param1:int) : void
      {
      }
      
      final public function stop() : void
      {
         this.doStop();
         this.stopTimer();
         dispatchEvent(new EffectEvent(EffectEvent.EFFECT_STOP));
      }
      
      protected function doStop() : void
      {
         this.destroy();
      }
      
      public function destroy() : void
      {
         this.stopTimer();
         this._target.effectManager.removeEffect(this,false);
      }
      
      public function get target() : IActionSprite
      {
         return this._target;
      }
      
      public function set target(param1:IActionSprite) : void
      {
         this._target = param1 as IActionSprite;
      }
      
      public function set delay(param1:int) : void
      {
         this._delay = param1;
      }
      
      public function get delay() : int
      {
         return this._delay;
      }
      
      public function set duration(param1:int) : void
      {
         this._duration = param1;
      }
      
      public function get duration() : int
      {
         return this._duration;
      }
   }
}

