package com.gfp.core.player
{
   import com.gfp.core.cache.EffectBitmapCache;
   import com.gfp.core.cache.SpngInfo;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.manager.LayerManager;
   import flash.display.Sprite;
   import flash.events.Event;
   import org.taomee.player.FramePlayer;
   import org.taomee.utils.Tick;
   
   public class SinEffectPlayer extends Sprite
   {
      
      public var id:int;
      
      private var _framePlayer:FramePlayer;
      
      private var _effectId:String;
      
      private var _duration:uint = 0;
      
      private var _repeatCount:uint = 1;
      
      public var loadComplete:Boolean;
      
      private var _totalTime:uint;
      
      private var _currentTime:uint;
      
      private var _isPlaying:Boolean;
      
      public function SinEffectPlayer()
      {
         super();
         this.mouseChildren = false;
         this.mouseEnabled = false;
         this._framePlayer = new FramePlayer();
         addChild(this._framePlayer);
      }
      
      public function get totalTime() : uint
      {
         return this._totalTime;
      }
      
      public function get effectId() : String
      {
         return this._effectId;
      }
      
      public function set effectId(param1:String) : void
      {
         this._effectId = param1;
         this.loadComplete = false;
         EffectBitmapCache.getSpngInfoByUrl(ClientConfig.getEffectBmp(this._effectId),this.onEffectComplete,this.onEffectError);
      }
      
      public function play() : void
      {
         if(!this._isPlaying)
         {
            this._currentTime = 0;
            Tick.instance.addCallback(this.onEnterFrame);
            this._framePlayer.play();
            this._isPlaying = true;
         }
      }
      
      public function stop() : void
      {
         if(this._isPlaying)
         {
            this._currentTime = 0;
            Tick.instance.removeCallback(this.onEnterFrame);
            this._framePlayer.stop();
            this._isPlaying = false;
         }
      }
      
      private function onEffectError(param1:String) : void
      {
         this.destory();
      }
      
      private function onEffectComplete(param1:SpngInfo) : void
      {
         this.loadComplete = true;
         if(param1.bmpMap.hasOwnProperty(this._effectId))
         {
            this._framePlayer.setSheets(param1.bmpMap[this._effectId],true);
         }
         else if(param1.bmpMap.hasOwnProperty(0))
         {
            this._framePlayer.setSheets(param1.bmpMap[0],true);
         }
         this._totalTime = this._framePlayer.totalFrames * (1000 / LayerManager.stage.frameRate);
         this._framePlayer.play();
         dispatchEvent(new Event(Event.COMPLETE));
      }
      
      public function destory() : void
      {
         EffectBitmapCache.cancel(ClientConfig.getEffectBmp(this._effectId),this.onEffectComplete);
         this.stop();
         this._framePlayer.dispose();
         dispatchEvent(new Event(Event.CLOSE));
      }
      
      private function render(param1:uint) : void
      {
         if(this.loadComplete)
         {
            this._framePlayer.render(param1);
         }
      }
      
      protected function onEnterFrame(param1:int) : void
      {
         if(this.checkTime())
         {
            this.render(param1);
            this._currentTime += param1;
         }
         else
         {
            this.destory();
         }
      }
      
      private function checkTime() : Boolean
      {
         if(!this.loadComplete)
         {
            return true;
         }
         if(this._duration > 0)
         {
            if(this._currentTime >= this._duration)
            {
               return false;
            }
         }
         if(this._repeatCount > 0)
         {
            if(this._currentTime >= this._totalTime * this._repeatCount)
            {
               return false;
            }
         }
         return true;
      }
      
      public function get repeatCount() : uint
      {
         return this._repeatCount;
      }
      
      public function set repeatCount(param1:uint) : void
      {
         this._repeatCount = param1;
      }
      
      public function get duration() : uint
      {
         return this._duration;
      }
      
      public function set duration(param1:uint) : void
      {
         this._duration = param1;
      }
   }
}

