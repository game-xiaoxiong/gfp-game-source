package com.gfp.core.utils
{
   import com.gfp.core.Constant;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.AlertManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.TasksManager;
   
   public class RoleDisplayUtil
   {
      
      public function RoleDisplayUtil()
      {
         super();
      }
      
      public static function isRoleGraduate() : Boolean
      {
         return true;
      }
      
      public static function graduateMapID() : uint
      {
         if(MainManager.roleType == Constant.ROLE_TYPE_DARGON)
         {
            if(!TasksManager.isCompleted(47))
            {
               return 31;
            }
         }
         if(MainManager.roleType == Constant.ROLE_TYPE_TIGER || MainManager.roleType == Constant.ROLE_TYPE_CAT)
         {
            if(!TasksManager.isAccepted(204) && !TasksManager.isCompleted(204))
            {
               return 65;
            }
         }
         if(MainManager.roleType == Constant.ROLE_TYPE_HORSE)
         {
            if(!TasksManager.isCompleted(301))
            {
               return 1058;
            }
         }
         return 0;
      }
      
      public static function checkRoleToMap(param1:uint) : Boolean
      {
         var _loc2_:uint = graduateMapID();
         if(_loc2_ > 0 && param1 != _loc2_)
         {
            AlertManager.showSimpleAlarm(CoreLanguageDefine.ROLEDISPLAYUTIL_CHARACTER_COLLECTION[0]);
            return false;
         }
         return true;
      }
   }
}

