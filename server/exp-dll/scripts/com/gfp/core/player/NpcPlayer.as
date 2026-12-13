package com.gfp.core.player
{
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.model.IPlayer;
   import flash.display.Sprite;
   import flash.events.Event;
   import org.taomee.utils.DisplayUtil;
   import org.taomee.utils.Tick;
   
   public class NpcPlayer extends Sprite implements IPlayer
   {
      
      private var _player:SinNpcPlayer;
      
      private var _isPlaying:Boolean = false;
      
      private var _playerPosition:uint;
      
      private var _roleID:uint;
      
      public function NpcPlayer(param1:uint = 0)
      {
         super();
         this._roleID = param1;
         this._player = new SinNpcPlayer(MainManager.frameRate,param1);
         this._player.addEventListener(Event.COMPLETE,this.onResComplete);
         addChild(this._player);
         mouseChildren = false;
         mouseEnabled = false;
      }
      
      protected function onResComplete(param1:Event) : void
      {
         dispatchEvent(new Event(Event.COMPLETE));
      }
      
      public function initRoleID(param1:uint) : void
      {
         this._player.changeRoleID(param1);
      }
      
      public function destroy() : void
      {
         Tick.instance.removeCallback(this.onTick);
         this._isPlaying = false;
         if(this._player)
         {
            this._player.removeEventListener(Event.COMPLETE,this.onResComplete);
            DisplayUtil.removeForParent(this._player);
            this._player.destroy();
            this._player = null;
         }
      }
      
      public function get player() : SinNpcPlayer
      {
         return this._player;
      }
      
      public function get isPlaying() : Boolean
      {
         return this._isPlaying;
      }
      
      public function init(param1:uint, param2:uint = 0, param3:uint = 0) : void
      {
         this._player.init(param1,param2,param3);
         if(param3 > 0 && param3 < MainManager.timeRate)
         {
            this.position = 1;
         }
         Tick.instance.addCallback(this.onTick);
      }
      
      public function setDefault() : void
      {
         this._player.setDefault();
      }
      
      public function get currentFrame() : uint
      {
         return this._player.currentFrame;
      }
      
      public function get position() : Number
      {
         return this._playerPosition;
      }
      
      public function set position(param1:Number) : void
      {
         if(param1 > 1)
         {
            param1 = 1;
         }
         else if(param1 < 0)
         {
            param1 = 0;
         }
         this._playerPosition = param1;
         if(this._player.duration > 0)
         {
            this._player.time = this._playerPosition * this._player.duration;
         }
         else if(this._player.totalFrames > 0)
         {
            this._player.time = this._playerPosition * this._player.totalFrames * this._player.timeRate;
         }
      }
      
      public function get totalFrames() : uint
      {
         return this._player.totalFrames;
      }
      
      public function get roleID() : uint
      {
         return this._roleID;
      }
      
      public function nextFrame() : void
      {
         ++this._player.currentFrame;
      }
      
      public function prevFrame() : void
      {
         --this._player.currentFrame;
      }
      
      public function play() : void
      {
         this._isPlaying = true;
      }
      
      public function stop() : void
      {
         this._isPlaying = false;
      }
      
      public function gotoAndPlay(param1:uint) : void
      {
         this._player.currentFrame = param1;
         this.play();
      }
      
      public function gotoAndStop(param1:uint) : void
      {
         this._player.currentFrame = param1;
         this.stop();
      }
      
      private function onTick(param1:int) : void
      {
         if(!this._isPlaying)
         {
            return;
         }
         this._player.render(param1);
      }
   }
}

