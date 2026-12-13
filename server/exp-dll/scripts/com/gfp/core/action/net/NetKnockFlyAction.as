package com.gfp.core.action.net
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.data.HitEffInfo;
   import com.gfp.core.action.normal.BaseBruiseAction;
   import flash.geom.Point;
   import org.taomee.motion.easing.Bounce;
   import org.taomee.motion.easing.Quad;
   
   public class NetKnockFlyAction extends BaseBruiseAction
   {
      
      public function NetKnockFlyAction(param1:ActionInfo, param2:HitEffInfo, param3:uint, param4:uint, param5:Point = null)
      {
         super(param1,param2,param3,param4,param5);
      }
      
      override protected function nextNodeInfo() : void
      {
         _nodeTime = 0;
         _nodeDuration = 0;
         _nodeInfo = _info.nodes[_nodeIndex];
         if(_nodeIndex == 0 || _nodeIndex == 1)
         {
            if(_runDuration)
            {
               _nodeDuration = _runDuration / 2;
            }
            else
            {
               _nodeDuration = _nodeInfo.duration;
            }
            if(_nodeIndex == 0)
            {
               clearTween();
               tweenPosition(_runDuration);
               tweenGoUp(100 + uint(Math.random() * 100),Quad.easeOut);
            }
            else if(_nodeIndex == 1)
            {
               tweenDropOut(Bounce.easeOut);
            }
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

