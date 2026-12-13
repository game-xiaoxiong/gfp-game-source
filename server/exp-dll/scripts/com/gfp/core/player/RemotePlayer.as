package com.gfp.core.player
{
   import com.gfp.core.action.data.RemoteInfo;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.events.DataEvent;
   import com.gfp.core.manager.UserManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.model.MapModel;
   import com.gfp.core.motion.ParabolaTween;
   import com.gfp.core.sound.SoundManager;
   import com.gfp.core.utils.Direction;
   import com.gfp.core.utils.DisplayObjectFlashUtil;
   import com.gfp.core.utils.Logger;
   import org.taomee.motion.ActionTween;
   import org.taomee.motion.TweenEvent;
   import org.taomee.motion.Tweenables;
   
   public class RemotePlayer extends BaseMoviePlayer
   {
      
      private var _tweens:Array = [];
      
      private var _info:RemoteInfo;
      
      private var _troop:int;
      
      public function RemotePlayer(param1:int = 0)
      {
         this._troop = param1;
         super();
      }
      
      public static function play(param1:IActionSprite, param2:RemoteInfo, param3:uint) : void
      {
         var _loc4_:RemotePlayer = new RemotePlayer(param3);
         _loc4_.show(param2,param1);
      }
      
      override public function destroy() : void
      {
         this.removeEventListener(TweenEvent.MOTION_FINISH,this.onTweenComplete);
         this.clearTween();
         super.destroy();
         this._tweens = null;
         this._info = null;
      }
      
      public function show(param1:RemoteInfo, param2:IActionSprite) : void
      {
         var _loc4_:ActionTween = null;
         var _loc3_:int = param1.diraction == 0 ? 1 : -1;
         if(param2.direction == Direction.LEFT)
         {
            x = param1.offX * -1 + param2.x;
            scaleX = -1 * _loc3_ / DisplayObjectFlashUtil.EFFECT_SCALE;
         }
         else
         {
            x = param1.offX + param2.x;
            scaleX = 1 * _loc3_ / DisplayObjectFlashUtil.EFFECT_SCALE;
         }
         this._info = param1;
         _duration = this._info.duration;
         _repeatCount = this._info.repeat;
         y = param1.offY + param2.y;
         if(scaleX < 0)
         {
            param1.dist = x - param1.dist;
         }
         else
         {
            param1.dist = x + param1.dist;
         }
         loadData(ClientConfig.getEffectBmp(this._info.id));
         if(param1.dist != 0)
         {
            if(param1.type == 2)
            {
               _loc4_ = new ParabolaTween(this,param1.dist,param2.y,param1.duration);
            }
            else if(param1.type == 3)
            {
               _loc4_ = new ParabolaTween(this,param1.dist,param2.y,param1.duration,0);
            }
            else
            {
               _loc4_ = new ActionTween(this);
               Logger.info(this,Tweenables.X);
               _loc4_.init(Tweenables.X,param1.dist,param1.func,this._info.duration);
            }
            _loc4_.start();
            this._tweens.push(_loc4_);
         }
         param2.parent.addChild(this);
         _isPlaying = true;
         this.addEventListener(TweenEvent.MOTION_FINISH,this.onTweenComplete);
      }
      
      override protected function execTickFront(param1:int) : void
      {
         var interval:int = param1;
         super.execTickFront(interval);
         this._tweens.forEach(function(param1:ActionTween, param2:int, param3:Array):void
         {
            param1.time = interval;
         });
      }
      
      override protected function execTickBack(param1:int) : void
      {
         super.execTickBack(param1);
         if(!_isPlaying)
         {
            return;
         }
         if(MapManager.currentMap == null)
         {
            this.destroy();
            return;
         }
         if(this._info.type == 1)
         {
            if(MapManager.currentMap.isBlockXY(x,y) && parent == MapManager.currentMap.contentLevel)
            {
               this.destroy();
               return;
            }
            if(this._troop)
            {
               if(UserManager.radiusHit(x,y,this._troop,this._info.radius))
               {
                  SoundManager.playSound(ClientConfig.getSoundRemote(this._info.id),1);
                  this.destroy();
                  return;
               }
            }
         }
      }
      
      private function onTweenComplete(param1:DataEvent) : void
      {
         var _loc2_:MapModel = null;
         if(param1.data is ParabolaTween)
         {
            _loc2_ = MapManager.currentMap;
            if(_loc2_)
            {
               _loc2_.shock();
            }
         }
      }
      
      private function clearTween() : void
      {
         this._tweens.forEach(function(param1:ActionTween, param2:int, param3:Array):void
         {
            param1.destroy();
         });
         this._tweens = [];
      }
   }
}

