package com.gfp.core.action.normal
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.data.HitEffInfo;
   import flash.geom.Point;
   
   public class DieAction extends BaseBruiseAction
   {
      
      private static const MAX:Number = 70;
      
      public function DieAction(param1:ActionInfo, param2:HitEffInfo, param3:Point = null)
      {
         super(param1,param2,0,0,param3);
         isOpenOperater = false;
      }
      
      override protected function initNodeBefore() : void
      {
         if(_offPos.x > 0 && _offPos.y > 0)
         {
            if(_offPos.x != _target.x && Math.abs(_offPos.x - _target.x) > MAX)
            {
               if(_offPos.x > _target.x)
               {
                  _offPos.x = _target.x + MAX;
               }
               else
               {
                  _offPos.x = _target.x - MAX;
               }
            }
            if(_offPos.y != _target.y && Math.abs(_offPos.y - _target.y) > MAX)
            {
               if(_offPos.y > _target.y)
               {
                  _offPos.y = _target.y + MAX;
               }
               else
               {
                  _offPos.y = _target.y - MAX;
               }
            }
         }
         super.initNodeBefore();
      }
   }
}

