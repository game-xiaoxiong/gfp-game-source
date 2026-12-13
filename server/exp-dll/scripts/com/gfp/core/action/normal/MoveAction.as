package com.gfp.core.action.normal
{
   import com.gfp.core.CommandID;
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.action.constants.SubType;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.SummonXMLInfo;
   import com.gfp.core.controller.MoveControl;
   import com.gfp.core.events.MoveEvent;
   import com.gfp.core.info.ActorInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.SummonManager;
   import com.gfp.core.manager.TimeIntervalManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.net.udp.UdpConnection;
   import com.gfp.core.net.udp.UdpItemInfo;
   import com.gfp.core.utils.Direction;
   import com.gfp.core.utils.NetConstants;
   import flash.geom.Point;
   import flash.utils.ByteArray;
   import org.taomee.motion.ActionTween;
   import org.taomee.motion.Tweenables;
   
   public class MoveAction extends BaseAction
   {
      
      private var _isOut:Boolean;
      
      private var _isChangeDir:Boolean = true;
      
      private var _preMovePos:Point;
      
      protected var _speed:Number;
      
      private var _summonChangeRideSpeed:Number = 0;
      
      public function MoveAction(param1:ActionInfo, param2:uint, param3:Boolean = true)
      {
         super(param1,param3);
         _direction = param2;
         if(SummonManager.getActorSummonInfo().currentSummonInfo)
         {
            this._summonChangeRideSpeed = SummonXMLInfo.changeRideSpeed(SummonManager.getActorSummonInfo().currentSummonInfo.roleID);
         }
      }
      
      override public function destroy() : void
      {
         if(_target.hasEventListener(MoveEvent.MOVE_END))
         {
            _target.addDispatcher(new MoveEvent(MoveEvent.MOVE_END,_target.pos));
         }
         _target.destroySmog();
         this._preMovePos = null;
         super.destroy();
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
         if(_info.subType == SubType.WALK)
         {
            this._speed = _target.speed * 1;
         }
         else if(_info.subType == SubType.RUN)
         {
            this._speed = _target.speed * 1.6;
            _target.initSmog(ClientConfig.getBuff("9025"));
            _target.showSmog();
         }
         if(UserModel(_target).info.ridedID != 0)
         {
            if(!MapManager.isFightMap)
            {
               this._speed = _target.speed * 2;
            }
         }
         this.change(_direction,_pos,h,lag);
         if(Boolean(_target) && Boolean(_target.hasEventListener(MoveEvent.MOVE_START)))
         {
            _target.addDispatcher(new MoveEvent(MoveEvent.MOVE_START,_target.pos));
         }
      }
      
      override protected function renderExecute(param1:int) : void
      {
         var _loc2_:ByteArray = null;
         var _loc3_:Point = null;
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc6_:UdpItemInfo = null;
         var _loc7_:ActorInfo = null;
         if(isNet)
         {
            if(MapManager.isFightMap)
            {
               _nodeTime += param1;
               this._isOut = false;
               while(_nodeTime > NetConstants.PVP_MOVE)
               {
                  this._isOut = true;
                  _nodeTime -= NetConstants.PVP_MOVE;
               }
               if(this._isOut)
               {
                  _loc2_ = new ByteArray();
                  if(this._preMovePos == null)
                  {
                     this._preMovePos = new Point(_target.x,_target.y);
                  }
                  _loc3_ = MainManager.actorInfo.lastWalkPoint;
                  _loc3_ = _loc3_ == null ? new Point(0,0) : _loc3_;
                  _loc2_.writeUnsignedInt(_loc3_.x);
                  _loc2_.writeUnsignedInt(_loc3_.y);
                  _loc2_.writeUnsignedInt(_target.h);
                  _loc2_.writeUnsignedInt(_target.x);
                  _loc2_.writeUnsignedInt(_target.y);
                  _loc2_.writeUnsignedInt(_target.h);
                  _loc2_.writeByte(_direction);
                  _loc2_.writeByte(_info.subType);
                  _loc4_ = TimeIntervalManager.calculateServer();
                  _loc5_ = TimeIntervalManager.calculateServerMillisecond();
                  _loc2_.writeUnsignedInt(_loc4_);
                  _loc2_.writeUnsignedInt(_loc5_);
                  _loc2_.writeUnsignedInt(_target.speed);
                  if(MoveControl.instance.sendMove(_loc2_))
                  {
                     _loc7_ = MainManager.actorInfo;
                     MainManager.actorInfo.lastWalkPoint.x = _target.x;
                     MainManager.actorInfo.lastWalkPoint.y = _target.y;
                  }
                  _loc6_ = new UdpItemInfo();
                  _loc6_.posX = _target.x;
                  _loc6_.posY = _target.y;
                  _loc6_.dir = _direction;
                  _loc6_.type = _info.subType;
                  _loc6_.posTime = _loc4_ * 1000 + _loc5_;
                  UdpConnection.send(_loc6_);
               }
               else if(this._isChangeDir)
               {
                  _nodeTime = 0;
                  this.sendStandCmd();
               }
               this._isChangeDir = false;
            }
         }
         if(_target.hasEventListener(MoveEvent.MOVE_ENTER))
         {
            _target.addDispatcher(new MoveEvent(MoveEvent.MOVE_ENTER,_target.pos));
         }
      }
      
      override public function change(param1:int = -1, param2:Point = null, param3:uint = 0, param4:int = 0) : void
      {
         var _loc5_:ActionTween = null;
         var _loc6_:int = 0;
         var _loc7_:ByteArray = null;
         if(_direction != param1)
         {
            this._isChangeDir = true;
         }
         super.change(param1,param2,param3,param4);
         if(param1 == -1)
         {
            return;
         }
         if(_direction != 2 && _direction != 3)
         {
            _target.direction = Direction.indexToStr2(_direction);
         }
         _pos = MapManager.getEndPosForAngle(_target.pos,Direction.indexToAngle(_direction));
         if(_pos)
         {
            clearTween();
            if(_info.subType == SubType.WALK)
            {
               this._speed = _target.speed;
            }
            else if(_info.subType == SubType.RUN)
            {
               this._speed = _target.speed * 1.6;
            }
            if(UserModel(_target).info.ridedID != 0)
            {
               if(!MapManager.isFightMap)
               {
                  this._speed = _target.speed * (2 + this._summonChangeRideSpeed / 100);
               }
            }
            _loc6_ = Point.distance(_target.pos,_pos) / this._speed * 1000;
            _loc5_ = new ActionTween(_target);
            _loc5_.init(Tweenables.X,_pos.x,_nodeInfo.funcs[Tweenables.X],_loc6_);
            _loc5_.start();
            addTween(Tweenables.X,_loc5_);
            _loc5_ = new ActionTween(_target);
            _loc5_.init(Tweenables.Y,_pos.y,_nodeInfo.funcs[Tweenables.Y],_loc6_);
            _loc5_.start();
            addTween(Tweenables.Y,_loc5_);
            if(isNet)
            {
               if(!MapManager.isFightMap)
               {
                  _loc7_ = new ByteArray();
                  _loc7_.writeUnsignedInt(_pos.x);
                  _loc7_.writeUnsignedInt(_pos.y);
                  _loc7_.writeByte(_direction);
                  _loc7_.writeByte(_info.subType);
                  SocketConnection.send(CommandID.MOVE,_loc7_);
               }
            }
         }
      }
      
      private function sendStandCmd() : void
      {
         var _loc1_:ByteArray = new ByteArray();
         var _loc2_:Point = MainManager.actorInfo.lastWalkPoint;
         _loc2_ = _loc2_ == null ? _target.pos : _loc2_;
         _loc1_.writeUnsignedInt(_loc2_.x);
         _loc1_.writeUnsignedInt(_loc2_.y);
         _loc1_.writeUnsignedInt(_target.x);
         _loc1_.writeUnsignedInt(_target.y);
         _loc1_.writeByte(Direction.strToIndex2(_target.direction));
         _loc1_.writeUnsignedInt(TimeIntervalManager.calculateServer());
         _loc1_.writeUnsignedInt(TimeIntervalManager.calculateServerMillisecond());
         SocketConnection.send(CommandID.STAND,_loc1_);
      }
   }
}

