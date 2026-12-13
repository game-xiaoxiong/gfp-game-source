package org.taomee.motion
{
   import flash.display.Shape;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class Tween extends EventDispatcher
   {
      
      protected static var _mc:Shape = new Shape();
      
      public var isPlaying:Boolean = false;
      
      public var obj:Object = null;
      
      public var prop:String = "";
      
      public var func:Function = None.easeNone;
      
      public var begin:Number = NaN;
      
      public var change:Number = NaN;
      
      public var useTimer:Boolean = false;
      
      public var looping:Boolean = false;
      
      private var _duration:Number = NaN;
      
      private var _time:Number = NaN;
      
      private var _prevTime:Number = NaN;
      
      private var _fps:Number = NaN;
      
      private var _position:Number = NaN;
      
      private var _prevPosition:Number = NaN;
      
      private var _startTime:Number = NaN;
      
      private var _finish:Number = NaN;
      
      private var _timer:Timer = null;
      
      public function Tween(param1:Object, param2:String, param3:Function, param4:Number, param5:Number, param6:Number, param7:Boolean = false)
      {
         super();
         if(!arguments.length)
         {
            return;
         }
         this.obj = param1;
         this.prop = param2;
         this.begin = param4;
         this.position = param4;
         this.duration = param6;
         this.useTimer = param7;
         if(param3 is Function)
         {
            this.func = param3;
         }
         this.finish = param5;
         this._timer = new Timer(100);
      }
      
      public function get prevTime() : Number
      {
         return this._prevTime;
      }
      
      public function get time() : Number
      {
         return this._time;
      }
      
      public function set time(param1:Number) : void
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
               if(this.useTimer)
               {
                  this._time = this._duration;
                  this.update();
               }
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
      
      public function get duration() : Number
      {
         return this._duration;
      }
      
      public function set duration(param1:Number) : void
      {
         this._duration = param1 <= 0 ? Infinity : param1;
      }
      
      public function get FPS() : Number
      {
         return this._fps;
      }
      
      public function set FPS(param1:Number) : void
      {
         var _loc2_:Boolean = this.isPlaying;
         this.stopEnterFrame();
         this._fps = param1;
         if(_loc2_)
         {
            this.startEnterFrame();
         }
      }
      
      public function get prevPosition() : Number
      {
         return this._prevPosition;
      }
      
      public function get position() : Number
      {
         return this.getPosition(this._time);
      }
      
      public function set position(param1:Number) : void
      {
         this.setPosition(param1);
      }
      
      public function getPosition(param1:Number = NaN) : Number
      {
         if(isNaN(param1))
         {
            param1 = this._time;
         }
         return this.func(param1,this.begin,this.change,this._duration);
      }
      
      public function setPosition(param1:Number) : void
      {
         this._prevPosition = this._position;
         if(this.prop.length)
         {
            this.obj[this.prop] = this._position = param1;
         }
         dispatchEvent(new TweenEvent(TweenEvent.MOTION_CHANGE,this._time,this._position));
      }
      
      public function get finish() : Number
      {
         return this.begin + this.change;
      }
      
      public function set finish(param1:Number) : void
      {
         this.change = param1 - this.begin;
      }
      
      public function continueTo(param1:Number, param2:Number) : void
      {
         this.begin = this.position;
         this.finish = param1;
         if(!isNaN(param2))
         {
            this.duration = param2;
         }
         this.start();
      }
      
      public function yoyo() : void
      {
         this.continueTo(this.begin,this.time);
      }
      
      protected function startEnterFrame() : void
      {
         var _loc1_:Number = NaN;
         if(isNaN(this._fps))
         {
            _mc.addEventListener(Event.ENTER_FRAME,this.onEnterFrame,false,0,true);
         }
         else
         {
            _loc1_ = 1000 / this._fps;
            this._timer.delay = _loc1_;
            this._timer.addEventListener(TimerEvent.TIMER,this.onTtimerHandler,false,0,true);
            this._timer.start();
         }
         this.isPlaying = true;
      }
      
      protected function stopEnterFrame() : void
      {
         if(isNaN(this._fps))
         {
            _mc.removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         }
         else
         {
            this._timer.stop();
         }
         this.isPlaying = false;
      }
      
      public function start() : void
      {
         this.rewind();
         this.startEnterFrame();
         dispatchEvent(new TweenEvent(TweenEvent.MOTION_START,this._time,this._position));
      }
      
      public function stop() : void
      {
         this.stopEnterFrame();
         dispatchEvent(new TweenEvent(TweenEvent.MOTION_STOP,this._time,this._position));
      }
      
      public function resume() : void
      {
         if(isNaN(this._time))
         {
            return;
         }
         this.fixTime();
         this.startEnterFrame();
         dispatchEvent(new TweenEvent(TweenEvent.MOTION_RESUME,this._time,this._position));
      }
      
      public function rewind(param1:Number = 0) : void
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
      
      public function nextFrame() : void
      {
         if(this.useTimer)
         {
            this.time = getTimer() - this._startTime;
         }
         else
         {
            this.time = this._time + 1;
         }
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         this.nextFrame();
      }
      
      protected function onTtimerHandler(param1:TimerEvent) : void
      {
         this.nextFrame();
         param1.updateAfterEvent();
      }
      
      public function prevFrame() : void
      {
         if(!this.useTimer)
         {
            this.time = this._time - 1;
         }
      }
      
      private function fixTime() : void
      {
         if(this.useTimer)
         {
            this._startTime = getTimer() - this._time;
         }
      }
      
      private function update() : void
      {
         this.setPosition(this.getPosition(this._time));
      }
   }
}

