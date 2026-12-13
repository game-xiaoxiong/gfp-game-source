package com.gfp.core.model
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.action.normal.BaseSkillAction;
   import com.gfp.core.action.normal.StandAction;
   import com.gfp.core.action.summon.FollowMoveAction;
   import com.gfp.core.config.xml.ActionXMLInfo;
   import com.gfp.core.config.xml.GodXMLInfo;
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.events.UserEvent;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.info.fight.SkillLevelInfo;
   import com.gfp.core.manager.UserManager;
   import com.gfp.core.utils.SpriteType;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.utils.clearInterval;
   import flash.utils.clearTimeout;
   import flash.utils.setInterval;
   import flash.utils.setTimeout;
   
   public class GodModel extends UserModel
   {
      
      private static const FOLLOW_RANGE:Number = 75;
      
      private var _masterModel:UserModel;
      
      private var _intervalCode:int;
      
      private var _timeID:uint;
      
      public function GodModel(param1:UserInfo, param2:UserModel = null)
      {
         this._masterModel = param2;
         _spriteType = SpriteType.GOD;
         super(param1);
      }
      
      override protected function initial() : void
      {
         super.initial();
         addEventListener(Event.ADDED_TO_STAGE,this.onAddToStage);
         length = 30;
         width = 30;
         showShadow();
      }
      
      private function onAddToStage(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddToStage);
         addEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveFromStage);
         if(_info.roleType == 9014)
         {
            UserManager.addEventListener(UserEvent.BUFF,this.onBuffAct);
         }
         actionManager.execute(new StandAction(false,false));
         if(Boolean(this._masterModel) && GodXMLInfo.getConfigInfo(_info.roleType) == null)
         {
            pos = this._masterModel.pos;
            this._intervalCode = setInterval(this.onMasterActionAI,200);
         }
      }
      
      override public function setNickText(param1:String, param2:Boolean = true) : void
      {
         super.setNickText(param1,this._masterModel != null);
      }
      
      private function onBuffAct(param1:UserEvent) : void
      {
         var _loc2_:uint = uint(param1.data);
         if(_loc2_ == 20036)
         {
            UserManager.removeEventListener(UserEvent.BUFF,this.onBuffAct);
            this.execSkill(4029065);
            this._timeID = setTimeout(this.addBuffListener,10000);
         }
      }
      
      private function addBuffListener() : void
      {
         UserManager.addEventListener(UserEvent.BUFF,this.onBuffAct);
      }
      
      private function execSkill(param1:uint) : void
      {
         var _loc2_:SkillLevelInfo = SkillXMLInfo.getLevelInfo(param1,1);
         var _loc3_:ActionInfo = ActionXMLInfo.getInfo(_loc2_.actionID);
         var _loc4_:BaseAction = new BaseSkillAction(_loc3_,_loc2_,0,false);
         execAction(_loc4_);
      }
      
      private function onRemoveFromStage(param1:Event) : void
      {
         addEventListener(Event.ADDED_TO_STAGE,this.onAddToStage);
         removeEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveFromStage);
         UserManager.removeEventListener(UserEvent.BUFF,this.onBuffAct);
         clearTimeout(this._timeID);
      }
      
      private function onMasterActionAI() : void
      {
         this.execMasterFollow();
      }
      
      private function execMasterFollow() : void
      {
         if(Boolean(this._masterModel) && Boolean(this._masterModel.pos))
         {
            if(Point.distance(pos,this._masterModel.pos) > FOLLOW_RANGE && actionManager.getAction(10002) == null)
            {
               actionManager.execute(new FollowMoveAction(ActionXMLInfo.getInfo(10020),this._masterModel));
            }
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         clearInterval(this._intervalCode);
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddToStage);
         removeEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveFromStage);
      }
   }
}

