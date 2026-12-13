package com.gfp.core.action.normal
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.action.constants.SubType;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.controller.MoveControl;
   import com.gfp.core.events.MoveEvent;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.TimeIntervalManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.utils.Direction;
   import com.gfp.core.utils.NetConstants;
   import flash.geom.Point;
   import flash.utils.ByteArray;
   import org.taomee.algo.AStar;
   import org.taomee.utils.GeomUtil;
   
   public class AimMoveAction extends BaseAction
   {
      
      private const AIM_RANGE:uint = 10;
      
      private var _outTime:int;
      
      private var _isOut:Boolean;
      
      private var _preMovePos:Point;
      
      protected var _speed:Number;
      
      private var _length:int;
      
      private var _pt:uint = 0;
      
      private var _nextNum:uint;
      
      private var _disPos:Point;
      
      private var _curPos:Point;
      
      private var _nextPos:Point;
      
      private var _aimPos:Point;
      
      private var _paths:Array;
      
      public function AimMoveAction(param1:ActionInfo, param2:Point, param3:Boolean = true)
      {
         super(param1,param3);
         _pos = this._aimPos = param2;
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
         this._outTime = 0;
         if(_info.subType == SubType.WALK)
         {
            this._speed = _target.speed;
         }
         else if(_info.subType == SubType.RUN)
         {
            this._speed = _target.speed * 2;
            _target.initSmog(ClientConfig.getBuff("9025"));
            _target.showSmog();
         }
         this.start(-1,this._aimPos);
         if(_target.hasEventListener(MoveEvent.MOVE_START))
         {
            _target.addDispatcher(new MoveEvent(MoveEvent.MOVE_START,_target.pos));
         }
      }
      
      override protected function renderExecute(param1:int) : void
      {
         var _loc3_:ByteArray = null;
         var _loc4_:Point = null;
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         if(this._aimPos == null)
         {
            return;
         }
         _target.pos = _pos;
         _direction = Direction.strToIndex2(_target.direction);
         var _loc2_:Number = Point.distance(_pos,this._nextPos);
         if(_loc2_ <= this.AIM_RANGE)
         {
            if(this._nextNum >= this._length - 1)
            {
               _isFinished = true;
               return;
            }
            this.nextFun(_target);
         }
         _pos = _pos.add(this._disPos);
         if(isNet)
         {
            if(MapManager.isFightMap)
            {
               this._outTime += param1;
               this._isOut = false;
               while(this._outTime > NetConstants.PVP_MOVE)
               {
                  this._isOut = true;
                  this._outTime -= NetConstants.PVP_MOVE;
               }
               if(this._isOut)
               {
                  _loc3_ = new ByteArray();
                  if(this._preMovePos == null)
                  {
                     this._preMovePos = new Point(_target.x,_target.y);
                  }
                  _loc4_ = MainManager.actorInfo.lastWalkPoint;
                  _loc4_ = _loc4_ == null ? new Point(0,0) : _loc4_;
                  _loc3_.writeUnsignedInt(_loc4_.x);
                  _loc3_.writeUnsignedInt(_loc4_.y);
                  _loc3_.writeUnsignedInt(_target.h);
                  _loc3_.writeUnsignedInt(_target.x);
                  _loc3_.writeUnsignedInt(_target.y);
                  _loc3_.writeUnsignedInt(_target.h);
                  _loc3_.writeByte(_direction);
                  _loc3_.writeByte(_info.subType);
                  _loc5_ = TimeIntervalManager.calculateServer();
                  _loc6_ = TimeIntervalManager.calculateServerMillisecond();
                  _loc3_.writeUnsignedInt(_loc5_);
                  _loc3_.writeUnsignedInt(_loc6_);
                  _loc3_.writeUnsignedInt(_target.speed);
                  if(MoveControl.instance.sendMove(_loc3_))
                  {
                     MainManager.actorInfo.lastWalkPoint.x = _target.x;
                     MainManager.actorInfo.lastWalkPoint.y = _target.y;
                  }
               }
            }
         }
         if(_target.hasEventListener(MoveEvent.MOVE_ENTER))
         {
            _target.addDispatcher(new MoveEvent(MoveEvent.MOVE_ENTER,_target.pos));
         }
      }
      
      private function start(param1:int = -1, param2:Point = null, param3:uint = 0, param4:int = 0) : void
      {
         if(param1 != -1)
         {
            _direction = param1;
         }
         this._pt = 0;
         this._aimPos = param2;
         this.h = param3;
         this._paths = AStar.instance.find(_target.pos.clone(),this._aimPos);
         if(this._paths == null)
         {
            this._paths = new Array();
            this._paths.push(_target.pos.clone(),this._aimPos.clone());
         }
         this._length = this._paths.length;
         if(this._length > 1)
         {
            this.nextFun(_target);
         }
         else
         {
            _isFinished = true;
         }
      }
      
      private function nextFun(param1:IActionSprite) : void
      {
         _pos = this._paths[this._pt];
         this._nextNum = this._pt + 1;
         this._nextPos = this._paths[this._nextNum];
         if(_pos.x < this._nextPos.x)
         {
            param1.direction = Direction.RIGHT;
         }
         else
         {
            param1.direction = Direction.LEFT;
         }
         this._disPos = GeomUtil.angleSpeed(this._nextPos,_pos);
         this._disPos.x *= this._speed / MainManager.timeRate;
         this._disPos.y *= this._speed / MainManager.timeRate;
         ++this._pt;
      }
      
      override public function destroy() : void
      {
         if(_target.hasEventListener(MoveEvent.MOVE_END))
         {
            _target.addDispatcher(new MoveEvent(MoveEvent.MOVE_END,_target.pos));
         }
         _target.destroySmog();
         this._preMovePos = null;
         this._disPos = null;
         this._curPos = null;
         this._nextPos = null;
         this._paths = null;
         super.destroy();
      }
   }
}

