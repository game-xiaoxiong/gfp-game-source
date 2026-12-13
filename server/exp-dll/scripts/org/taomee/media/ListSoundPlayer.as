package org.taomee.media
{
   import flash.events.Event;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   
   public class ListSoundPlayer
   {
      
      public var cyc:Boolean = true;
      
      private var _player:SoundPlayer;
      
      private var _enabled:Boolean = true;
      
      private var _list:Array = [];
      
      private var _index:int;
      
      private var _delayId:uint;
      
      private var _intervalId:uint;
      
      public function ListSoundPlayer()
      {
         super();
         this._player = new SoundPlayer();
         this._player.addEventListener(Event.SOUND_COMPLETE,this.onSoundComplete);
      }
      
      public function dispose() : void
      {
         this.clear();
         this._player.removeEventListener(Event.SOUND_COMPLETE,this.onSoundComplete);
         this._player.dispose();
         this._player = null;
         this._list = null;
      }
      
      public function set volume(param1:Number) : void
      {
         this._player.volume = param1;
      }
      
      public function get volume() : Number
      {
         return this._player.volume;
      }
      
      public function set fadeTime(param1:uint) : void
      {
         this._player.fadeTime = param1;
      }
      
      public function get fadeTime() : uint
      {
         return this._player.fadeTime;
      }
      
      public function set enabled(param1:Boolean) : void
      {
         this._enabled = param1;
         if(this._enabled)
         {
            this.execPlay();
         }
         else
         {
            this.stop();
         }
      }
      
      public function get enabled() : Boolean
      {
         return this._enabled;
      }
      
      public function hasUrl(param1:String) : Boolean
      {
         var _loc2_:SoundInfo = null;
         for each(_loc2_ in this._list)
         {
            if(_loc2_.url == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function updateInterval(param1:String, param2:Number) : void
      {
         var _loc3_:SoundInfo = null;
         for each(_loc3_ in this._list)
         {
            if(_loc3_.url == param1)
            {
               _loc3_.interval = param2;
            }
         }
      }
      
      public function addUrl(param1:String, param2:Number) : void
      {
         var _loc3_:SoundInfo = new SoundInfo();
         _loc3_.url = param1;
         _loc3_.interval = param2;
         this._list.push(_loc3_);
      }
      
      public function clear() : void
      {
         clearTimeout(this._intervalId);
         clearTimeout(this._delayId);
         this._list.length = 0;
      }
      
      public function play(param1:uint = 0) : void
      {
         if(param1 > 0)
         {
            this._delayId = setTimeout(this.doPlay,param1);
         }
         else
         {
            this.doPlay();
         }
      }
      
      private function doPlay() : void
      {
         if(this._list.length == 0)
         {
            this.stop();
         }
         if(this._enabled)
         {
            this._index = 0;
            clearTimeout(this._intervalId);
            this.execPlay();
         }
      }
      
      public function stop() : void
      {
         clearTimeout(this._intervalId);
         clearTimeout(this._delayId);
         this._player.stop();
      }
      
      private function execPlay() : void
      {
         var _loc1_:SoundInfo = this._list[this._index];
         if(_loc1_)
         {
            if(_loc1_.url == this._player.url)
            {
               this._player.play();
            }
            else
            {
               this._player.load(_loc1_.url,true);
            }
         }
      }
      
      private function onSoundComplete(param1:Event) : void
      {
         if(this._enabled == false)
         {
            return;
         }
         var _loc2_:SoundInfo = this._list[this._index];
         if(_loc2_)
         {
            if(_loc2_.interval > 0)
            {
               this._intervalId = setTimeout(this.onInvFunc,_loc2_.interval);
            }
            else
            {
               this.onInvFunc();
            }
         }
         else if(this._list.length > 0)
         {
            this.onInvFunc();
         }
      }
      
      private function onInvFunc() : void
      {
         ++this._index;
         if(this._index >= this._list.length)
         {
            this._index = 0;
            if(this.cyc == false)
            {
               return;
            }
         }
         this.execPlay();
      }
   }
}

class SoundInfo
{
   
   public var url:String = "";
   
   public var interval:Number = 0;
   
   public function SoundInfo()
   {
      super();
   }
}
