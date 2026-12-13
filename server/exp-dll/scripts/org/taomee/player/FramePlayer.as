package org.taomee.player
{
   import flash.events.Event;
   import org.taomee.player.data.FrameInfo;
   
   public class FramePlayer extends BitmapPlayer implements IFramePlayer
   {
      
      public function FramePlayer()
      {
         super();
      }
      
      override public function clear() : void
      {
         super.clear();
         _isPlaying = false;
      }
      
      override public function setSheets(param1:Vector.<FrameInfo>, param2:Boolean = true) : void
      {
         if(param2)
         {
            reset();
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
         updateFrame();
         if(hasEventListener(Event.OPEN))
         {
            dispatchEvent(new Event(Event.OPEN));
         }
      }
      
      override public function set currentFrame(param1:uint) : void
      {
         if(param1 != _currentFrame)
         {
            if(param1 < 0)
            {
               _currentFrame = 0;
            }
            else if(param1 >= _totalFrames)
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
      
      override public function render(param1:uint = 0) : void
      {
         if(_isRender && _isPlaying)
         {
            this.updateNextFrame();
            updateFrame();
         }
      }
      
      private function updateNextFrame() : void
      {
         ++_currentFrame;
         if(_currentFrame >= _totalFrames)
         {
            _currentFrame = 0;
         }
         else if(_currentFrame >= _totalFrames - 1)
         {
            if(hasEventListener(Event.COMPLETE))
            {
               dispatchEvent(new Event(Event.COMPLETE));
            }
         }
      }
   }
}

