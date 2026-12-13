package com.gfp.core.action
{
   import com.gfp.core.action.constants.ActionType;
   import com.gfp.core.action.constants.BruiseType;
   import com.gfp.core.action.constants.SpaceType;
   import com.gfp.core.action.constants.SubType;
   import com.gfp.core.action.net.PvPMoveAction;
   import com.gfp.core.action.normal.StandAction;
   import com.gfp.core.model.IActionSprite;
   
   public class ActionManager
   {
      
      public static var isStopBreath:Boolean = false;
      
      protected static const sortProps:Array = ["type","subType"];
      
      protected var _inList:Array = [];
      
      protected var _target:IActionSprite;
      
      public var isNet:Boolean = true;
      
      public var isStandActionVIP:Boolean = false;
      
      public var isStandActionNet:Boolean = false;
      
      public function ActionManager(param1:IActionSprite)
      {
         super();
         this._target = param1;
         this._target.tick.addCallback(this.onTick);
      }
      
      public function hasID(param1:uint) : Boolean
      {
         var _loc2_:BaseAction = null;
         for each(_loc2_ in this._inList)
         {
            if(_loc2_.actionID == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function hasTypes(... rest) : Boolean
      {
         var _loc2_:BaseAction = null;
         for each(_loc2_ in this._inList)
         {
            if(rest.indexOf(_loc2_.type) != -1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function hasSubTypes(... rest) : Boolean
      {
         var _loc2_:BaseAction = null;
         for each(_loc2_ in this._inList)
         {
            if(rest.indexOf(_loc2_.subType) != -1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function hasSpaces(... rest) : Boolean
      {
         var _loc2_:BaseAction = null;
         for each(_loc2_ in this._inList)
         {
            if(rest.indexOf(_loc2_.space) != -1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function getAction(param1:uint) : BaseAction
      {
         var _loc2_:BaseAction = null;
         for each(_loc2_ in this._inList)
         {
            if(_loc2_.actionID == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getTypes(... rest) : Array
      {
         var _loc3_:BaseAction = null;
         var _loc2_:Array = [];
         for each(_loc3_ in this._inList)
         {
            if(rest.indexOf(_loc3_.type) != -1)
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      public function removeAction(param1:BaseAction) : Boolean
      {
         var _loc3_:BaseAction = null;
         var _loc2_:* = int(this._inList.length - 1);
         while(_loc2_ >= 0)
         {
            _loc3_ = this._inList[_loc2_];
            if(_loc3_ == param1)
            {
               this._inList.splice(_loc2_,1);
               _loc3_.childAction = null;
               _loc3_.destroy();
               return true;
            }
            _loc2_--;
         }
         return false;
      }
      
      public function removeSubTypes(... rest) : void
      {
         var _loc3_:BaseAction = null;
         var _loc2_:* = int(this._inList.length - 1);
         while(_loc2_ >= 0)
         {
            _loc3_ = this._inList[_loc2_];
            if(rest.indexOf(_loc3_.subType) != -1)
            {
               this._inList.splice(_loc2_,1);
               _loc3_.childAction = null;
               _loc3_.destroy();
            }
            _loc2_--;
         }
      }
      
      public function removeSpace(param1:int) : Boolean
      {
         var _loc3_:BaseAction = null;
         var _loc2_:* = int(this._inList.length - 1);
         while(_loc2_ >= 0)
         {
            _loc3_ = this._inList[_loc2_];
            if(_loc3_.space == param1)
            {
               this._inList.splice(_loc2_,1);
               _loc3_.childAction = null;
               _loc3_.destroy();
               return true;
            }
            _loc2_--;
         }
         return false;
      }
      
      public function removeTypes(... rest) : void
      {
         var _loc3_:BaseAction = null;
         var _loc2_:* = int(this._inList.length - 1);
         while(_loc2_ >= 0)
         {
            _loc3_ = this._inList[_loc2_];
            if(rest.indexOf(_loc3_.type) != -1)
            {
               this._inList.splice(_loc2_,1);
               _loc3_.childAction = null;
               _loc3_.destroy();
            }
            _loc2_--;
         }
      }
      
      public function execute(param1:BaseAction) : void
      {
         var _loc2_:BaseAction = null;
         var _loc3_:Boolean = false;
         if(this._inList.length == 0)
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
            if(this.hasTypes(ActionType.BRUISE) && this.hasSubTypes(BruiseType.FLIGHT) && param1.subType != BruiseType.FLIGHT && param1.subType != BruiseType.FLY)
            {
               return;
            }
            this.clear();
            this.initAction(param1);
            return;
         }
         if(param1.type == ActionType.SKILL || param1.type == ActionType.NORMAL_ATTACK || param1.type == ActionType.SPECIAL || param1.type == ActionType.MOUSE)
         {
            if(param1.space == SpaceType.AIR)
            {
               this.removeTypes(ActionType.BRUISE,ActionType.MOUSE,ActionType.NORMAL_ATTACK,ActionType.SKILL,ActionType.SPECIAL);
               this.initAction(param1);
            }
            else
            {
               this.clear();
               this.initAction(param1);
            }
            return;
         }
         if(param1.subType == SubType.STAND)
         {
            this.clear();
            this.initAction(param1);
            return;
         }
         this.removeTypes(ActionType.MOUSE);
         for each(_loc2_ in this._inList)
         {
            if(_loc2_.actionID == param1.actionID)
            {
               _loc2_.change(param1.direction,param1.pos,param1.h,param1.lag);
               return;
            }
         }
         _loc3_ = false;
         if(param1.subType == SubType.WALK)
         {
            this.removeSubTypes(SubType.STAND,SubType.WALK,SubType.UNKNOWN);
            for each(_loc2_ in this._inList)
            {
               if(_loc2_.subType == SubType.RUN)
               {
                  _loc2_.change(param1.direction,param1.pos,param1.h,param1.lag);
                  _loc3_ = true;
                  break;
               }
            }
            if(!_loc3_)
            {
               this.initAction(param1);
            }
         }
         else if(param1.subType == SubType.JUMP)
         {
            this.removeSubTypes(SubType.STAND);
            this.initAction(param1);
         }
         else
         {
            if(this.hasSubTypes(SubType.JUMP))
            {
               return;
            }
            if(param1.subType == SubType.STAND || param1.subType == SubType.RUN)
            {
               this.clear();
               this.initAction(param1);
            }
         }
      }
      
      public function endPvpMoveAction() : void
      {
         var _loc3_:BaseAction = null;
         var _loc1_:int = int(this._inList.length);
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = this._inList[_loc2_];
            if(Boolean(_loc3_) && _loc3_ is PvPMoveAction)
            {
               _loc3_.destroy();
               this._inList.splice(_loc2_,1);
               _loc2_--;
            }
            _loc2_++;
         }
      }
      
      protected function initAction(param1:BaseAction) : void
      {
         this._target.currentActionType = param1.type;
         if(param1.type == ActionType.BRUISE)
         {
            if(param1.subType == BruiseType.FLY || param1.subType == BruiseType.DOWN || param1.subType == BruiseType.DIE)
            {
               this._target.player.rotation = 0;
            }
         }
         else
         {
            this._target.h = param1.h;
            this._target.player.rotation = 0;
         }
         this._inList.push(param1);
         this.sortView();
         param1.init(this._target);
      }
      
      private function sortView() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = int(this._inList.length);
         if(_loc1_ > 1)
         {
            this._inList.sortOn(sortProps,Array.NUMERIC | Array.DESCENDING);
            _loc2_ = 1;
            while(_loc2_ < _loc1_)
            {
               BaseAction(this._inList[_loc2_]).viewEnabled = false;
               _loc2_++;
            }
         }
      }
      
      public function clear() : void
      {
         var _loc1_:BaseAction = null;
         for each(_loc1_ in this._inList)
         {
            _loc1_.destroy();
            _loc1_ = null;
         }
         this._inList.length = 0;
         this._target.currentActionType = ActionType.NONE;
         this._target.updateDirection();
      }
      
      public function netEnabled(param1:Boolean) : void
      {
         var _loc2_:BaseAction = null;
         for each(_loc2_ in this._inList)
         {
            _loc2_.isNet = param1;
         }
      }
      
      public function destroy() : void
      {
         this._target.tick.removeCallback(this.onTick);
         this.clear();
         this._inList = null;
         this._target = null;
      }
      
      protected function onTick(param1:int) : void
      {
         var _loc4_:BaseAction = null;
         var _loc2_:int = int(this._inList.length);
         var _loc3_:* = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this._inList[_loc3_];
            if(_loc4_)
            {
               if(_loc4_.isFinished)
               {
                  this._inList.splice(_loc3_,1);
                  _loc3_--;
                  this.cheakFinished(_loc4_);
               }
               else
               {
                  _loc4_.render(param1);
               }
            }
            _loc3_++;
         }
      }
      
      protected function cheakFinished(param1:BaseAction) : void
      {
         var _loc2_:BaseAction = null;
         if(this._target.h == 0)
         {
            this.removeSpace(SpaceType.AIR);
         }
         if(this._inList.length > 0)
         {
            _loc2_ = this._inList[0] as BaseAction;
            if(_loc2_)
            {
               _loc2_.viewEnabled = true;
            }
         }
         if(this._inList.length == 0)
         {
            this.execute(new StandAction(this.isStandActionVIP,this.isStandActionNet));
         }
         param1.destroy();
         param1 = null;
      }
   }
}

