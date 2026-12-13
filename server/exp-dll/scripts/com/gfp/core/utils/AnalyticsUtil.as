package com.gfp.core.utils
{
   import com.gfp.core.config.ClientConfig;
   import com.taomee.analytics.Analytics;
   import com.taomee.analytics.item.ErrorItem;
   
   public class AnalyticsUtil
   {
      
      public function AnalyticsUtil()
      {
         super();
      }
      
      public static function submitErrorInfo(param1:ErrorItem, param2:String) : void
      {
         if(ClientConfig.clientType == ClientType.BUS || ClientConfig.clientType == ClientType.TAOMEE)
         {
            Analytics.submitErrorInfo(param1,param2);
         }
      }
   }
}

