package com.gfp.core.utils
{
   import flash.events.IOErrorEvent;
   import org.taomee.stat.StatisticsManager;
   
   public class WebLogger
   {
      
      public function WebLogger()
      {
         super();
      }
      
      public static function sendLog(param1:String, param2:String, param3:int = 0, param4:String = null) : void
      {
         StatisticsManager.sendHttpStat(param1,param2,param4,param3);
      }
      
      private static function onLoadError(param1:IOErrorEvent) : void
      {
      }
   }
}

