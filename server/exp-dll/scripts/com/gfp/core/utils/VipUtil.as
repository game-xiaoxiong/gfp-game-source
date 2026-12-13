package com.gfp.core.utils
{
   import com.gfp.core.manager.MainManager;
   
   public class VipUtil
   {
      
      public function VipUtil()
      {
         super();
      }
      
      public static function getVipLevel() : uint
      {
         return MainManager.actorInfo.vipLevel;
      }
      
      public static function getVipExp() : uint
      {
         return MainManager.actorInfo.vipExp;
      }
      
      public static function getLeftVipDay() : uint
      {
         return getDayGap(MainManager.actorInfo.vipDuration);
      }
      
      private static function getDayGap(param1:Number) : uint
      {
         var _loc2_:int = param1 - int(TimeUtil.getSeverDateObject().getTime() / 1000);
         var _loc3_:int = Math.round(_loc2_ / 86400);
         if(_loc3_ <= 0)
         {
            return 0;
         }
         return _loc3_;
      }
   }
}

