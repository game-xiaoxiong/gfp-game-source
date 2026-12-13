package com.gfp.core.utils
{
   import com.gfp.core.manager.LayerManager;
   import flash.geom.Point;
   
   public class ScreenUtil
   {
      
      public function ScreenUtil()
      {
         super();
      }
      
      public static function isPointVisible(param1:Point, param2:Point, param3:int, param4:int) : Boolean
      {
         var _loc5_:int = param1.x - param2.x;
         var _loc6_:int = param1.y - param2.y;
         if(_loc5_ < param3 || _loc6_ < param4 || _loc5_ > LayerManager.stageWidth || _loc6_ + 40 > LayerManager.stageHeight)
         {
            return false;
         }
         return true;
      }
   }
}

