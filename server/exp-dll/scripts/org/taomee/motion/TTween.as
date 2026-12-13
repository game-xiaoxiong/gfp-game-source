package org.taomee.motion
{
   import flash.display.Shape;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.getTimer;
   
   public class TTween extends EventDispatcher
   {
      
      protected static var _mc:Shape = new Shape();
      
      public var isPlaying:Boolean = false;
      
      public var target:Object = null;
      
      public var looping:Boolean = false;
      
      private var _duration:int;
      
      private var _time:int;
      
      private var _prevTime:int;
      
      private var _position:Number = 0;
      
      private var _startTime:int;
      
      protected var _infoList:Array;
      
      public function TTween(param1:Object)
      {
         super();
         this.target = param1;
      }
      
      public function destroy() : void
      {
         this.stop();
         this.target = null;
         this._infoList = null;
      }
      
      public function init(param1:Object, param2:Object, param3:int) : void
      {
         this.duration = param3;
         this.setValues(param1,param2);
      }
      
      public function get prevTime() : int
      {
         return this._prevTime;
      }
      
      public function get time() : int
      {
         return this._time;
      }
      
      public function set time(param1:int) : void
      {
         this._prevTime = this._time;
         if(param1 > this.duration)
         {
            if(this.looping)
            {
               this.rewind(param1 - this._duration);
               this.update();
               dispatchEvent(new TweenEvent(TweenEvent.MOTION_LOOP,this._time,this._position));
            }
            else
            {
               this._time = this._duration;
               this.update();
               this.stop();
               dispatchEvent(new TweenEvent(TweenEvent.MOTION_FINISH,this._time,this._position));
            }
         }
         else if(param1 < 0)
         {
            this.rewind();
            this.update();
         }
         else
         {
            this._time = param1;
            this.update();
         }
      }
      
      public function get position() : Number
      {
         return this._position;
      }
      
      public function get duration() : int
      {
         return this._duration;
      }
      
      public function set duration(param1:int) : void
      {
         this._duration = param1 <= 0 ? int.MAX_VALUE : param1;
      }
      
      public function start() : void
      {
         if(this.target == null)
         {
            return;
         }
         this.rewind();
         this.isPlaying = true;
         _mc.addEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         dispatchEvent(new TweenEvent(TweenEvent.MOTION_START,this._time,this._position));
      }
      
      public function stop() : void
      {
         this.isPlaying = false;
         _mc.removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         dispatchEvent(new TweenEvent(TweenEvent.MOTION_STOP,this._time,this._position));
      }
      
      public function resume() : void
      {
         if(this.target == null)
         {
            return;
         }
         this.fixTime();
         this.isPlaying = true;
         _mc.addEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         dispatchEvent(new TweenEvent(TweenEvent.MOTION_RESUME,this._time,this._position));
      }
      
      public function rewind(param1:int = 0) : void
      {
         this._time = param1;
         this.fixTime();
         this.update();
      }
      
      public function fforward() : void
      {
         this.time = this._duration;
         this.fixTime();
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         this.nextFrame();
      }
      
      public function nextFrame() : void
      {
         if(!this.isPlaying)
         {
            return;
         }
         this.time = getTimer() - this._startTime;
      }
      
      private function fixTime() : void
      {
         this._startTime = getTimer() - this._time;
      }
      
      private function update() : void
      {
         var _loc1_:TweenInfo = null;
         for each(_loc1_ in this._infoList)
         {
            this.target[_loc1_.prop] = _loc1_.func(this._time,_loc1_.begin,_loc1_.range,this._duration);
         }
         this._position = this._time / this._duration;
         dispatchEvent(new TweenEvent(TweenEvent.MOTION_CHANGE,this._time,this._position));
      }
      
      public function setValues(param1:Object, param2:Object) : void
      {
         var _loc3_:String = null;
         var _loc4_:TweenInfo = null;
         this._infoList = [];
         for(_loc3_ in param1)
         {
            if(_loc3_ in this.target)
            {
               _loc4_ = new TweenInfo();
               _loc4_.prop = _loc3_;
               _loc4_.begin = this.target[_loc3_];
               _loc4_.finish = param1[_loc3_];
               _loc4_.range = _loc4_.finish - _loc4_.begin;
               if(param2)
               {
                  if(_loc3_ in param2)
                  {
                     _loc4_.func = param2[_loc3_];
                  }
               }
               if(_loc4_.func == null)
               {
                  _loc4_.func = None.easeNone;
               }
               this._infoList.push(_loc4_);
            }
         }
      }
      
      public function yoyo() : void
      {
         var values:Object = null;
         var funcs:Object = null;
         values = {};
         funcs = {};
         this._infoList.forEach(function(param1:TweenInfo, param2:int, param3:Array):void
         {
            values[param1.prop] = param1.begin;
            funcs[param1.prop] = param1.func;
         },this);
         this.init(values,funcs,this.time);
         this.start();
      }
   }
}

