package com.gfp.core.player
{
   import com.gfp.core.utils.DisplayObjectFlashUtil;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import org.taomee.player.FramePlayer;
   import org.taomee.player.data.FrameInfo;
   import org.taomee.utils.Tick;
   
   public class MovieClipPlayerEx extends Sprite
   {
      
      public var id:int;
      
      private var _player:FramePlayer;
      
      private var _data:Vector.<FrameInfo>;
      
      private var _xx:Number;
      
      private var _yy:Number;
      
      public function MovieClipPlayerEx(param1:Object, param2:Number = 1, param3:Number = 1, param4:Number = 0, param5:Number = 0)
      {
         super();
         if(param1 is MovieClip)
         {
            this._data = DisplayObjectFlashUtil.generalFrameInfo(param1 as MovieClip,param2,param3);
         }
         else
         {
            this._data = param1 as Vector.<FrameInfo>;
         }
         this._player = new FramePlayer();
         this._player.setSheets(this._data);
         addChild(this._player);
         if(param1 is MovieClip)
         {
            this.x = param1.x;
            this.y = param1.y;
            this._xx = param1.x;
            this._yy = param1.y;
         }
         else
         {
            this.x = param4;
            this.y = param5;
         }
      }
      
      public function get date() : Vector.<FrameInfo>
      {
         return this._data;
      }
      
      public function get xx() : Number
      {
         return this._xx;
      }
      
      public function get yy() : Number
      {
         return this._yy;
      }
      
      public function reset() : void
      {
         this._player.reset();
      }
      
      public function set currentFrame(param1:int) : void
      {
         this._player.currentFrame = param1;
      }
      
      public function get currentFrame() : int
      {
         return this._player.currentFrame == 0 ? int(this._player.totalFrames) : int(this._player.currentFrame);
      }
      
      public function get totalFrames() : int
      {
         return this._player.totalFrames;
      }
      
      private function onTimeCome(param1:Number) : void
      {
         if(this._player)
         {
            this._player.render();
         }
      }
      
      public function play() : void
      {
         this._player.play();
         Tick.instance.addCallback(this.onTimeCome);
      }
      
      public function stop() : void
      {
         this._player.stop();
         Tick.instance.removeCallback(this.onTimeCome);
      }
      
      public function destory() : void
      {
         var _loc1_:FrameInfo = null;
         Tick.instance.removeCallback(this.onTimeCome);
         if(this._player)
         {
            for each(_loc1_ in this._data)
            {
               if(Boolean(_loc1_) && Boolean(_loc1_.data))
               {
                  _loc1_.data.dispose();
                  _loc1_.data = null;
               }
            }
            this._data = null;
            this._player.dispose();
         }
      }
   }
}

