package com.gfp.core.action.summon
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.config.xml.SummonXMLInfo;
   import com.gfp.core.manager.SummonManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.utils.Direction;
   import flash.geom.Point;
   
   public class FollowMoveAction extends BaseAction
   {
      
      private static const FOLLOW_RANGE:Number = 50;
      
      private static const HIGH_SPEED_RANGE:Number = 100;
      
      private var _speed:Number;
      
      private var _followModel:UserModel;
      
      private var _summonChangeRideSpeed:Number = 0;
      
      public function FollowMoveAction(param1:ActionInfo, param2:UserModel)
      {
         this._followModel = param2;
         super(param1,false);
         if(SummonManager.getActorSummonInfo().currentSummonInfo)
         {
            this._summonChangeRideSpeed = SummonXMLInfo.changeRideSpeed(SummonManager.getActorSummonInfo().currentSummonInfo.roleID);
         }
      }
      
      override protected function nextNodeInfo() : void
      {
         _nodeTime = 0;
         _nodeDuration = 0;
         _nodeInfo = _info.nodes[_nodeIndex];
         initView(_nodeInfo.viewInfo);
      }
      
      override protected function renderExecute(param1:int) : void
      {
         var _loc4_:Number = NaN;
         if(this._followModel == null || this._followModel.pos == null)
         {
            return;
         }
         var _loc2_:Point = new Point(this._followModel.pos.x,this._followModel.pos.y - 20);
         var _loc3_:Number = Point.distance(_target.pos,_loc2_);
         if(_loc3_ < FOLLOW_RANGE)
         {
            _isFinished = true;
         }
         else
         {
            if(_loc3_ > HIGH_SPEED_RANGE)
            {
               this._speed = this._followModel.speed * 1.6;
               if(this._followModel.info.ridedID != 0)
               {
                  if(!MapManager.isFightMap)
                  {
                     this._speed = this._followModel.speed * (2 + this._summonChangeRideSpeed / 100);
                  }
               }
            }
            else
            {
               this._speed = this._followModel.speed;
            }
            _loc4_ = this._speed * param1 / 1000;
            _pos = Point.interpolate(_loc2_,_target.pos,_loc4_ / _loc3_);
            if(_pos.x > _target.x)
            {
               _target.direction = Direction.RIGHT;
            }
            else
            {
               _target.direction = Direction.LEFT;
            }
            _target.pos = _pos;
         }
      }
      
      override public function destroy() : void
      {
         this._followModel = null;
         super.destroy();
      }
   }
}

