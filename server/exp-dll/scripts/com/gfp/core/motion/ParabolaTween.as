package com.gfp.core.motion
{
   import com.gfp.core.events.DataEvent;
   import flash.events.IEventDispatcher;
   import org.taomee.motion.ActionTween;
   import org.taomee.motion.TweenEvent;
   
   public class ParabolaTween extends ActionTween
   {
      
      protected var startX:int;
      
      protected var startY:int;
      
      protected var endX:int;
      
      protected var endY:int;
      
      protected var _duration:int;
      
      protected var g:Number = 1;
      
      protected var throwHeight:int;
      
      protected var throwUpTime:int;
      
      protected var _time:int;
      
      protected var _rotate:Boolean;
      
      public function ParabolaTween(param1:Object, param2:int, param3:int, param4:int, param5:int = 150, param6:Boolean = true)
      {
         super(param1);
         this.startY = param1.y;
         this.startX = param1.x;
         this.endX = param2;
         this.endY = param3;
         this._duration = param4;
         this.throwHeight = param5;
         this._rotate = param6;
         this.throwUpTime = param4 / (Math.sqrt((param5 + param3 - this.startY) / param5) + 1);
         if(this.throwUpTime == 0)
         {
            this.g = 2 * Math.abs(param3 - this.startY) / param4 / param4;
         }
         else
         {
            this.g = 2 * param5 / this.throwUpTime / this.throwUpTime;
         }
      }
      
      override public function set time(param1:int) : void
      {
         if(!isPlaying)
         {
            return;
         }
         this._time += param1;
         this.update();
      }
      
      override public function rewind(param1:int = 0) : void
      {
         this._time = param1;
         this.update();
      }
      
      protected function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = this.startX + (this.endX - this.startX) / this._duration * this._time;
         if(this._time < this.throwUpTime)
         {
            _loc2_ = this.startY - this.throwHeight + 0.5 * this.g * (this._time - this.throwUpTime) * (this._time - this.throwUpTime);
         }
         else
         {
            _loc2_ = this.startY + 0.5 * this.g * (this._time - this.throwUpTime) * (this._time - this.throwUpTime) - this.throwHeight;
         }
         var _loc3_:Number = Math.atan2(_loc2_ - target.y,_loc1_ - target.x);
         target.x = _loc1_;
         target.y = _loc2_;
         if(this._rotate)
         {
            target.rotation = _loc3_ / Math.PI * 180;
            target.scaleX = 1;
         }
         if(this._time >= this._duration)
         {
            target.x = this.endX;
            target.y = this.endY;
            stop();
            (target as IEventDispatcher).dispatchEvent(new DataEvent(TweenEvent.MOTION_FINISH,this));
         }
      }
   }
}

