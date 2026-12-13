package com.gfp.core.utils
{
   import com.gfp.core.config.ClientConfig;
   import flash.utils.getQualifiedClassName;
   
   public class Logger
   {
      
      public static var NONE:int = 1000;
      
      public static var FATAL:int = 16;
      
      public static var ERROR:int = 8;
      
      public static var DEBUG:int = 4;
      
      public static var INFO:int = 2;
      
      public static var ALL:int = 0;
      
      public static var level:int = ERROR;
      
      public function Logger()
      {
         super();
      }
      
      public static function info(param1:Object, param2:String) : void
      {
         log(INFO,param1,param2);
      }
      
      public static function debug(param1:Object, param2:String) : void
      {
         log(DEBUG,param1,param2);
      }
      
      public static function error(param1:Object, param2:String) : void
      {
         log(ERROR,param1,param2);
      }
      
      public static function fatal(param1:Object, param2:String) : void
      {
         log(FATAL,param1,param2);
      }
      
      public static function createLogMsgByArr(... rest) : String
      {
         var _loc2_:String = "";
         var _loc3_:uint = 0;
         while(_loc3_ < rest.length)
         {
            _loc2_ += rest[_loc3_] + "  ";
            _loc3_++;
         }
         return _loc2_;
      }
      
      private static function log(param1:int, param2:Object, param3:String) : void
      {
         if(ClientConfig.isRelease())
         {
            return;
         }
         var _loc4_:String = "";
         if(param2 == null)
         {
            _loc4_ = "unknow class type or static class";
         }
         else
         {
            _loc4_ = getQualifiedClassName(param2);
         }
         if(level <= param1)
         {
         }
      }
      
      private static function pad(param1:String) : String
      {
         while(param1.length < 50)
         {
            param1 += " ";
         }
         return param1;
      }
      
      private static function levelString(param1:int) : String
      {
         switch(param1)
         {
            case NONE:
               return "";
            case FATAL:
               return "FATAL";
            case ERROR:
               return "ERROR";
            case DEBUG:
               return "DEBUG";
            case INFO:
               return "INFO";
            case ALL:
               return "ALL";
            default:
               return "";
         }
      }
   }
}

