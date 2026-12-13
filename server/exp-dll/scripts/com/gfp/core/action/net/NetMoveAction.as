package com.gfp.core.action.net
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.action.constants.SubType;
   import com.gfp.core.events.MoveEvent;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.utils.Direction;
   import flash.geom.Point;
   import org.taomee.motion.ActionTween;
   import org.taomee.motion.Tweenables;
   
   public class NetMoveAction extends BaseAction
   {
      
      protected var _speed:Number;
      
      public function NetMoveAction(param1:ActionInfo, param2:uint, param3:Point, param4:uint = 0, param5:uint = 0)
      {
         super(param1,false);
         _direction = param2;
         this.lag = param5;
         this.pos = param3;
         this.h = param4;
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
            this._speed = _target.speed;
         }
         else if(_info.subType == SubType.RUN)
         {
            this._speed = _target.speed * 1.6;
         }
         if(UserModel(_target).info.ridedID != 0)
         {
            this._speed = _target.speed * 2;
         }
         this.change(_direction,_pos,h,lag);
      }
      
      override public function change(param1:int = -1, param2:Point = null, param3:uint = 0, param4:int = 0) : void
      {
         var _loc5_:ActionTween = null;
         super.change(param1,param2,param3,param4);
         if(param1 == -1)
         {
            _direction = Direction.getIndex(_target.pos,_pos);
         }
         if(_direction != 2 && _direction != 3)
         {
            _target.direction = Direction.indexToStr2(_direction);
         }
         if(_pos == null)
         {
            return;
         }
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
            this._speed = _target.speed * 2;
         }
         var _loc6_:int = Point.distance(_target.pos,_pos) / this._speed * 1000;
         _loc5_ = new ActionTween(_target);
         _loc5_.init(Tweenables.X,_pos.x,_nodeInfo.funcs[Tweenables.X],_loc6_);
         _loc5_.start();
         addTween(Tweenables.X,_loc5_);
         _loc5_ = new ActionTween(_target);
         _loc5_.init(Tweenables.Y,_pos.y,_nodeInfo.funcs[Tweenables.Y],_loc6_);
         _loc5_.start();
         addTween(Tweenables.Y,_loc5_);
         if(_target.hasEventListener(MoveEvent.MOVE_START))
         {
            _target.addDispatcher(new MoveEvent(MoveEvent.MOVE_START,_target.pos));
         }
      }
      
      override public function destroy() : void
      {
         if(_target.hasEventListener(MoveEvent.MOVE_END))
         {
            _target.addDispatcher(new MoveEvent(MoveEvent.MOVE_END,_target.pos));
         }
         super.destroy();
      }
   }
}

