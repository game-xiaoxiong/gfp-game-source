package com.gfp.core.player
{
   import com.gfp.core.manager.MainManager;
   import flash.display.Sprite;
   import org.taomee.utils.DisplayUtil;
   import org.taomee.utils.Tick;
   
   public class SpngPlayer extends Sprite
   {
      
      private var _isTick:Boolean = true;
      
      private var _url:String;
      
      private var _player:SinSpngPlayer;
      
      private const DEFAULT:uint = 0;
      
      private const REMOVE_DURATION:uint = 1;
      
      private const REMOVE_REPEAT:uint = 2;
      
      private var _repeat:uint;
      
      private var _removeState:uint;
      
      public function SpngPlayer()
      {
         super();
         mouseChildren = false;
         mouseEnabled = false;
         this._player = new SinSpngPlayer(MainManager.timeRate);
         addChild(this._player);
      }
      
      public function destroy() : void
      {
         Tick.instance.removeCallback(this.onTick);
         this._player.destroy();
         this._player = null;
         this._repeat = 0;
         this._removeState = this.DEFAULT;
         DisplayUtil.removeAllChild(this);
         DisplayUtil.removeForParent(this);
      }
      
      public function set isTick(param1:Boolean) : void
      {
         this._isTick = param1;
         if(param1)
         {
            Tick.instance.addCallback(this.onTick);
         }
         else
         {
            Tick.instance.removeCallback(this.onTick);
         }
      }
      
      public function get isTick() : Boolean
      {
         return this._isTick;
      }
      
      public function set position(param1:Number) : void
      {
         this._player.time = param1 * this._player.duration;
      }
      
      public function set duration(param1:uint) : void
      {
         this._player.duration = param1;
      }
      
      public function set repeatCount(param1:uint) : void
      {
         this._player.repeatCount = param1;
      }
      
      public function get repeatCount() : uint
      {
         return this._player.repeatCount;
      }
      
      public function setView(param1:String) : void
      {
         if(this._url == param1)
         {
            return;
         }
         this._player.setView(param1);
         if(this._isTick)
         {
            Tick.instance.addCallback(this.onTick);
         }
      }
      
      private function onTick(param1:int) : void
      {
         this._player.render(param1);
      }
      
      public function removeForDuration(param1:uint) : void
      {
         if(param1 != 0)
         {
            this.duration = param1;
            this.repeatCount = 0;
         }
      }
      
      public function removeForRepeat(param1:uint) : void
      {
         if(param1 != 0)
         {
            this.duration = 0;
            this.repeatCount = param1;
         }
      }
      
      public function get isResLoadReady() : Boolean
      {
         return this._player.isResLoadReady;
      }
      
      public function play() : void
      {
         if(this._player.isResLoadReady)
         {
            this._player.play();
         }
      }
      
      public function get isPlaying() : Boolean
      {
         return this._player.isPlaying;
      }
   }
}

