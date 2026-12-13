package com.gfp.core.player
{
   import flash.display.Sprite;
   import org.taomee.player.FramePlayer;
   import org.taomee.player.data.FrameInfo;
   
   public class SinFramePlayer extends Sprite
   {
      
      private var _framePlayer:FramePlayer;
      
      public function SinFramePlayer()
      {
         super();
         this._framePlayer = new FramePlayer();
         addChild(this._framePlayer);
      }
      
      public function render(param1:uint) : void
      {
         this._framePlayer.render(param1);
      }
      
      public function destory() : void
      {
         this._framePlayer.dispose();
      }
      
      public function get currentFrame() : int
      {
         return this._framePlayer.currentFrame;
      }
      
      public function set currentFrame(param1:int) : void
      {
         this._framePlayer.currentFrame = param1;
      }
      
      public function play() : void
      {
         this._framePlayer.play();
      }
      
      public function stop() : void
      {
         this._framePlayer.stop();
      }
      
      public function setSheets(param1:Vector.<FrameInfo>, param2:Boolean = true) : void
      {
         this._framePlayer.setSheets(param1,param2);
      }
      
      public function get totalFrames() : int
      {
         return this._framePlayer.totalFrames;
      }
   }
}

