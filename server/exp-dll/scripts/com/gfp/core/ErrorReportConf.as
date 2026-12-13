package com.gfp.core
{
   public class ErrorReportConf
   {
      
      public static var ADDR_ERROR_RELEASE:String = "http://114.80.98.167";
      
      public static var ADDR_ERROR_ALPHA:String = "http://10.1.1.5";
      
      public static var productID:int = 6;
      
      public static var ERROR_IO_ONLINE:Array = ["IO_online",1,1];
      
      public static var ERROR_SSB_ONLINE:Array = ["SSB_online",2,1];
      
      public static var ERROR_IO_DIR:Array = ["IO_dir",3,1];
      
      public static var ERROR_SSB_DIR:Array = ["SSB_dir",4,1];
      
      public static var ERROR_TEST:Array = ["开发测试",255,1];
      
      public static var ERROR_ONLINE_BREAK:Array = ["断线",5,1];
      
      public static var ERROR_ID_NOT_FIND:Array = ["ID不存在",6,1];
      
      public static var ERROR_ONLINE_BUSY:Array = ["系统繁忙",7,1];
      
      public static var ERROR_ONLINE_ERROR:Array = ["系统错误",8,1];
      
      public static var ERROR_ONLINE_GET_DATA_TIMEOUT:Array = ["数据超时",9,1];
      
      public static var ERROR_IO_LOADER:Array = ["加载IO错误",10,1];
      
      public static var ERROR_BATTLE_ERROR:Array = ["对战出错",11,1];
      
      public static var ERROR_TIME_CHEAT:Array = ["加速器外挂",12,1];
      
      public static var ERROR_LOGIN_BREAK:Array = ["登入断线",13,1];
      
      public static var STATUS_LOOK_NEWS_BOOK:Array = ["察看时报统计",1,1];
      
      public static var STATUS_NET_SPEED:Array = ["加载速度统计",2,1];
      
      public static var STATUS_TIME_CHEAT:Array = ["加速器外挂",3,1];
      
      public function ErrorReportConf()
      {
         super();
      }
   }
}

