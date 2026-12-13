package com.gfp.core.events
{
   import com.gfp.core.info.ServerUniqDataInfo;
   import flash.events.Event;
   
   public class ServerUniqDataEvent extends Event
   {
      
      public static const EVENT_ALL_DEPOT:String = "Server_UniqData_0";
      
      public static const EVENT_DAILY:String = "Server_UniqData_1";
      
      public static const EVENT_DARGON_EGG:String = "Server_UniqData_2";
      
      public static const EVENT_TREASURE_HOUSE:String = "Server_UniqData_3";
      
      public static const EVENT_SECKILL_DEPOT:String = "Server_UniqData_4";
      
      public static const EVENT_SHOP_DEPOT:String = "Server_UniqData_5";
      
      public static const EVENT_GF_CITY_CELEBRATE:String = "Server_UniqData_7";
      
      public static const EVENT_FAIRY_MONSTER:String = "Server_UniqData_8";
      
      public static const EVENT_PRIVILEGE_VOTE:String = "Server_UniqData_9";
      
      public static const EVENT_SOILBALL_VOTE:String = "Server_UniqData_10";
      
      public static const EVENT_TICKET_COINS:String = "Server_UniqData_11";
      
      public static const EVENT_GAOCHAN_ICE:String = "Server_UniqData_13";
      
      public static const EVENT_THREE_YEAR_CAKE:String = "Server_UniqData_16";
      
      public static const EVENT_LIU_YI_FASHION:String = "Server_UniqData_17";
      
      public static const EVENT_NAME:String = "Server_UniqData_";
      
      public var serverUniqDataInfo:ServerUniqDataInfo;
      
      public function ServerUniqDataEvent(param1:String, param2:ServerUniqDataInfo, param3:Boolean = false, param4:Boolean = false)
      {
         this.serverUniqDataInfo = param2;
         super(param1,param3,param4);
      }
   }
}

