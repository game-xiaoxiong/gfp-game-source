package com.gfp.core.sound
{
   import com.gfp.core.cache.SoundCache;
   import com.gfp.core.cache.SoundInfo;
   import com.gfp.core.config.ClientConfig;
   import flash.media.SoundChannel;
   
   public class SkillSoundPlayer
   {
      
      private var _enabled:Boolean = true;
      
      private var _sc:SoundChannel;
      
      public function SkillSoundPlayer()
      {
         super();
      }
      
      public function destroy() : void
      {
         this._sc.stop();
         this._sc = null;
      }
      
      public function play(param1:uint, param2:int = 0, param3:Number = 0.6) : void
      {
         if(!this._enabled)
         {
            return;
         }
         var _loc4_:SoundInfo = SoundCache.getSoundInfo(ClientConfig.getSoundSkill(param1));
         if(_loc4_)
         {
            SoundManager.transform.volume = param3;
            this._sc = _loc4_.sound.play(0,param2,SoundManager.transform);
         }
         else
         {
            SoundCache.load(ClientConfig.getSoundSkill(param1),null,null);
         }
      }
      
      public function set enabled(param1:Boolean) : void
      {
         this._enabled = param1;
         if(!param1)
         {
            if(this._sc)
            {
               this._sc.stop();
               this._sc = null;
            }
         }
      }
      
      public function get enabled() : Boolean
      {
         return this._enabled;
      }
   }
}

