package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.events.ServerUniqDataEvent;
   import com.gfp.core.info.ServerUniqDataInfo;
   import com.gfp.core.net.SocketConnection;
   import flash.events.EventDispatcher;
   import org.taomee.net.SocketEvent;
   
   public class ServerUniqDataManager
   {
      
      private static var _ed:EventDispatcher;
      
      public static const TYPE_ALL_DEPOT:int = 0;
      
      public static const TYPE_DAILY:int = 1;
      
      public static const TYPE_DARGON_EGG:int = 2;
      
      public static const TYPE_TREASURE_HOUSE:int = 3;
      
      public static const TYPE_SECKILL_DEPOT:int = 4;
      
      public static const TYPE_SHOP_DEPOT:int = 5;
      
      public static const TYPE_GF_CITY_CELEBRATE:int = 7;
      
      public static const FAIRY_MONSTER_POWER:int = 8;
      
      public static const TYPE_HERO_VOTE:int = 9;
      
      public static const TYPE_SOILBALL_VOTE:int = 10;
      
      public static const TYPE_TICKET_COINS:int = 11;
      
      public static const TYPE_ICE_NUM:int = 13;
      
      public static const TYPE_THREE_YEAR_CAKE:int = 16;
      
      public static const EVENT_LIU_YI_FASHION:int = 17;
      
      public function ServerUniqDataManager()
      {
         super();
      }
      
      public static function requestDateByType(param1:int) : void
      {
         SocketConnection.addCmdListener(CommandID.ACTIVITY_EXCHANGES_LIMITCOUNT,onData);
         SocketConnection.send(CommandID.ACTIVITY_EXCHANGES_LIMITCOUNT,param1);
      }
      
      private static function onData(param1:SocketEvent) : void
      {
         var _loc2_:ServerUniqDataInfo = param1.data as ServerUniqDataInfo;
         dispatchEvent(_loc2_);
      }
      
      private static function getED() : EventDispatcher
      {
         if(_ed == null)
         {
            _ed = new EventDispatcher();
         }
         return _ed;
      }
      
      public static function addListener(param1:String, param2:Function) : void
      {
         getED().addEventListener(param1,param2);
      }
      
      public static function removeListener(param1:String, param2:Function) : void
      {
         getED().removeEventListener(param1,param2);
      }
      
      public static function dispatchEvent(param1:ServerUniqDataInfo) : void
      {
         var _loc2_:String = "Server_UniqData_" + param1.type;
         if(hasListener(_loc2_))
         {
            getED().dispatchEvent(new ServerUniqDataEvent(_loc2_,param1));
         }
      }
      
      public static function hasListener(param1:String) : Boolean
      {
         return getED().hasEventListener(param1);
      }
   }
}

