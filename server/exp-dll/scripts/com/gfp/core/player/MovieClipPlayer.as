package com.gfp.core.player
{
   import com.gfp.core.utils.DisplayObjectFlashUtil;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import org.taomee.utils.DisplayUtil;
   
   public class MovieClipPlayer extends Sprite
   {
      
      private var player:SimpleBitmapPlayer;
      
      private var _mcScaleX:Number = 1;
      
      private var _mcScaleY:Number = 1;
      
      private var _needOffSet:Boolean;
      
      public function MovieClipPlayer(param1:MovieClip = null, param2:Number = 1, param3:Number = 1, param4:Boolean = false)
      {
         super();
         this.mcScaleX = param2;
         this.mcScaleY = param3;
         this._needOffSet = param4;
         this.player = new SimpleBitmapPlayer();
         if(this._needOffSet)
         {
            param1.gotoAndStop(1);
            this.player.x = param1.x;
            this.player.y = param1.y;
         }
         this.player.frameList = DisplayObjectFlashUtil.generalBitmaps(param1,param2,param3);
         addChild(this.player);
         this.player.play();
      }
      
      public function stop() : void
      {
         this.player.stop();
      }
      
      public function play() : void
      {
         this.player.play();
      }
      
      public function gotoAndStop(param1:int) : void
      {
         this.player.gotoAndStop(param1);
      }
      
      public function destory() : void
      {
         if(this.player)
         {
            DisplayUtil.removeForParent(this.player);
            this.player.destroy();
            this.player = null;
         }
      }
      
      public function get mcScaleX() : Number
      {
         return this._mcScaleX;
      }
      
      public function set mcScaleX(param1:Number) : void
      {
         this._mcScaleX = param1;
      }
      
      public function get mcScaleY() : Number
      {
         return this._mcScaleY;
      }
      
      public function set mcScaleY(param1:Number) : void
      {
         this._mcScaleY = param1;
      }
   }
}

