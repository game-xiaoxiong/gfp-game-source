package com.gfp.core.action.normal
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.utils.Direction;
   import com.gfp.core.utils.NumberUtil;
   import flash.geom.Point;
   import org.taomee.motion.ActionTween;
   import org.taomee.motion.Tweenables;
   
   public class RandomWalkAction extends BaseAction
   {
      
      private var _speed:Number;
      
      private var _moveTime:int;
      
      private var _dTime:int;
      
      private var _maxWalkTime:int = 1500;
      
      private var _uniqId:int;
      
      public function RandomWalkAction(param1:ActionInfo, param2:int, param3:uint, param4:Boolean = true)
      {
         _direction = param3;
         this._uniqId = param2;
         super(param1,param4);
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
         this.randomWalk();
      }
      
      override protected function renderExecute(param1:int) : void
      {
         this._moveTime += param1;
         if(this._moveTime >= this._dTime || this._moveTime >= this._maxWalkTime)
         {
            this.randomWalk();
         }
      }
      
      private function randomWalk() : void
      {
         var _loc2_:Number = NaN;
         direction = NumberUtil.randRange(0,7);
         var _loc1_:Point = MapManager.getEndPosForAngle(_target.pos,Direction.indexToAngle(_direction));
         if(_loc1_)
         {
            clearTween();
            _loc2_ = Point.distance(_target.pos,_loc1_);
            this._speed = 80;
            _pos = _loc1_;
            if(_loc1_.x > _target.x)
            {
               _target.direction = Direction.RIGHT;
            }
            else
            {
               _target.direction = Direction.LEFT;
            }
            this._dTime = _loc2_ / this._speed * 1000;
            this.creatTween();
         }
         this._moveTime = 0;
      }
      
      private function creatTween() : void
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

