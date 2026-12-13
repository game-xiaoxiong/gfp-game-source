package com.gfp.core.action.normal
{
   import com.gfp.core.CommandID;
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.action.constants.SubType;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.SummonXMLInfo;
   import com.gfp.core.events.MoveEvent;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.SummonManager;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.utils.Direction;
   import flash.geom.Point;
   import org.taomee.algo.AStar;
   import org.taomee.utils.GeomUtil;
   
   public class PosMoveAction extends BaseAction
   {
      
      private var _length:int;
      
      private var _pt:uint = 0;
      
      private var _nextNum:uint;
      
      private var _disPos:Point;
      
      private var _curPos:Point;
      
      private var _nextPos:Point;
      
      private var _paths:Array;
      
      protected var _speed:Number;
      
      private var _summonChangeRideSpeed:Number = 0;
      
      public function PosMoveAction(param1:ActionInfo, param2:Point, param3:Boolean = true)
      {
         super(param1,param3);
         _pos = param2;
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
      
      override protected function initNodeLater() : void
      {
         if(UserModel(_target).info.ridedID != 0)
         {
            this._speed = _target.speed * (2 + this._summonChangeRideSpeed / 100) / MainManager.timeRate;
         }
         else if(_info.subType == SubType.RUN)
         {
            this._speed = _target.speed * 1.6 / MainManager.timeRate;
            _target.initSmog(ClientConfig.getBuff("9025"));
            _target.showSmog();
         }
         else if(_info.subType == SubType.WALK)
         {
            this._speed = _target.speed / MainManager.timeRate;
         }
         if(Boolean(_target) && Boolean(_target.hasEventListener(MoveEvent.MOVE_START)))
         {
            _target.addDispatcher(new MoveEvent(MoveEvent.MOVE_START,_target.pos,this._paths));
         }
         this.change(-1,_pos);
      }
      
      override protected function renderExecute(param1:int) : void
      {
         _target.pos = this._curPos;
         var _loc2_:Number = Point.distance(this._curPos,this._nextPos);
         if(Point.distance(this._curPos,this._nextPos) <= this._speed / 2)
         {
            if(this._nextNum >= this._length - 1)
            {
               _isFinished = true;
               (_target as UserModel).execStandAction(false);
               return;
            }
            this.nextFun(_target);
         }
         this._curPos = this._curPos.add(this._disPos);
         if(Boolean(_target) && Boolean(_target.hasEventListener(MoveEvent.MOVE_ENTER)))
         {
            _target.addDispatcher(new MoveEvent(MoveEvent.MOVE_ENTER,_target.pos));
         }
      }
      
      override public function destroy() : void
      {
         if(_target.hasEventListener(MoveEvent.MOVE_END))
         {
            _target.addDispatcher(new MoveEvent(MoveEvent.MOVE_END,_target.pos));
         }
         _target.destroySmog();
         super.destroy();
         this._disPos = null;
         this._curPos = null;
         this._nextPos = null;
         this._paths = null;
      }
      
      public function get remains() : Array
      {
         return this._paths.slice(this._pt);
      }
      
      override public function change(param1:int = -1, param2:Point = null, param3:uint = 0, param4:int = 0) : void
      {
         this._pt = 0;
         _pos = param2;
         this.h = param3;
         this._paths = AStar.instance.find(_target.pos.clone(),_pos);
         if(this._paths == null)
         {
            if(Boolean(_target) && Boolean(_target.hasEventListener(MoveEvent.MOVE_ENTER)))
            {
               _target.addDispatcher(new MoveEvent(MoveEvent.MOVE_ENTER,_target.pos));
            }
            _isFinished = true;
            (_target as UserModel).execStandAction(false);
            return;
         }
         this._length = this._paths.length;
         if(this._length > 1)
         {
            if(isNet)
            {
               SocketConnection.send(CommandID.MOUSE_MOVE,_pos.x,_pos.y,_info.subType);
            }
            this._paths[0] = _target.pos;
            this.nextFun(_target);
         }
         else
         {
            if(Boolean(_target) && Boolean(_target.hasEventListener(MoveEvent.MOVE_ENTER)))
            {
               _target.addDispatcher(new MoveEvent(MoveEvent.MOVE_ENTER,_target.pos));
            }
            _isFinished = true;
         }
      }
      
      private function nextFun(param1:IActionSprite) : void
      {
         this._curPos = this._paths[this._pt];
         this._nextNum = this._pt + 1;
         this._nextPos = this._paths[this._nextNum];
         if(this._curPos.x < this._nextPos.x)
         {
            param1.direction = Direction.RIGHT;
         }
         else
         {
            param1.direction = Direction.LEFT;
         }
         this._disPos = GeomUtil.angleSpeed(this._nextPos,this._curPos);
         this._disPos.x *= this._speed;
         this._disPos.y *= this._speed;
         ++this._pt;
      }
   }
}

