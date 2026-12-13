package com.gfp.core.info
{
   public class ActivityInfo
   {
      
      private static var _instance:ActivityInfo;
      
      public var redBlueID:uint;
      
      public function ActivityInfo()
      {
         super();
      }
      
      public static function get instance() : ActivityInfo
      {
         if(_instance == null)
         {
            _instance = new ActivityInfo();
         }
         return _instance;
      }
   }
}

