package com.gfp.core.action
{
   import flash.display.DisplayObject;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class Earthquake
   {
      
      private static const FRAME_RATE:int = 20;
      
      private var _timer:Timer;
      
      private var _displayObject:DisplayObject;
      
      private var _originalX:int;
      
      private var _originalY:int;
      
      private var _intensity:int;
      
      private var _intensityOffset:int;
      
      public function Earthquake()
      {
         super();
      }
      
      public function go(param1:DisplayObject, param2:Number = 10, param3:Number = 1) : void
      {
         if(this._timer)
         {
            this._timer.stop();
         }
         this._displayObject = param1;
         this._originalX = param1.x;
         this._originalY = param1.y;
         this._intensity = param2;
         this._intensityOffset = param2 / 2;
         var _loc4_:int = int(1000 / FRAME_RATE);
         var _loc5_:int = int(param3 * 1000 / _loc4_);
         this._timer = new Timer(_loc4_,_loc5_);
         this._timer.addEventListener(TimerEvent.TIMER,this.quake);
         this._timer.addEventListener(TimerEvent.TIMER_COMPLETE,this.resetImage);
         this._timer.start();
      }
      
      private function quake(param1:TimerEvent) : void
      {
         var _loc2_:int = this._originalX + Math.random() * this._intensity - this._intensityOffset;
         var _loc3_:int = this._originalY + Math.random() * this._intensity - this._intensityOffset;
         this._displayObject.x = _loc2_;
         this._displayObject.y = _loc3_;
      }
      
      private function resetImage(param1:TimerEvent = null) : void
      {
         this._displayObject.x = this._originalX;
         this._displayObject.y = this._originalY;
         this.cleanup();
      }
      
      private function cleanup() : void
      {
         this._timer = null;
         this._displayObject = null;
      }
   }
}

