package com.gfp.core.model
{
   import com.gfp.core.cache.SoundCache;
   import com.gfp.core.cache.SoundInfo;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.info.PointEffectInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.player.SinEffectPlayer;
   import com.gfp.core.sound.SoundManager;
   import com.gfp.core.ui.alert.TextAlert;
   import com.gfp.core.utils.DisplayObjectFlashUtil;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import org.taomee.utils.DisplayUtil;
   
   public class PointEffectModel extends SpriteModel
   {
      
      private var _mcEffect:MovieClip;
      
      private var _runningBtMc:SinEffectPlayer;
      
      public function PointEffectModel(param1:PointEffectInfo)
      {
         super();
         this.scaleX = this.scaleY = 1 / DisplayObjectFlashUtil.EFFECT_SCALE;
         pos = new Point(param1.posX,param1.posY);
         var _loc2_:String = "Buff_" + param1.effectID.toString();
         this._runningBtMc = new SinEffectPlayer();
         this._runningBtMc.effectId = _loc2_;
         this._runningBtMc.play();
         this._runningBtMc.addEventListener(Event.CLOSE,this.onComplete);
         addChild(this._runningBtMc);
      }
      
      private function onComplete(param1:Event) : void
      {
         this.destroy();
      }
      
      private function executeAlert(param1:uint) : void
      {
         switch(param1)
         {
            case 9901:
               TextAlert.show(CoreLanguageDefine.TEXTALERT_MSG_ARR[4]);
               break;
            case 9902:
               TextAlert.show(CoreLanguageDefine.TEXTALERT_MSG_ARR[5]);
               break;
            case 9903:
               TextAlert.show(CoreLanguageDefine.TEXTALERT_MSG_ARR[6]);
         }
      }
      
      private function execSound(param1:uint) : void
      {
         switch(param1)
         {
            case 9915:
               this.playSound("explode.mp3");
         }
      }
      
      private function playSound(param1:String) : void
      {
         SoundCache.load(ClientConfig.getSoundOther(param1),this.onSoundComplete,null);
      }
      
      private function onSoundComplete(param1:com.gfp.core.cache.SoundInfo) : void
      {
         SoundManager.playSound(param1.url,0,false,0.6);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         if(this._runningBtMc)
         {
            this._runningBtMc.removeEventListener(Event.CLOSE,this.onComplete);
         }
         DisplayUtil.removeForParent(this._mcEffect);
         this._runningBtMc.destory();
         DisplayUtil.removeForParent(this);
      }
   }
}

