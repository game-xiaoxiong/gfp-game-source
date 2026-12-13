package com.gfp.core.action.normal
{
   import com.gfp.core.CommandID;
   import com.gfp.core.Constant;
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.ActionManager;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.action.events.ActionEvent;
   import com.gfp.core.config.xml.ActionXMLInfo;
   import com.gfp.core.config.xml.RoleXMLInfo;
   import com.gfp.core.info.RoleInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.TimeIntervalManager;
   import com.gfp.core.manager.UserManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.utils.Direction;
   import flash.geom.Point;
   import flash.utils.ByteArray;
   
   public class StandAction extends BaseAction
   {
      
      public function StandAction(param1:Boolean, param2:Boolean = true, param3:int = 0)
      {
         var _loc5_:ActionInfo = null;
         var _loc6_:int = 0;
         var _loc4_:RoleInfo = RoleXMLInfo.getInfo(param3);
         if((Boolean(_loc4_)) && Boolean(_loc4_.awaysMov) && !param1)
         {
            param1 = true;
         }
         if(MapManager.isFightMap)
         {
            _loc5_ = ActionXMLInfo.getInfo(10001);
         }
         else
         {
            _loc6_ = 10001;
            if(ActionManager.isStopBreath || UserManager.getCurMapPlayerNum() > Constant.CITY_MAP_MAX_ANIMAT_PEOPLE_NUM || !param1)
            {
               _loc6_ = 10014;
            }
            _loc5_ = ActionXMLInfo.getInfo(_loc6_);
         }
         super(_loc5_,param2);
         childAction = null;
      }
      
      override protected function nextNodeInfo() : void
      {
         _nodeTime = 0;
         _nodeDuration = 0;
         _nodeInfo = _info.nodes[_nodeIndex];
         initView(_nodeInfo.viewInfo);
      }
      
      override protected function initNodeLater() : void
      {
         var _loc1_:ByteArray = null;
         var _loc2_:Point = null;
         if(isNet)
         {
            _loc1_ = new ByteArray();
            _loc2_ = MainManager.actorInfo.lastWalkPoint;
            _loc2_ = _loc2_ == null ? _target.pos : _loc2_;
            _loc1_.writeUnsignedInt(_loc2_.x);
            _loc1_.writeUnsignedInt(_loc2_.y);
            _loc1_.writeUnsignedInt(_target.x);
            _loc1_.writeUnsignedInt(_target.y);
            _loc1_.writeByte(Direction.strToIndex2(_target.direction));
            _loc1_.writeUnsignedInt(TimeIntervalManager.calculateServer());
            _loc1_.writeUnsignedInt(TimeIntervalManager.calculateServerMillisecond());
            SocketConnection.send(CommandID.STAND,_loc1_);
            MainManager.actorInfo.lastWalkPoint = new Point(_target.x,_target.y);
         }
      }
      
      override protected function renderExecute(param1:int) : void
      {
         super.renderExecute(param1);
         if(_target.hasEventListener(ActionEvent.ACTION_GOING))
         {
            _target.addDispatcher(new ActionEvent(ActionEvent.ACTION_GOING,_info));
         }
      }
   }
}

