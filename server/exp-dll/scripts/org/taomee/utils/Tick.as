package org.taomee.utils
{
   import flash.utils.Dictionary;
   import flash.utils.clearInterval;
   import flash.utils.getTimer;
   import flash.utils.setInterval;
   
   public class Tick
   {
      
      private static var _instance:Tick;
      
      private static var _timeScaleAll:Number = 1;
      
      public static var timeRate:int = 33;
      
      private var _running:Boolean;
      
      private var _nextTime:Number;
      
      private var _timeScale:Number = 1;
      
      private var _intervalID:uint;
      
      private var _map:Dictionary;
      
      private var _prevTime:Number;
      
      public function Tick()
      {
         super();
         this._map = new Dictionary();
      }
      
      public static function get timeScaleAll() : Number
      {
         if(_timeScaleAll > 1.1)
         {
            return 1;
         }
         return _timeScaleAll;
      }
      
      public static function get instance() : Tick
      {
         if(_instance == null)
         {
            _instance = new Tick();
            _instance.start();
         }
         return _instance;
      }
      
      public static function set timeScaleAll(param1:Number) : void
      {
         _timeScaleAll = param1;
      }
      
      public function set timeScale(param1:Number) : void
      {
         this._timeScale = param1;
      }
      
      public function start() : void
      {
         if(!this._running)
         {
            this._intervalID = setInterval(this.onTick,timeRate);
            this._running = true;
         }
      }
      
      private function onTick() : void
      {
         var _loc1_:* = undefined;
         this._nextTime = getTimer();
         if(this._prevTime > 0)
         {
            for(_loc1_ in this._map)
            {
               _loc1_((this._nextTime - this._prevTime) * this.timeScale * timeScaleAll);
            }
         }
         this._prevTime = this._nextTime;
      }
      
      public function get timeScale() : Number
      {
         if(this._timeScale > 1.1)
         {
            return 1;
         }
         return this._timeScale;
      }
      
      public function destroy() : void
      {
         this.stop();
         this._map = null;
      }
      
      public function hasCallback(param1:Function) : Boolean
      {
         return param1 in this._map;
      }
      
      public function removeCallback(param1:Function) : void
      {
         if(param1 in this._map)
         {
            delete this._map[param1];
         }
      }
      
      public function stop() : void
      {
         if(this._running)
         {
            clearInterval(this._intervalID);
            this._running = false;
         }
      }
      
      public function addCallback(param1:Function) : void
      {
         this._map[param1] = true;
      }
      
      public function get running() : Boolean
      {
         return this._running;
      }
   }
}

