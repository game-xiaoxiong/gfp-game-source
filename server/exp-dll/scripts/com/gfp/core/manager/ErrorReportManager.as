package com.gfp.core.manager
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.net.SocketConnection;
   import com.taomee.analytics.Analytics;
   import com.taomee.analytics.info.ErrorInfoBox;
   import com.taomee.analytics.item.ErrorItem;
   import flash.display.Stage;
   
   public class ErrorReportManager
   {
      
      public static const productID:int = 6;
      
      public static const ADDR_ERROR_RELEASE:String = "http://114.80.98.167";
      
      public function ErrorReportManager()
      {
         super();
      }
      
      public static function setup(param1:Stage) : void
      {
         Analytics.init(productID,ADDR_ERROR_RELEASE,param1,getInfo);
      }
      
      private static function getInfo(param1:ErrorItem) : ErrorInfoBox
      {
         var _loc2_:Date = new Date();
         _loc2_.setTime(TimeIntervalManager.calculateServer() * 1000);
         if(_loc2_.hours >= 0 && _loc2_.hours < 6)
         {
            return null;
         }
         var _loc3_:String = "";
         if(SocketConnection.mainSocket)
         {
            _loc3_ = "";
         }
         var _loc4_:uint = MapManager.currentMap == null ? 0 : MapManager.currentMap.info.id;
         return new ErrorInfoBox(MainManager.actorID,_loc4_,ClientConfig.numVersion(),MainManager.serverID,_loc3_,ClientConfig.getCdn(),ClientConfig.getCdnSpeed());
      }
   }
}

