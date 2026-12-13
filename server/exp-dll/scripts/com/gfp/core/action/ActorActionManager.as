package com.gfp.core.action
{
   import com.gfp.core.action.constants.ActionType;
   import com.gfp.core.action.constants.BruiseType;
   import com.gfp.core.action.constants.SpaceType;
   import com.gfp.core.action.constants.SubType;
   import com.gfp.core.action.normal.MoveAction;
   import com.gfp.core.action.normal.StandAction;
   import com.gfp.core.config.xml.ActionXMLInfo;
   import com.gfp.core.info.CDInfo;
   import com.gfp.core.manager.CDManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.player.MultiEquipPlayer;
   
   public class ActorActionManager extends ActionManager
   {
      
      protected var _isMove:Boolean = false;
      
      protected var _moveDir:int;
      
      public function ActorActionManager(param1:IActionSprite)
      {
         super(param1);
      }
      
      override public function clear() : void
      {
         super.clear();
         this._isMove = false;
      }
      
      override public function execute(param1:BaseAction) : void
      {
         if(param1.type == ActionType.NORMAL)
         {
            if(param1.subType == SubType.WALK)
            {
               this._isMove = true;
               this._moveDir = param1.direction;
            }
            else if(param1.subType == SubType.STAND)
            {
               this._isMove = false;
            }
         }
         this.localExecute(param1);
      }
      
      protected function localExecute(param1:BaseAction) : void
      {
         var _loc2_:BaseAction = null;
         var _loc3_:Boolean = false;
         if(_inList.length == 0)
         {
            this.initAction(param1);
            return;
         }
         if(param1.type == ActionType.BRUISE)
         {
            if(param1.subType == BruiseType.DIE)
            {
               this.clear();
               this.initAction(param1);
               return;
            }
            if(hasTypes(ActionType.BRUISE) && hasSubTypes(BruiseType.FLIGHT) && param1.subType != BruiseType.FLIGHT && param1.subType != BruiseType.FLY)
            {
               return;
            }
            this.clear();
            this.initAction(param1);
            return;
         }
         if(param1.type == ActionType.SKILL || param1.type == ActionType.NORMAL_ATTACK)
         {
            if(hasTypes(ActionType.SKILL,ActionType.NORMAL_ATTACK) && BaseAction(_inList[0]).childAction == null)
            {
               BaseAction(_inList[0]).childAction = param1;
               return;
            }
         }
         if(hasTypes(ActionType.BRUISE,ActionType.SPECIAL,ActionType.SKILL,ActionType.NORMAL_ATTACK))
         {
            return;
         }
         removeTypes(ActionType.MOUSE);
         if(param1.type == ActionType.SKILL || param1.type == ActionType.NORMAL_ATTACK || param1.type == ActionType.SPECIAL)
         {
            if(param1.space == SpaceType.AIR)
            {
               if(_target.h > 10)
               {
                  if(param1.type == ActionType.SKILL || param1.type == ActionType.SPECIAL)
                  {
                     removeSubTypes(SubType.STAND,SubType.WALK,SubType.RUN,SubType.UNKNOWN);
                  }
                  this.initAction(param1);
               }
            }
            else if(_target.h == 0)
            {
               this.clear();
               this.initAction(param1);
            }
            return;
         }
         for each(_loc2_ in _inList)
         {
            if(_loc2_.actionID == param1.actionID && param1.actionID != 10014)
            {
               if(_loc2_.type == param1.type && _loc2_.subType == param1.subType)
               {
                  _loc2_.change(param1.direction,param1.pos,param1.h,param1.lag);
                  return;
               }
            }
         }
         if(param1.type == ActionType.MOUSE)
         {
            removeSubTypes(SubType.STAND,SubType.WALK,SubType.RUN,SubType.UNKNOWN);
            this.initAction(param1);
            return;
         }
         if(param1.subType == SubType.WALK)
         {
            removeSubTypes(SubType.STAND,SubType.WALK);
            _loc3_ = false;
            for each(_loc2_ in _inList)
            {
               if(_loc2_.subType == SubType.RUN)
               {
                  _loc2_.change(param1.direction,param1.pos,param1.h,param1.lag);
                  _loc3_ = true;
                  break;
               }
            }
            if(_loc3_ == false)
            {
               this.initAction(param1);
            }
            return;
         }
         if(hasSubTypes(SubType.JUMP))
         {
            if(!(Boolean(MainManager.actorModel.player is MultiEquipPlayer) && Boolean(MultiEquipPlayer(MainManager.actorModel.player).ridePlayer) && param1.subType == SubType.JUMP))
            {
               return;
            }
            if(_inList.length > 1 && !hasSubTypes(SubType.RUN) && !hasSubTypes(SubType.WALK))
            {
               return;
            }
         }
         if(param1.subType == SubType.RUN || param1.subType == SubType.STAND)
         {
            this.clear();
            this.initAction(param1);
            return;
         }
         if(param1.subType == SubType.JUMP)
         {
            removeSubTypes(SubType.STAND);
            this.initAction(param1);
            return;
         }
      }
      
      override protected function initAction(param1:BaseAction) : void
      {
         var _loc3_:CDInfo = null;
         var _loc2_:ActionInfo = param1.info;
         if(_loc2_ == null)
         {
            return;
         }
         super.initAction(param1);
         if(_loc2_.type == ActionType.SKILL)
         {
            if(_loc2_.cdTime > 0)
            {
               _loc3_ = new CDInfo();
               _loc3_.id = _loc2_.skillID;
               _loc3_.runTime = _loc2_.publicCDTime;
               _loc3_.cdTime = _loc2_.cdTime;
               CDManager.skillCD.add(_loc3_);
            }
            if(_loc2_.depHP > 0)
            {
               _target.setHP(_target.getHP() - _loc2_.depHP);
            }
            if(_loc2_.depMP > 0)
            {
               _target.setMP(_target.getMP() - _loc2_.depMP);
            }
         }
      }
      
      override protected function cheakFinished(param1:BaseAction) : void
      {
         var _loc2_:BaseAction = null;
         if(_target.h == 0)
         {
            removeSpace(SpaceType.AIR);
         }
         if(_inList.length > 0)
         {
            _loc2_ = _inList[0] as BaseAction;
            if(_loc2_)
            {
               _loc2_.viewEnabled = true;
            }
         }
         if(param1.childAction)
         {
            this.localExecute(param1.childAction);
         }
         else
         {
            if(!this._isMove)
            {
               removeSubTypes(SubType.WALK,SubType.RUN);
            }
            if(_inList.length == 0)
            {
               if(this._isMove)
               {
                  this.localExecute(new MoveAction(ActionXMLInfo.getInfo(10002),this._moveDir,isNet));
               }
               else
               {
                  this.localExecute(new StandAction(true,isNet));
               }
            }
         }
         param1.destroy();
         param1 = null;
      }
   }
}

