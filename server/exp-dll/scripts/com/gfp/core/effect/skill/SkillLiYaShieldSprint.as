package com.gfp.core.effect.skill
{
   import com.gfp.core.CommandID;
   import com.gfp.core.action.constants.ActionType;
   import com.gfp.core.controller.FightInteractiveController;
   import com.gfp.core.controller.KeyController;
   import com.gfp.core.effect.BaseEffect;
   import com.gfp.core.events.FightInteractiveEvent;
   import com.gfp.core.info.KeyInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.utils.Direction;
   import com.gfp.core.utils.TimeUtil;
   import flash.geom.Point;
   import flash.utils.ByteArray;
   import flash.utils.clearInterval;
   import flash.utils.getTimer;
   import flash.utils.setInterval;
   import org.taomee.motion.ActionTween;
   import org.taomee.motion.Tweenables;
   import org.taomee.utils.Utils;
   
   public class SkillLiYaShieldSprint extends BaseEffect
   {
      
      private const SPEED:int = 250;
      
      private var _startSeconds:int;
      
      private var _user:UserModel;
      
      private var _tween:ActionTween;
      
      private var _dataID:int;
      
      private var _timer:int;
      
      public function SkillLiYaShieldSprint(param1:IActionSprite = null, param2:int = 1000, param3:int = 0)
      {
         super(param1,param2,param3);
      }
      
      override protected function doStart() : void
      {
         var _loc1_:Point = null;
         var _loc2_:int = 0;
         var _loc3_:Class = null;
         this._user = _target as UserModel;
         this._dataID = int(_params);
         if(Boolean(this._user) && Boolean(this._user.info) && Boolean(this._user.info.userID))
         {
            if(this._user.info.userID == MainManager.actorID)
            {
               _loc3_ = Utils.getClass("com.gfp.app.manager.fightPlugin.AutoFightManager");
               if(!(Boolean(_loc3_ && _loc3_.isAutoFighting) || Boolean(KeyController.instance.isKeyDownByDataID(this._dataID)) || FightInteractiveController.instance.mouseDownDataID == this._dataID))
               {
                  this.sendBytesToServer(2);
                  stop();
                  return;
               }
               FightInteractiveController.instance.addEventListener(FightInteractiveEvent.RELEASE,this.releaseHandle);
               this._timer = setInterval(this.onTimer,500);
            }
            this._startSeconds = getTimer();
            _loc1_ = MapManager.getEndPosForAngle(this._user.pos,Direction.indexToAngle(Direction.strToIndex2(this._user.direction)));
            _loc2_ = Point.distance(_target.pos,_loc1_) / this.SPEED * 1000;
            this._tween = new ActionTween(this._user);
            this._tween.init(Tweenables.X,_loc1_.x,null,_loc2_);
            this._tween.start();
         }
      }
      
      private function onTimer() : void
      {
         this.sendBytesToServer(1);
      }
      
      protected function releaseHandle(param1:FightInteractiveEvent) : void
      {
         var _loc2_:KeyInfo = param1.keyInfo;
         if(_loc2_.dataID == 800706 || _loc2_.dataID == 800806 || _loc2_.dataID == 800906 || _loc2_.dataID == 801002)
         {
            this.sendBytesToServer(2);
            stop();
         }
      }
      
      override protected function onPlaying(param1:int) : void
      {
         if(this._tween)
         {
            this._tween.time = param1;
         }
      }
      
      override protected function doEnd() : void
      {
         if(Boolean(this._user) && Boolean(this._user.info) && Boolean(this._user.info.userID))
         {
            if(this._user.info.userID == MainManager.actorID)
            {
               this.sendBytesToServer(2);
            }
         }
         super.doEnd();
      }
      
      private function sendBytesToServer(param1:int) : void
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeUnsignedInt(this._dataID);
         _loc2_.writeUnsignedInt(this._user.x);
         _loc2_.writeUnsignedInt(this._user.y);
         _loc2_.writeUnsignedInt(this._user.h);
         _loc2_.writeUnsignedInt(TimeUtil.getLoginTimeInSecond());
         _loc2_.writeUnsignedInt(TimeUtil.getSeverMillisecond());
         _loc2_.writeUnsignedInt(param1);
         SocketConnection.send(CommandID.ACTION_SKILL_STOP,_loc2_);
      }
      
      override public function destroy() : void
      {
         FightInteractiveController.instance.removeEventListener(FightInteractiveEvent.RELEASE,this.releaseHandle);
         clearInterval(this._timer);
         if(this._tween)
         {
            this._tween.destroy();
         }
         if(this._user)
         {
            this._user.actionManager.removeTypes(ActionType.SKILL);
            this._user.execStandAction(false);
            this._user = null;
         }
         super.destroy();
      }
   }
}

