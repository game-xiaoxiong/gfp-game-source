package org.taomee.motion
{
   public class ActionTween
   {
      
      public var func:Function = None.easeNone;
      
      public var isPlaying:Boolean = false;
      
      public var looping:Boolean = false;
      
      public var target:Object = null;
      
      public var prop:String = "";
      
      public var begin:Number = NaN;
      
      public var range:Number = NaN;
      
      private var _duration:int;
      
      private var _time:int;
      
      private var _position:Number = 0;
      
      public function ActionTween(param1:Object)
      {
         super();
         this.target = param1;
      }
      
      public function destroy() : void
      {
         this.stop();
         this.target = null;
      }
      
      public function get time() : int
      {
         return this._time;
      }
      
      public function set time(param1:int) : void
      {
         if(!this.isPlaying)
         {
            return;
         }
         this._time += param1;
         if(this._time > this.duration)
         {
            if(this.looping)
            {
               this.rewind(this._time - this._duration);
               this.update();
            }
            else
            {
               this._time = this._duration;
               this.update();
               this.stop();
            }
         }
         else if(this._time < 0)
         {
            this.rewind();
            this.update();
         }
         else
         {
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
      
      public function get finish() : Number
      {
         return this.begin + this.range;
      }
      
      public function set finish(param1:Number) : void
      {
         this.range = param1 - this.begin;
      }
      
      public function init(param1:String, param2:Number, param3:Function, param4:int) : void
      {
         this.duration = param4;
         this.prop = param1;
         this.begin = this.target[param1];
         if(param3 is Function)
         {
            this.func = param3;
         }
         this.finish = param2;
      }
      
      public function start() : void
      {
         if(this.target == null)
         {
            return;
         }
         this.rewind();
         this.isPlaying = true;
      }
      
      public function stop() : void
      {
         this.isPlaying = false;
      }
      
      public function resume() : void
      {
         if(this.target == null)
         {
            return;
         }
         this.isPlaying = true;
      }
      
      public function rewind(param1:int = 0) : void
      {
         this._time = param1;
         this.update();
      }
      
      public function fforward() : void
      {
         this.time = this._duration - this._time;
         this._time = 0;
      }
      
      public function yoyo() : void
      {
         this.finish = this.begin;
         this.start();
      }
      
      private function update() : void
      {
         if(this.prop.length)
         {
            this.target[this.prop] = this.func(this._time,this.begin,this.range,this._duration);
         }
         this._position = this._time / this._duration;
      }
   }
}

