package com.gfp.core.utils
{
   import com.gfp.core.CommandID;
   import com.gfp.core.net.SocketConnection;
   
   public class StatisticsUtil
   {
      
      public function StatisticsUtil()
      {
         super();
      }
      
      public static function sendStatistics(param1:int) : void
      {
         SocketConnection.send(CommandID.STATISTICS,param1,1,1);
      }
   }
}

