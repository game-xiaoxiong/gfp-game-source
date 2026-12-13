package org.taomee.player
{
   import flash.display.Bitmap;
   import org.taomee.player.data.FrameInfo;
   
   internal class BitmapPlayer extends Bitmap
   {
      
      protected var _totalFrames:uint = 0;
      
      protected var _currentFrame:uint = 0;
      
      protected var _isPlaying:Boolean = false;
      
      protected var _sheets:Vector.<FrameInfo>;
      
      protected var _frameInfo:FrameInfo;
      
      protected var _isRender:Boolean = false;
      
      public function BitmapPlayer()
      {
         super();
      }
      
      public function dispose() : void
      {
         this.clear();
      }
      
      public function reset() : void
      {
         this._currentFrame = 0;
      }
      
      public function clear() : void
      {
         this.clearView();
      }
      
      public function clearView() : void
      {
         this.reset();
         this._isRender = false;
         this._totalFrames = 0;
         this._sheets = null;
         this._frameInfo = null;
         bitmapData = null;
      }
      
      public function setSheets(param1:Vector.<FrameInfo>, param2:Boolean = true) : void
      {
         if(param2)
         {
            this.reset();
         }
         this._sheets = param1;
      }
      
      public function get isPlaying() : Boolean
      {
         return this._isPlaying;
      }
      
      public function get totalFrames() : uint
      {
         return this._totalFrames;
      }
      
      public function get currentFrame() : uint
      {
         return this._currentFrame;
      }
      
      public function set currentFrame(param1:uint) : void
      {
         this._currentFrame = param1;
      }
      
      public function play() : void
      {
         this._isPlaying = true;
      }
      
      public function stop() : void
      {
         this._isPlaying = false;
      }
      
      public function render(param1:uint = 0) : void
      {
      }
      
      protected function updateFrame() : void
      {
         if(this._sheets != null)
         {
            this._frameInfo = this._sheets[this._currentFrame];
            if(this._frameInfo != null)
            {
               if(bitmapData != this._frameInfo.data)
               {
                  bitmapData = this._frameInfo.data;
               }
               x = this._frameInfo.x;
               y = this._frameInfo.y;
            }
         }
      }
   }
}

