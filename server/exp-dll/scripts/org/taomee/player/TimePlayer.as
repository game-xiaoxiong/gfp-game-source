package org.taomee.player
{
   import org.taomee.player.data.FrameInfo;
   
   public class TimePlayer extends BitmapPlayer implements ITimePlayer
   {
      
      private var _repeatCount:uint = 0;
      
      private var _time:uint = 0;
      
      private var _timeRate:uint = 40;
      
      private var _duration:uint = 0;
      
      private var _totalTime:uint = 0;
      
      private var _isDuration:Boolean = false;
      
      public function TimePlayer(param1:uint = 0)
      {
         super();
         if(param1 > 0)
         {
            this._timeRate = param1;
         }
      }
      
      override public function reset() : void
      {
         super.reset();
         this._time = 0;
      }
      
      override public function clear() : void
      {
         super.clear();
         _isPlaying = false;
         this._isDuration = false;
         this._duration = 0;
         this._repeatCount = 0;
         this._totalTime = 0;
      }
      
      override public function setSheets(param1:Vector.<FrameInfo>, param2:Boolean = true) : void
      {
         if(param2)
         {
            this.reset();
         }
         if(param1 == null || param1.length == 0)
         {
            clearView();
            return;
         }
         _sheets = param1;
         _totalFrames = _sheets.length;
         if(_currentFrame >= _totalFrames)
         {
            _currentFrame = _totalFrames - 1;
         }
         if(_totalFrames > 1)
         {
            _isRender = true;
         }
         else
         {
            _isRender = false;
         }
         this.updateTotalTime();
         updateFrame();
      }
      
      public function get duration() : uint
      {
         return this._duration;
      }
      
      public function set duration(param1:uint) : void
      {
         this._duration = param1;
         if(this._duration > 0)
         {
            this._isDuration = true;
         }
         else
         {
            this._isDuration = false;
         }
         this.updateTotalTime();
      }
      
      public function get repeatCount() : uint
      {
         return this._repeatCount;
      }
      
      public function set repeatCount(param1:uint) : void
      {
         this._repeatCount = param1;
         this.updateTotalTime();
      }
      
      public function get timeRate() : uint
      {
         return this._timeRate;
      }
      
      public function set timeRate(param1:uint) : void
      {
         this._timeRate = param1;
         this.updateTotalTime();
      }
      
      override public function set currentFrame(param1:uint) : void
      {
         if(param1 != _currentFrame)
         {
            if(param1 >= _totalFrames)
            {
               _currentFrame = _totalFrames - 1;
            }
            else
            {
               _currentFrame = param1;
            }
            if(_isRender)
            {
               updateFrame();
            }
         }
      }
      
      public function get time() : uint
      {
         return this._time;
      }
      
      public function set time(param1:uint) : void
      {
         this._time = param1;
         if(_isPlaying)
         {
            this.parseTime();
         }
      }
      
      override public function render(param1:uint = 0) : void
      {
         if(_isPlaying)
         {
            this._time += param1;
            this.parseTime();
         }
      }
      
      private function parseTime() : void
      {
         if(this._duration > 0)
         {
            if(this._time >= this._duration)
            {
               _isPlaying = false;
               return;
            }
         }
         if(_isRender)
         {
            _currentFrame = uint(this._time % this._totalTime / this._totalTime * _totalFrames);
            updateFrame();
         }
      }
      
      private function updateTotalTime() : void
      {
         if(this._isDuration)
         {
            if(this._repeatCount > 0)
            {
               this._totalTime = this._duration / this._repeatCount;
            }
         }
         else if(_totalFrames > 0)
         {
            this._totalTime = _totalFrames * this._timeRate;
            if(this._repeatCount > 0)
            {
               this._duration = this._totalTime * this._repeatCount;
            }
         }
      }
   }
}

