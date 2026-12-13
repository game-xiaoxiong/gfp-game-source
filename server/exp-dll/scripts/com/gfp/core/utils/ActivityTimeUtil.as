package com.gfp.core.utils
{
   import com.gfp.core.manager.AlertManager;
   import com.gfp.core.manager.UIManager;
   
   public class ActivityTimeUtil
   {
      
      public function ActivityTimeUtil()
      {
         super();
      }
      
      public static function check(param1:uint, param2:Function = null, param3:Boolean = true, ... rest) : Boolean
      {
         var _loc6_:Boolean = false;
         var _loc5_:Class = UIManager.getClass("com.gfp.app.control.SystemTimeController");
         if(_loc5_ != null)
         {
            if(_loc5_.instance.checkSysTimeAchieve(param1))
            {
               if(param2 != null)
               {
                  param2.apply(null,rest);
               }
               _loc6_ = true;
            }
            else
            {
               if(param3)
               {
                  AlertManager.showSimpleAlarm(_loc5_.instance.getActivityOutTimeMsg(param1));
               }
               _loc6_ = false;
            }
         }
         return _loc6_;
      }
   }
}

