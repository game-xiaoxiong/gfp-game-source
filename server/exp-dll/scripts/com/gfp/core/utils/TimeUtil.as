package com.gfp.core.utils
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.manager.AlertManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.net.SocketConnection;
   import flash.utils.clearTimeout;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   
   public class TimeUtil
   {
      
      private static var _loginSecond:int;
      
      private static var _timestamp:uint;
      
      private static var milliSecond:uint;
      
      private static var prevSyncTime:uint;
      
      private static var prevSyncLocalTime:uint;
      
      private static var _illegalTimes:uint;
      
      private static var _timerId:int;
      
      public static const EAST_EIGHT_ZONE_OFFSET:int = -480;
      
      public static const ONE_MINUTE_SECONDS:int = 60;
      
      public static const ONE_HOUR_MINUTE:int = 60;
      
      public static const ONE_HOUR_SECONDS:int = 3600;
      
      private static var _severDate:Date = new Date();
      
      public static var clientSecondOffset:Number = 0;
      
      private static var _errorTimes:uint = 0;
      
      public static var timeDate:Date = new Date();
      
      public static const DAYS:Array = ["周日","周一","周二","周三","周四","周五","周六"];
      
      public function TimeUtil()
      {
         super();
      }
      
      private static function get timestamp() : int
      {
         return _timestamp + (getTimer() - prevSyncTime) * 0.001;
      }
      
      public static function setup(param1:uint) : void
      {
         _timestamp = param1;
         prevSyncTime = getTimer();
         prevSyncLocalTime = new Date().time;
         _loginSecond = prevSyncTime;
      }
      
      public static function get loginSecond() : int
      {
         return (getTimer() - _loginSecond) * 0.001;
      }
      
      public static function synTime(param1:uint, param2:uint) : void
      {
         var _loc3_:uint = uint(getTimer());
         var _loc4_:uint = new Date().time;
         if(Math.abs(param1 - timestamp) > 10 || Math.abs(Math.abs(prevSyncLocalTime - _loc4_) - Math.abs(prevSyncTime - _loc3_)) > 10000)
         {
            _errorTimes += 1;
         }
         else
         {
            _errorTimes = 0;
         }
         _timestamp = param1;
         milliSecond = param2;
         prevSyncTime = _loc3_;
         prevSyncLocalTime = _loc4_;
         if(_errorTimes > 1 && ClientConfig.isRelease())
         {
            SocketConnection.mainSocket.close();
            AlertManager.showSimpleAlarm("检测到非法程序！");
            SocketConnection.mainSocket.dispose();
         }
      }
      
      public static function getSeverDateObject() : Date
      {
         if(ClientConfig.isRelease())
         {
            _severDate.setTime(getLoginTimeInSecond() * 1000);
         }
         else
         {
            _severDate.setTime(getLoginTimeInSecond() * 1000 + clientSecondOffset);
         }
         return _severDate;
      }
      
      public static function testGetSeverDateObject() : Date
      {
         _severDate.setTime(getLoginTimeInSecond() * 1000);
         return _severDate;
      }
      
      public static function getYear() : int
      {
         var _loc1_:Date = getSeverDateObject();
         return _loc1_.getFullYear();
      }
      
      public static function getSeverMonth() : uint
      {
         var _loc1_:Date = getSeverDateObject();
         return _loc1_.getMonth() + 1;
      }
      
      public static function getSeverWeekIndex() : uint
      {
         var _loc1_:Date = getSeverDateObject();
         return _loc1_.getDay();
      }
      
      public static function isWeekEnd() : Boolean
      {
         var _loc1_:int = int(getSeverWeekIndex());
         if(_loc1_ == 0 || _loc1_ == 6)
         {
            return true;
         }
         return false;
      }
      
      public static function getSeverDayIndex() : uint
      {
         var _loc1_:Date = getSeverDateObject();
         return _loc1_.getDate();
      }
      
      public static function getSeverHours() : uint
      {
         var _loc1_:Date = getSeverDateObject();
         return _loc1_.getHours();
      }
      
      public static function getServerMinute() : uint
      {
         var _loc1_:Date = getSeverDateObject();
         return _loc1_.getMinutes();
      }
      
      public static function get severDate() : Date
      {
         return getSeverDateObject();
      }
      
      public static function getLoginTimeInSecond() : int
      {
         return int(timestamp + getTimeZoneOffsetSeconds());
      }
      
      public static function getServerSecond() : uint
      {
         return timestamp;
      }
      
      public static function getSeverMillisecond() : uint
      {
         return milliSecond + (getTimer() - prevSyncTime) % 1000;
      }
      
      public static function getMillisecondBySecond(param1:int) : Number
      {
         return param1 * 1000;
      }
      
      public static function getMillisecondByMinute(param1:int) : Number
      {
         return param1 * 60000;
      }
      
      public static function getTimeZoneOffsetSeconds() : int
      {
         var _loc3_:int = 0;
         var _loc1_:Date = new Date();
         var _loc2_:int = _loc1_.timezoneOffset;
         if(_loc2_ > EAST_EIGHT_ZONE_OFFSET)
         {
            _loc3_ = getLaterSeconds(_loc2_);
         }
         else if(_loc2_ < EAST_EIGHT_ZONE_OFFSET)
         {
            _loc3_ = getBeforeSeconds(_loc2_);
         }
         return _loc3_;
      }
      
      private static function getLaterSeconds(param1:int) : int
      {
         var _loc2_:int = Math.abs(EAST_EIGHT_ZONE_OFFSET) + param1;
         return _loc2_ * ONE_MINUTE_SECONDS;
      }
      
      private static function getBeforeSeconds(param1:int) : int
      {
         var _loc2_:int = Math.abs(EAST_EIGHT_ZONE_OFFSET) - Math.abs(param1);
         return _loc2_ * ONE_MINUTE_SECONDS;
      }
      
      private static function isEastTimeZone(param1:int) : Boolean
      {
         return param1 < 0;
      }
      
      public static function getHourMinuteTimeStr(param1:int) : String
      {
         timeDate.setTime(param1 * 1000);
         var _loc2_:int = timeDate.getHours();
         var _loc3_:int = timeDate.getMinutes();
         return getTimeText(_loc2_,_loc3_);
      }
      
      public static function isWeekend() : Boolean
      {
         if(MainManager.battleTimeLimit >= 10800)
         {
            return true;
         }
         return false;
      }
      
      private static function getTimeText(param1:int, param2:int) : String
      {
         var _loc3_:String = "";
         _loc3_ += param1 < 10 ? "0" + param1 : param1.toString();
         _loc3_ += ":";
         return _loc3_ + (param2 < 10 ? "0" + param2 : param2.toString());
      }
      
      public static function formatSeconds(param1:int, param2:Boolean = false) : String
      {
         var _loc3_:int = int(param1 / 3600);
         var _loc4_:int = param2 ? int((param1 - _loc3_ * 3600) / 60) : int(uint(param1 / 60));
         var _loc5_:int = param1 % 60;
         if(param2)
         {
            return (_loc3_ < 10 ? "0" + _loc3_ : _loc3_) + ":" + (_loc4_ < 10 ? "0" + _loc4_ : _loc4_) + ":" + (_loc5_ < 10 ? "0" + _loc5_ : _loc5_);
         }
         return (_loc4_ < 10 ? "0" + _loc4_ : _loc4_) + ":" + (_loc5_ < 10 ? "0" + _loc5_ : _loc5_);
      }
      
      public static function getBetweenTimeStr(param1:int, param2:int) : String
      {
         if(param2 < param1)
         {
            return "00:00:00";
         }
         var _loc3_:int = param2 - param1;
         var _loc4_:int = _loc3_ / ONE_HOUR_SECONDS;
         var _loc5_:int = (_loc3_ - _loc4_ * ONE_HOUR_SECONDS) / ONE_MINUTE_SECONDS;
         var _loc6_:int = _loc3_ % ONE_MINUTE_SECONDS;
         return getTimeFormatText(_loc4_,_loc5_,_loc6_);
      }
      
      private static function getTimeFormatText(param1:int, param2:int, param3:int) : String
      {
         var _loc4_:String = "";
         _loc4_ = _loc4_ + (param1 < 10 ? "0" + param1 : param1.toString());
         _loc4_ = _loc4_ + ":";
         _loc4_ = _loc4_ + (param2 < 10 ? "0" + param2 : param2.toString());
         _loc4_ = _loc4_ + ":";
         return _loc4_ + (param3 < 10 ? "0" + param3 : param3.toString());
      }
      
      public static function getPastMinute(param1:uint, param2:uint) : uint
      {
         if(param2 <= param1)
         {
            return 0;
         }
         var _loc3_:uint = param2 - param1;
         return pareSecondToMinute(_loc3_);
      }
      
      public static function getPastHours(param1:uint, param2:uint) : uint
      {
         if(param2 <= param1)
         {
            return 0;
         }
         var _loc3_:uint = param2 - param1;
         return pareSecondToHours(_loc3_);
      }
      
      private static function pareSecondToMinute(param1:uint) : int
      {
         return Math.floor(param1 / ONE_MINUTE_SECONDS);
      }
      
      private static function pareSecondToHours(param1:uint) : int
      {
         return Math.floor(param1 / ONE_HOUR_SECONDS);
      }
      
      public static function getDateString(param1:Date, param2:Boolean = false) : String
      {
         var _loc3_:String = String(param1.getFullYear());
         var _loc4_:String = String(param1.getMonth() + 1 < 10 ? "0" : "") + (param1.getMonth() + 1);
         var _loc5_:String = String(param1.getDate() < 10 ? "0" : "") + param1.getDate();
         var _loc6_:String = "";
         _loc6_ = _loc6_ + (_loc3_ + "/" + _loc4_ + "/" + _loc5_ + " ");
         _loc6_ = _loc6_ + (DAYS[param1.getDay()] + " ");
         _loc6_ = _loc6_ + ((param1.getHours() < 10 ? "0" : "") + param1.getHours());
         _loc6_ = _loc6_ + ":";
         _loc6_ = _loc6_ + ((param1.getMinutes() < 10 ? "0" : "") + param1.getMinutes());
         if(param2)
         {
            _loc6_ += ":";
            _loc6_ = _loc6_ + ((param1.getSeconds() < 10 ? "0" : "") + param1.getSeconds());
         }
         return _loc6_;
      }
      
      public static function getDateStringByNum(param1:int) : String
      {
         var _loc2_:Date = new Date();
         _loc2_.setTime(param1 * 1000);
         return getDateString(_loc2_);
      }
      
      public static function getSimpleDateString(param1:Date) : String
      {
         var _loc2_:String = String(param1.getFullYear());
         var _loc3_:String = String(param1.getMonth() + 1 < 10 ? "0" : "") + (param1.getMonth() + 1);
         var _loc4_:String = String(param1.getDate() < 10 ? "0" : "") + param1.getDate();
         var _loc5_:String = "";
         return _loc5_ + (_loc2_ + "/" + _loc3_ + "/" + _loc4_);
      }
      
      public static function getSimpleDateStringByTime(param1:uint) : String
      {
         var _loc2_:Date = new Date();
         _loc2_.setTime(param1 * 1000);
         return getSimpleDateString(_loc2_);
      }
      
      public static function timeLimit(param1:Date, param2:Date) : Boolean
      {
         var _loc3_:Date = getSeverDateObject();
         if(param1 == null && param2 == null)
         {
            return true;
         }
         if(param1 == null && param2 != null)
         {
            return param2 >= _loc3_;
         }
         if(param2 == null && param1 != null)
         {
            return param1 <= _loc3_;
         }
         if(param1 <= _loc3_ && param2 >= _loc3_)
         {
            return true;
         }
         return false;
      }
      
      public static function specificTimeLimit(param1:Date, param2:Date, param3:Date) : Boolean
      {
         if(param2 == null && param3 == null)
         {
            return true;
         }
         if(param2 == null && param3 != null)
         {
            return param3 >= param1;
         }
         if(param3 == null && param2 != null)
         {
            return param2 <= param1;
         }
         if(param2 <= param1 && param3 >= param1)
         {
            return true;
         }
         return false;
      }
      
      public static function isDateInSpecialTween(param1:Date, param2:Date, param3:Date) : int
      {
         if(param1 < param2)
         {
            return -1;
         }
         if(param1 > param3)
         {
            return 1;
         }
         return 0;
      }
      
      public static function endTimeLimit(param1:Date) : Boolean
      {
         var _loc2_:Date = null;
         if(param1 == null)
         {
            return true;
         }
         _loc2_ = getSeverDateObject();
         return _loc2_ <= param1;
      }
      
      public static function getDateDiff(param1:Date, param2:Date) : int
      {
         var _loc3_:Number = param1.valueOf();
         var _loc4_:Number = param2.valueOf();
         var _loc5_:Number = _loc4_ - _loc3_;
         return int(_loc5_ / 24 / 60 / 60 / 1000);
      }
      
      public static function getGuJiTimeStr(param1:Date) : String
      {
         var _loc2_:Date = TimeUtil.getSeverDateObject();
         if(param1.time >= _loc2_.time)
         {
            return "";
         }
         var _loc3_:Date = new Date();
         _loc3_.time = _loc2_.time - param1.time;
         var _loc4_:int = _loc3_.getUTCFullYear() - 1970;
         if(_loc4_ > 0)
         {
            return _loc4_ + "年前";
         }
         var _loc5_:int = _loc3_.getUTCMonth();
         if(_loc5_ > 0)
         {
            return _loc5_ + "月前";
         }
         var _loc6_:int = _loc3_.getUTCDate() - 1;
         if(_loc6_ > 0)
         {
            return _loc6_ + "天前";
         }
         var _loc7_:int = _loc3_.getUTCHours();
         if(_loc7_ > 0)
         {
            return _loc7_ + "小时前";
         }
         var _loc8_:int = _loc3_.getUTCMinutes();
         if(_loc8_ > 0)
         {
            return _loc8_ + "分钟前";
         }
         var _loc9_:int = _loc3_.getUTCSeconds();
         if(_loc9_ > 0)
         {
            return _loc9_ + "秒前";
         }
         return "";
      }
      
      public static function getTimeStr(param1:int) : String
      {
         if(param1 <= 0)
         {
            return "00:00:00";
         }
         var _loc2_:String = "";
         var _loc3_:int = param1 / 3600;
         if(_loc3_ < 10)
         {
            _loc2_ = "0" + _loc3_;
         }
         else
         {
            _loc2_ = _loc3_.toString();
         }
         param1 -= _loc3_ * 3600;
         var _loc4_:int = param1 / 60;
         if(_loc4_ < 10)
         {
            _loc2_ += ":0" + _loc4_;
         }
         else
         {
            _loc2_ += ":" + _loc4_;
         }
         param1 -= _loc4_ * 60;
         if(param1 < 10)
         {
            _loc2_ += ":0" + param1;
         }
         else
         {
            _loc2_ += ":" + param1;
         }
         return _loc2_;
      }
      
      public static function checkTimeCallBack(param1:Date, param2:Function, param3:Function = null) : void
      {
         if(_timerId != 0)
         {
            clearTimeout(_timerId);
         }
         var _loc4_:Date = TimeUtil.getSeverDateObject();
         var _loc5_:int = param1.time - _loc4_.time;
         if(_loc5_ > 0)
         {
            if(_loc5_ / 1000 > 4)
            {
               _timerId = setTimeout(checkTimeCallBack,_loc5_ * 0.5,param1,param2);
            }
            else if(param2 != null)
            {
               _timerId = setTimeout(param2,_loc5_);
            }
         }
         else if(param3 != null)
         {
            param3();
         }
      }
   }
}

