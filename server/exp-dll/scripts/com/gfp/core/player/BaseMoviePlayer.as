package com.gfp.core.player
{
   import com.gfp.core.cache.EffectBitmapCache;
   import com.gfp.core.cache.SpngInfo;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.utils.DisplayObjectFlashUtil;
   import flash.display.Sprite;
   import flash.events.Event;
   import org.taomee.manager.DepthManager;
   import org.taomee.utils.DisplayUtil;
   import org.taomee.utils.Tick;
   
   public class BaseMoviePlayer extends Sprite
   {
      
      protected var _isPlaying:Boolean = false;
      
      protected var _duration:uint;
      
      protected var _repeatCount:uint = 1;
      
      protected var _offsetY:int = 0;
      
      protected var _offsetX:int = 0;
      
      protected var _time:uint;
      
      protected var _totalTime:uint;
      
      protected var _simPlayer:SinFramePlayer;
      
      protected var _isComplete:Boolean;
      
      private var _url:String;
      
      public function BaseMoviePlayer()
      {
         super();
         Tick.instance.addCallback(this.onTick);
         addEventListener(Event.ADDED_TO_STAGE,this.onAdded);
         addEventListener(Event.REMOVED_FROM_STAGE,this.onRemoved);
         this.scaleX = this.scaleY = 1 / DisplayObjectFlashUtil.EFFECT_SCALE;
         this.mouseChildren = false;
         this.mouseEnabled = true;
      }
      
      public function get isPlaying() : Boolean
      {
         return this._isPlaying;
      }
      
      public function play() : void
      {
         this._isPlaying = true;
      }
      
      public function stop() : void
      {
         this._isPlaying = false;
      }
      
      public function destroy() : void
      {
         this._isPlaying = false;
         EffectBitmapCache.cancel(this._url,this.onComplete);
         Tick.instance.removeCallback(this.onTick);
         removeEventListener(Event.ADDED_TO_STAGE,this.onAdded);
         removeEventListener(Event.REMOVED_FROM_STAGE,this.onRemoved);
         if(this._simPlayer)
         {
            DisplayUtil.removeForParent(this._simPlayer);
            this._simPlayer.destory();
            this._simPlayer = null;
         }
         DisplayObjectFlashUtil.nextFrameCall(this.removeMySelf);
      }
      
      protected function loadData(param1:String) : void
      {
         this._url = param1;
         EffectBitmapCache.getSpngInfoByUrl(param1,this.onComplete);
      }
      
      private function removeMySelf() : void
      {
         DisplayUtil.removeForParent(this);
      }
      
      protected function onComplete(param1:SpngInfo) : void
      {
         this._isComplete = true;
         this._simPlayer = new SinFramePlayer();
         if(param1.bmpMap.hasOwnProperty(0))
         {
            this._simPlayer.setSheets(param1.bmpMap[0],true);
         }
         var _loc2_:Number = 1;
         var _loc3_:Number = 1;
         if(this.needToScaleOffset)
         {
            _loc2_ = this.getNeedScaleX();
            _loc3_ = this.getNeedScaleY();
         }
         this._simPlayer.x = this._offsetX * _loc2_;
         this._simPlayer.y = this._offsetY * _loc3_;
         addChild(this._simPlayer);
         this._simPlayer.play();
         this._simPlayer.currentFrame = 0;
         this._totalTime = this._simPlayer.totalFrames * (1000 / LayerManager.stage.frameRate);
      }
      
      protected function getNeedScaleX() : Number
      {
         return DisplayObjectFlashUtil.EFFECT_SCALE;
      }
      
      protected function getNeedScaleY() : Number
      {
         return DisplayObjectFlashUtil.EFFECT_SCALE;
      }
      
      protected function get needToScaleOffset() : Boolean
      {
         return true;
      }
      
      protected function onAdded(param1:Event) : void
      {
         DepthManager.swapDepth(this,y);
      }
      
      protected function onRemoved(param1:Event) : void
      {
         this.destroy();
      }
      
      protected function execTickFront(param1:int) : void
      {
      }
      
      protected function execTickBack(param1:int) : void
      {
      }
      
      protected function onTick(param1:int) : void
      {
         if(this._isComplete == false)
         {
            return;
         }
         if(!this._isPlaying)
         {
            if(this._simPlayer)
            {
               this._simPlayer.stop();
            }
            return;
         }
         this.execTickFront(param1);
         this._time += param1;
         if(this.checkTime())
         {
            if(this._simPlayer)
            {
               this._simPlayer.render(0);
            }
         }
         else
         {
            this.destroy();
         }
         this.execTickBack(param1);
      }
      
      private function checkTime() : Boolean
      {
         if(this._duration > 0)
         {
            if(this._time >= this._duration)
            {
               return false;
            }
         }
         if(this._repeatCount > 0)
         {
            if(this._time + 33 >= this._totalTime * this._repeatCount)
            {
               return false;
            }
         }
         return true;
      }
      
      public function set duration(param1:uint) : void
      {
         this._duration = param1;
      }
      
      public function get duration() : uint
      {
         return this._duration;
      }
      
      public function set repeatCount(param1:uint) : void
      {
         this._repeatCount = param1;
      }
      
      public function get repeatCount() : uint
      {
         return this._repeatCount;
      }
   }
}

