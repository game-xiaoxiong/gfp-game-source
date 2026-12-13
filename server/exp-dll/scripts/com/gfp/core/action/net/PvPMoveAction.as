package com.gfp.core.action.net
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.action.constants.SubType;
   import com.gfp.core.events.MoveEvent;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.utils.Direction;
   import com.gfp.core.utils.NetConstants;
   import flash.geom.Point;
   import org.taomee.motion.ActionTween;
   import org.taomee.motion.Tweenables;
   
   public class PvPMoveAction extends BaseAction
   {
      
      protected var _speed:Number;
      
      private var _moveTime:int;
      
      private var _dTime:int;
      
      public function PvPMoveAction(param1:ActionInfo, param2:uint, param3:Point, param4:uint = 0, param5:uint = 0)
      {
         super(param1,false);
         _direction = param2;
         this.lag = param5;
         _pos = param3;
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
         if(this._speed <= 0)
         {
            _isFinished = true;
         }
         this.change(_direction,_pos,h,lag);
      }
      
      override protected function renderExecute(param1:int) : void
      {
         var _loc2_:Point = null;
         this._moveTime += param1;
         if(this._moveTime >= this._dTime)
         {
            this._moveTime = 0;
            clearTween();
            _loc2_ = MapManager.getEndPosForAngle(_target.pos,Direction.indexToAngle(_direction));
            if(_loc2_ == null)
            {
               _isFinished = true;
               return;
            }
            if(MainManager.netDely < 150)
            {
               _pos = _loc2_;
            }
            this._dTime = Point.distance(_target.pos,_pos) / this._speed * 1000;
            if(this._dTime <= MainManager.timeRate)
            {
               _isFinished = true;
               return;
            }
            this.createTween();
         }
      }
      
      override public function change(param1:int = -1, param2:Point = null, param3:uint = 0, param4:int = 0) : void
      {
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
         this._moveTime = 0;
         clearTween();
         this._dTime = NetConstants.PVP_MOVE;
         this.createTween();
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
      
      private function createTween() : void
      {
         var _loc1_:ActionTween = null;
         _loc1_ = new ActionTween(_target);
         _loc1_.init(Tweenables.X,_pos.x,_nodeInfo.funcs[Tweenables.X],this._dTime);
         _loc1_.start();
         addTween(Tweenables.X,_loc1_);
         _loc1_ = new ActionTween(_target);
         _loc1_.init(Tweenables.Y,_pos.y,_nodeInfo.funcs[Tweenables.Y],this._dTime);
         _loc1_.start();
         addTween(Tweenables.Y,_loc1_);
      }
   }
}

