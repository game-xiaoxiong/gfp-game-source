package com.gfp.core.action.net
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.data.HitEffInfo;
   import com.gfp.core.action.normal.BaseBruiseAction;
   import flash.geom.Point;
   import org.taomee.motion.easing.Bounce;
   import org.taomee.motion.easing.Circular;
   import org.taomee.motion.easing.Elastic;
   
   public class NetFlightAction extends BaseBruiseAction
   {
      
      private static const HEIGHT_MAX:uint = 400;
      
      private var _goUpDuration:uint = 300;
      
      public function NetFlightAction(param1:ActionInfo, param2:HitEffInfo, param3:uint, param4:uint, param5:Point = null)
      {
         super(param1,param2,param3,param4 - param3,param5);
      }
      
      override protected function nextNodeInfo() : void
      {
         var _loc1_:Number = NaN;
         _nodeTime = 0;
         _nodeDuration = 0;
         _nodeInfo = _info.nodes[_nodeIndex];
         if(_nodeIndex == 0)
         {
            _nodeDuration = _nodeInfo.duration;
            this._goUpDuration = _nodeDuration;
            clearTween();
            tweenPosition(_runDuration);
            tweenGoUp(Math.min(HEIGHT_MAX,_target.h + (_target.h > 0 ? 50 : 150)),Circular.easeOut);
            _loc1_ = _target.player.scaleX > 0 ? -90 : 90;
            tweenRotation(_loc1_,Elastic.easeOut);
         }
         else if(_nodeIndex == 1)
         {
            if(Boolean(_runDuration) && _runDuration > this._goUpDuration)
            {
               _nodeDuration = _runDuration - this._goUpDuration;
            }
            else
            {
               _nodeDuration = _nodeInfo.duration;
            }
            tweenDropOut(Bounce.easeOut);
         }
         else if(_nodeIndex == 2)
         {
            if(_stiffDuration)
            {
               _nodeDuration = _stiffDuration;
            }
            else
            {
               _nodeDuration = _nodeInfo.duration;
            }
         }
         initView(_nodeInfo.viewInfo);
      }
   }
}

