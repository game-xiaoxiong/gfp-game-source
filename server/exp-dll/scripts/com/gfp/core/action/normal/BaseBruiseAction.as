package com.gfp.core.action.normal
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.action.data.HitEffInfo;
   import com.gfp.core.action.data.NodeInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.model.ActorModel;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.player.HitPlayer;
   import flash.geom.Point;
   import org.taomee.motion.ActionTween;
   import org.taomee.motion.Tweenables;
   import org.taomee.motion.easing.Quad;
   
   public class BaseBruiseAction extends BaseAction
   {
      
      protected var _runDuration:uint;
      
      protected var _stiffDuration:uint;
      
      protected var _offPos:Point = new Point();
      
      protected var _hitEffInfo:HitEffInfo;
      
      protected var isOpenOperater:Boolean;
      
      public function BaseBruiseAction(param1:ActionInfo, param2:HitEffInfo, param3:uint, param4:uint, param5:Point = null)
      {
         super(param1,false);
         this._hitEffInfo = param2;
         this._runDuration = param3;
         this._stiffDuration = param4;
         if(param5)
         {
            this._offPos = param5;
         }
         this.isOpenOperater = true;
      }
      
      override public function destroy() : void
      {
         var _loc1_:UserModel = null;
         if(_target is ActorModel)
         {
            _loc1_ = UserModel(_target);
            if(Boolean(MapManager.mapInfo && MapManager.mapInfo.id != 1099901) && Boolean(MapManager.mapInfo.id != 1091901) && this.isOpenOperater)
            {
               MainManager.openOperate();
            }
         }
         this._hitEffInfo = null;
         this._offPos = null;
         super.destroy();
      }
      
      override protected function initNodeLater() : void
      {
         super.initNodeLater();
         if(_target is ActorModel)
         {
            if(MainManager.actorInfo.userID == ActorModel(_target).info.userID)
            {
               MainManager.closeOperate();
            }
         }
      }
      
      override protected function nextNodeInfo() : void
      {
         _nodeTime = 0;
         _nodeDuration = 0;
         _nodeInfo = _info.nodes[_nodeIndex];
         if(_nodeIndex == 0)
         {
            if(this._runDuration > 0)
            {
               _nodeDuration = this._runDuration;
            }
            else
            {
               _nodeDuration = _nodeInfo.duration;
            }
            clearTween();
            this.tweenPosition(_nodeDuration);
            this.tweenDropOut(Quad.easeIn);
         }
         else if(_nodeIndex == 1)
         {
            if(this._stiffDuration > 0)
            {
               _nodeDuration = this._stiffDuration;
            }
            else
            {
               _nodeDuration = _nodeInfo.duration;
            }
         }
         initView(_nodeInfo.viewInfo);
      }
      
      protected function tweenGoUp(param1:Number, param2:Function) : void
      {
         var _loc3_:ActionTween = new ActionTween(_target);
         _loc3_.init(Tweenables.H,param1,param2,_nodeDuration);
         _loc3_.start();
         addTween(Tweenables.H,_loc3_);
      }
      
      protected function tweenDropOut(param1:Function) : void
      {
         var _loc2_:ActionTween = null;
         if(_target.h > 0)
         {
            _loc2_ = new ActionTween(_target);
            _loc2_.init(Tweenables.H,0,param1,_nodeDuration);
            _loc2_.start();
            addTween(Tweenables.H,_loc2_);
         }
      }
      
      protected function tweenPosition(param1:uint) : void
      {
         var _loc2_:ActionTween = null;
         if(MapManager.currentMap.isBlock(this._offPos) == false)
         {
            if(this._offPos.x)
            {
               _loc2_ = new ActionTween(_target);
               _loc2_.init(Tweenables.X,this._offPos.x,null,param1);
               _loc2_.start();
               addTween(Tweenables.X,_loc2_);
            }
            if(this._offPos.y)
            {
               _loc2_ = new ActionTween(_target);
               _loc2_.init(Tweenables.Y,this._offPos.y,null,param1);
               _loc2_.start();
               addTween(Tweenables.Y,_loc2_);
            }
         }
      }
      
      protected function tweenRotation(param1:Number, param2:Function) : void
      {
         var _loc3_:ActionTween = new ActionTween(_target.player);
         _loc3_.init(Tweenables.ROTATION,param1,param2,_nodeDuration);
         _loc3_.start();
         addTween(Tweenables.ROTATION,_loc3_);
      }
      
      override protected function renderExecute(param1:int) : void
      {
         if(this._hitEffInfo)
         {
            if(this._hitEffInfo.startTime < _runTime)
            {
               HitPlayer.play(_target,this._hitEffInfo);
               this._hitEffInfo = null;
            }
         }
      }
      
      override protected function initTween(param1:NodeInfo) : void
      {
      }
   }
}

