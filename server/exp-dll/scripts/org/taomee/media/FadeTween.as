package org.taomee.media
{
   import flash.display.Shape;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   import flash.utils.getTimer;
   
   internal class FadeTween extends EventDispatcher
   {
      
      private var _mc:Shape = new Shape();
      
      public var isPlaying:Boolean = false;
      
      private var _change:Number = NaN;
      
      private var _begin:Number = NaN;
      
      private var _soundChannel:SoundChannel = null;
      
      private var _duration:Number = NaN;
      
      private var _time:Number = NaN;
      
      private var _prevTime:Number = NaN;
      
      private var _startTime:Number = NaN;
      
      private var _finish:Number = NaN;
      
      public function FadeTween()
      {
         super();
      }
      
      public static function easeNone(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         return param3 * param1 / param4 + param2;
      }
      
      public function dispose() : void
      {
         this.clear();
         this._mc = null;
      }
      
      public function clear() : void
      {
         this.stop();
         this._soundChannel = null;
      }
      
      public function init(param1:SoundChannel, param2:Number, param3:Number) : void
      {
         this._soundChannel = param1;
         this._begin = this._soundChannel.soundTransform.volume;
         this.setPosition(this._begin);
         this.duration = param3;
         this.finish = param2;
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
            this._time = this._duration;
            this.update();
            this.stop();
            dispatchEvent(new Event(Event.COMPLETE));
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
      
      public function getPosition(param1:Number = NaN) : Number
      {
         if(isNaN(param1))
         {
            param1 = this._time;
         }
         return easeNone(param1,this._begin,this._change,this._duration);
      }
      
      public function setPosition(param1:Number) : void
      {
         var _loc2_:SoundTransform = this._soundChannel.soundTransform;
         _loc2_.volume = param1;
         this._soundChannel.soundTransform = _loc2_;
      }
      
      public function get finish() : Number
      {
         return this._begin + this._change;
      }
      
      public function set finish(param1:Number) : void
      {
         this._change = param1 - this._begin;
      }
      
      private function startEnterFrame() : void
      {
         this._mc.addEventListener(Event.ENTER_FRAME,this.onEnterFrame,false,0,true);
         this.isPlaying = true;
      }
      
      public function start() : void
      {
         if(this._soundChannel != null)
         {
            this.rewind();
            this.startEnterFrame();
         }
      }
      
      public function stop() : void
      {
         this._mc.removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         this.isPlaying = false;
      }
      
      public function resume() : void
      {
         if(isNaN(this._time))
         {
            return;
         }
         this.fixTime();
         this.startEnterFrame();
      }
      
      public function rewind(param1:Number = 0) : void
      {
         this._time = param1;
         this.fixTime();
         this.update();
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         this.time = getTimer() - this._startTime;
      }
      
      private function fixTime() : void
      {
         this._startTime = getTimer() - this._time;
      }
      
      private function update() : void
      {
         this.setPosition(this.getPosition(this._time));
      }
   }
}

