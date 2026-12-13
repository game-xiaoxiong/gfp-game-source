package com.gfp.core.utils
{
   import com.gfp.core.manager.UIManager;
   
   public class ActivityManagerUtil
   {
      
      public function ActivityManagerUtil()
      {
         super();
      }
      
      public static function getManagerInstance(param1:String) : *
      {
         var _loc2_:Class = UIManager.getClass("com.gfp.app.manager." + param1);
         if(Boolean(_loc2_) && Boolean(_loc2_.instance))
         {
            return _loc2_.instance;
         }
         return null;
      }
   }
}

