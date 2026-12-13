package com.gfp.core.utils
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.ui.alert.TextAlert;
   
   public class WallowUtil
   {
      
      private static var ONE_HOUR_SECOND:int = 3600;
      
      public function WallowUtil()
      {
         super();
      }
      
      public static function isWallow() : Boolean
      {
         var _loc1_:int = MainManager.olToday / ONE_HOUR_SECOND;
         if(ClientConfig.clientType == ClientType.KAIXIN && ClientConfig.isAdult)
         {
            return false;
         }
         var _loc2_:int = 5;
         if(_loc1_ >= _loc2_)
         {
            return true;
         }
         return false;
      }
      
      public static function showWallowMsg(param1:String) : void
      {
         TextAlert.show(param1);
      }
      
      public static function isHalfExp() : Boolean
      {
         var _loc1_:int = MainManager.olToday / ONE_HOUR_SECOND;
         if(ClientConfig.clientType == ClientType.KAIXIN && ClientConfig.isAdult)
         {
            return false;
         }
         if(TimeUtil.isWeekend())
         {
            if(_loc1_ >= 3 && _loc1_ < 5)
            {
               return true;
            }
         }
         return false;
      }
      
      public static function isOverTime() : Boolean
      {
         return MainManager.olToday >= MainManager.battleTimeLimit;
      }
   }
}

