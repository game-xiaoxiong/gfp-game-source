package com.gfp.core.utils
{
   import flash.display.Shape;
   import flash.events.Event;
   import flash.events.SampleDataEvent;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   public class TickManager
   {
      
      private static var _instance:TickManager;
      
      public static var timeScaleAll:Number = 1;
      
      private static var _o:Shape = new Shape();
      
      public var timeScale:Number = 1;
      
      private var _running:Boolean;
      
      private var _nextTime:Number;
      
      private var _prevTime:Number;
      
      private var _valueTime:uint;
      
      private var _renderMap:Dictionary = new Dictionary();
      
      private var _timeoutMap:Dictionary = new Dictionary();
      
      private var _renderLength:int;
      
      private var _timeoutLength:int;
      
      private var timer:Number;
      
      private var dt:int;
      
      public function TickManager()
      {
         super();
      }
      
      public static function get instance() : TickManager
      {
         if(_instance == null)
         {
            _instance = new TickManager();
            _instance.start();
         }
         return _instance;
      }
      
      public function dispose() : void
      {
         this.stop();
         this._renderMap = null;
         this._timeoutMap = null;
         _o = null;
      }
      
      public function start() : void
      {
         _o.addEventListener(Event.ENTER_FRAME,this.onEnter);
      }
      
      protected function onSampleDataHandler(param1:SampleDataEvent) : void
      {
         param1.data.position = param1.data.length = 4096 * 4;
      }
      
      public function stop() : void
      {
         _o.removeEventListener(Event.ENTER_FRAME,this.onEnter);
      }
      
      public function addRender(param1:Function, param2:int = 0, param3:* = null) : void
      {
         var _loc4_:TimeoutInfo = this._timeoutMap[param1];
         if(_loc4_ == null)
         {
            _loc4_ = new TimeoutInfo(param2,param3);
            this._renderMap[param1] = _loc4_;
            ++this._renderLength;
         }
         else
         {
            _loc4_.count = 0;
            _loc4_.delay = param2;
            _loc4_.data = param3;
         }
      }
      
      public function removeRender(param1:Function) : void
      {
         if(param1 in this._renderMap)
         {
            delete this._renderMap[param1];
            --this._renderLength;
         }
      }
      
      public function hasRender(param1:Function) : Boolean
      {
         return param1 in this._renderMap;
      }
      
      public function addTimeout(param1:uint, param2:Function, param3:* = null) : void
      {
         var _loc4_:TimeoutInfo = this._timeoutMap[param2];
         if(_loc4_ == null)
         {
            _loc4_ = new TimeoutInfo(param1,param3);
            this._timeoutMap[param2] = _loc4_;
            ++this._timeoutLength;
         }
         else
         {
            _loc4_.count = 0;
            _loc4_.delay = param1;
            _loc4_.data = param3;
         }
      }
      
      public function removeTimeout(param1:Function) : void
      {
         if(param1 in this._timeoutMap)
         {
            delete this._timeoutMap[param1];
            --this._timeoutLength;
         }
      }
      
      public function hasTimeout(param1:Function) : Boolean
      {
         return param1 in this._timeoutMap;
      }
      
      private function onEnter(param1:Event) : void
      {
         this._nextTime = getTimer();
         if(this._prevTime > 0)
         {
            this._valueTime = (this._nextTime - this._prevTime) * this.timeScale * timeScaleAll;
            this.onRender();
            this.onTimeout();
         }
         this._prevTime = this._nextTime;
      }
      
      private function onRender() : void
      {
         var _loc1_:TimeoutInfo = null;
         var _loc2_:* = undefined;
         if(this._renderLength > 0)
         {
            for(_loc2_ in this._renderMap)
            {
               _loc1_ = this._renderMap[_loc2_];
               _loc1_.count += this._valueTime;
               if(_loc1_.delay > 0)
               {
                  if(_loc1_.count >= _loc1_.delay)
                  {
                     if(_loc2_.length == 0)
                     {
                        _loc2_();
                     }
                     else if(_loc2_.length == 1)
                     {
                        _loc2_(_loc1_.count);
                     }
                     else if(_loc2_.length == 2)
                     {
                        _loc2_(_loc1_.count,_loc1_.data);
                     }
                     _loc1_.count = 0;
                  }
               }
               else if(_loc2_.length == 0)
               {
                  _loc2_();
               }
               else if(_loc2_.length == 1)
               {
                  _loc2_(this._valueTime);
               }
               else if(_loc2_.length == 2)
               {
                  _loc2_(this._valueTime,_loc1_.data);
               }
            }
         }
      }
      
      private function onTimeout() : void
      {
         var _loc1_:TimeoutInfo = null;
         var _loc2_:* = undefined;
         if(this._timeoutLength > 0)
         {
            for(_loc2_ in this._timeoutMap)
            {
               _loc1_ = this._timeoutMap[_loc2_];
               if(_loc1_.count >= _loc1_.delay)
               {
                  delete this._timeoutMap[_loc2_];
                  --this._timeoutLength;
                  if(_loc2_.length == 0)
                  {
                     _loc2_();
                  }
                  else
                  {
                     _loc2_(_loc1_.data);
                  }
               }
               else
               {
                  _loc1_.count += this._valueTime;
               }
            }
         }
      }
   }
}

class TimeoutInfo
{
   
   public var count:uint;
   
   public var delay:uint;
   
   public var data:*;
   
   public function TimeoutInfo(param1:uint, param2:*)
   {
      super();
      this.delay = param1;
      this.data = param2;
   }
}
