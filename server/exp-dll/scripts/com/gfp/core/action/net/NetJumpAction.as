package com.gfp.core.action.net
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.BaseAction;
   import flash.geom.Point;
   
   public class NetJumpAction extends BaseAction
   {
      
      public function NetJumpAction(param1:ActionInfo, param2:Point = null)
      {
         super(param1,false);
         _pos = param2;
      }
      
      override protected function initNodeLater() : void
      {
         if(_pos)
         {
            _target.pos = pos;
         }
      }
   }
}

