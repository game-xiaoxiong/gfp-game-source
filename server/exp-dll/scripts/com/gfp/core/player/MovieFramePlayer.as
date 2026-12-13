package com.gfp.core.player
{
   import com.gfp.core.info.ConvertMovieInfo;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.utils.DisplayObjectFlashUtil;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Rectangle;
   import org.taomee.player.FramePlayer;
   import org.taomee.player.data.FrameInfo;
   import org.taomee.utils.DisplayUtil;
   
   public class MovieFramePlayer extends FramePlayer
   {
      
      private var _movie:MovieClip;
      
      private var _info:ConvertMovieInfo;
      
      public var offsetX:int;
      
      public var offsetY:int;
      
      private var _isInit:Boolean = false;
      
      public function MovieFramePlayer(param1:ConvertMovieInfo, param2:MovieClip = null)
      {
         super();
         this._movie = param2;
         this._info = param1;
      }
      
      override public function play() : void
      {
         super.play();
         if(!this._isInit)
         {
            this._isInit = true;
            this.init();
         }
      }
      
      public function init() : void
      {
         if(this._info.isComplete)
         {
            setSheets(this._info.data);
         }
         else
         {
            this.updateMovie();
         }
      }
      
      private function updateMovie() : void
      {
         this._sheets = this._info.data;
         _totalFrames = this._info.totalFrame;
         if(this._movie)
         {
            this.setMovie(this._movie);
         }
         this.updateFrame();
         if(hasEventListener(Event.OPEN))
         {
            dispatchEvent(new Event(Event.OPEN));
         }
      }
      
      override protected function updateFrame() : void
      {
         if(!this._info.isComplete && Boolean(this._movie))
         {
            this.checkBitmapData();
         }
         if(this._sheets != null)
         {
            if(this._currentFrame >= this._sheets.length)
            {
               return;
            }
            this._frameInfo = this._sheets[this._currentFrame];
            if(this._frameInfo != null)
            {
               if(bitmapData != this._frameInfo.data)
               {
                  bitmapData = this._frameInfo.data;
               }
               x = this._frameInfo.x + this.offsetX;
               y = this._frameInfo.y + this.offsetY;
            }
         }
         if(_currentFrame >= _totalFrames - 1)
         {
            if(hasEventListener(Event.COMPLETE))
            {
               dispatchEvent(new Event(Event.COMPLETE));
            }
         }
      }
      
      private function checkBitmapData() : void
      {
         var _loc3_:Rectangle = null;
         var _loc4_:BitmapData = null;
         var _loc5_:FrameInfo = null;
         if(!this._info.data)
         {
            return;
         }
         var _loc1_:Number = DisplayObjectFlashUtil.EFFECT_SCALE;
         var _loc2_:Number = _loc1_;
         if(_currentFrame >= this._info.data.length)
         {
            this._movie.gotoAndStop(_currentFrame);
            _loc3_ = DisplayObjectFlashUtil.getReviseRect(this._movie,_loc1_,_loc2_);
            _loc4_ = DisplayObjectFlashUtil.phasorToBitmapData(this._movie,_loc3_,_loc1_,_loc2_);
            _loc5_ = new FrameInfo();
            _loc5_.x = _loc3_.x;
            _loc5_.y = _loc3_.y;
            _loc5_.data = _loc4_;
            this._info.data.push(_loc5_);
         }
         if(_currentFrame == _totalFrames - 1)
         {
            this._info.isComplete = true;
            DisplayUtil.stopAllMovieClip(this._movie);
         }
      }
      
      private function checkCompareBitmapData() : void
      {
         var _loc2_:FrameInfo = null;
         var _loc4_:int = 0;
         var _loc5_:FrameInfo = null;
         var _loc1_:int = int(this._info.data.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc1_)
         {
            _loc2_ = this._info.data[_loc3_];
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc5_ = this._info.data[_loc4_];
               if(_loc2_.data.width == _loc5_.data.width && _loc2_.data.height == _loc5_.data.height)
               {
                  if(_loc2_.data.compare(_loc5_.data) == 0)
                  {
                     _loc2_.data.dispose();
                     _loc2_.data = _loc5_.data;
                     break;
                  }
               }
               _loc4_++;
            }
            _loc3_++;
         }
      }
      
      override public function clear() : void
      {
         super.clear();
         LayerManager.stage.removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         this._movie = null;
         this._info = null;
      }
      
      override public function dispose() : void
      {
         _isPlaying = false;
         if(this._movie)
         {
            if(!this._info.isComplete)
            {
               ++_currentFrame;
               this.checkBitmapData();
               if(!this._info.isComplete)
               {
                  LayerManager.stage.addEventListener(Event.ENTER_FRAME,this.onEnterFrame);
               }
               else
               {
                  super.dispose();
               }
            }
            else
            {
               super.dispose();
            }
         }
         else
         {
            super.dispose();
         }
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         ++_currentFrame;
         this.checkBitmapData();
         if(_totalFrames - 1 <= _currentFrame)
         {
            this.clear();
         }
      }
      
      protected function setMovie(param1:MovieClip) : void
      {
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
      }
      
      override public function render(param1:uint = 0) : void
      {
         if(_isRender)
         {
         }
         if(_isPlaying)
         {
            this.updateNextFrame();
            this.updateFrame();
         }
      }
      
      private function updateNextFrame() : void
      {
         var _loc1_:int = _currentFrame + 1;
         _currentFrame = _loc1_;
         if(_currentFrame >= _totalFrames)
         {
            _currentFrame = 0;
         }
      }
      
      public function get info() : ConvertMovieInfo
      {
         return this._info;
      }
      
      public function set info(param1:ConvertMovieInfo) : void
      {
         this._info = param1;
      }
   }
}

