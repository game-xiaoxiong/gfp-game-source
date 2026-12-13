package com.gfp.core.action.normal
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.action.data.NodeInfo;
   import com.gfp.core.manager.MainManager;
   import org.taomee.motion.ActionTween;
   import org.taomee.motion.Tweenables;
   
   public class FallAction extends BaseAction
   {
      
      public function FallAction(param1:ActionInfo, param2:Boolean = true)
      {
         super(param1,param2);
      }
      
      override protected function initTween(param1:NodeInfo) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:int = 0;
         var _loc4_:ActionTween = null;
         if(Tweenables.H in param1.values)
         {
            _loc2_ = Number(param1.values[Tweenables.H]);
            _loc3_ = int(param1.duration);
            param1.duration = Math.abs(_target.h - _loc2_) / 10 * MainManager.timeRate;
            if(_target.player)
            {
               _target.player.position = param1.duration / (_loc3_ - param1.duration);
            }
            _loc4_ = new ActionTween(_target);
            _loc4_.init(Tweenables.H,_loc2_,param1.funcs[Tweenables.H],param1.duration);
            _loc4_.start();
            addTween(Tweenables.H,_loc4_);
         }
         else
         {
            isFinished = true;
         }
      }
   }
}

