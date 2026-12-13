package com.gfp.core.sound
{
   import com.gfp.core.cache.SoundCache;
   import com.gfp.core.cache.SoundInfo;
   import com.gfp.core.manager.SOManager;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   import flash.net.SharedObject;
   import org.taomee.media.ListSoundPlayer;
   
   public class SoundManager
   {
      
      private static var _bgPlayer:ListSoundPlayer;
      
      private static var _envPlayer:ListSoundPlayer;
      
      private static var _skillPlayer:SkillSoundPlayer;
      
      private static var _oldbgEnabled:Boolean;
      
      public static const transform:SoundTransform = new SoundTransform(0.6);
      
      public static var event:EventDispatcher = new EventDispatcher();
      
      private static var _isMusicEnable:Boolean = true;
      
      public function SoundManager()
      {
         super();
      }
      
      public static function get bgPlayer() : ListSoundPlayer
      {
         if(_bgPlayer == null)
         {
            _bgPlayer = new ListSoundPlayer();
            _bgPlayer.volume = 0.4;
            _bgPlayer.enabled = isMusicEnable;
            _bgPlayer.fadeTime = 1000;
         }
         return _bgPlayer;
      }
      
      public static function get envPlayer() : ListSoundPlayer
      {
         if(_envPlayer == null)
         {
            _envPlayer = new ListSoundPlayer();
            _envPlayer.volume = 0.4;
            _envPlayer.enabled = isMusicEnable;
            _envPlayer.fadeTime = 1000;
         }
         return _envPlayer;
      }
      
      public static function get skillPlayer() : SkillSoundPlayer
      {
         if(_skillPlayer == null)
         {
            _skillPlayer = new SkillSoundPlayer();
            _skillPlayer.enabled = isMusicEnable;
         }
         return _skillPlayer;
      }
      
      public static function playSound(param1:String, param2:int = 0, param3:Boolean = false, param4:Number = 0.6) : SoundChannel
      {
         var _loc6_:SoundChannel = null;
         if(!isMusicEnable)
         {
            return null;
         }
         var _loc5_:com.gfp.core.cache.SoundInfo = SoundCache.getSoundInfo(param1);
         if(_loc5_)
         {
            if(_loc5_.sound)
            {
               transform.volume = param4;
               _loc6_ = _loc5_.sound.play(0,param2,transform);
               if(param3)
               {
                  _loc6_.addEventListener(Event.SOUND_COMPLETE,onSoundComplete);
                  _oldbgEnabled = bgPlayer.enabled;
                  bgPlayer.enabled = false;
               }
               return _loc6_;
            }
         }
         return null;
      }
      
      private static function onSoundComplete(param1:Event) : void
      {
         var _loc2_:SoundChannel = param1.target as SoundChannel;
         _loc2_.removeEventListener(Event.SOUND_COMPLETE,onSoundComplete);
         bgPlayer.enabled = _oldbgEnabled;
      }
      
      public static function setMusicEnable(param1:Boolean) : void
      {
         _isMusicEnable = param1;
         if(_bgPlayer)
         {
            _bgPlayer.enabled = param1;
         }
         if(_skillPlayer)
         {
            _skillPlayer.enabled = param1;
         }
         if(_envPlayer)
         {
            _envPlayer.enabled = param1;
         }
         var _loc2_:SharedObject = SOManager.getCommonSO("musicSetting");
         _loc2_.data["enable"] = param1;
         _loc2_.flush();
         event.dispatchEvent(new Event(Event.CHANGE));
      }
      
      public static function get isMusicEnable() : Boolean
      {
         var _loc1_:SharedObject = SOManager.getCommonSO("musicSetting");
         if(_loc1_.data["enable"] == null || Boolean(_loc1_.data["enable"]))
         {
            return true;
         }
         return false;
      }
   }
}

