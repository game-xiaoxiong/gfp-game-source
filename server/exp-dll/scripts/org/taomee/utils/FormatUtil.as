package org.taomee.utils
{
   public class FormatUtil
   {
      
      public function FormatUtil()
      {
         super();
      }
      
      public static function stopwatchFormat(param1:uint, param2:String = ":") : String
      {
         var _loc3_:int = param1 / 60;
         var _loc4_:int = param1 % 60;
         var _loc5_:String = _loc3_ < 10 ? "0" + _loc3_.toString() : _loc3_.toString();
         var _loc6_:String = _loc4_ < 10 ? "0" + _loc4_.toString() : _loc4_.toString();
         return _loc5_ + param2 + _loc6_;
      }
      
      public static function dateFormat(param1:uint, param2:String = "-") : String
      {
         var _loc3_:Date = new Date(param1 * 1000);
         return _loc3_.getFullYear().toString() + param2 + (_loc3_.getMonth() + 1).toString() + param2 + _loc3_.getDate().toString();
      }
      
      public static function timeFormatByHour(param1:uint, param2:String = ":") : String
      {
         var _loc3_:String = null;
         var _loc4_:uint = uint(param1 / 3600);
         if(_loc4_ < 10)
         {
            _loc3_ = "0" + _loc4_.toString() + param2;
         }
         else
         {
            _loc3_ = _loc4_.toString() + param2;
         }
         return _loc3_ + timeFormatByMinute(param1,param2);
      }
      
      public static function timeFormatByMinute(param1:uint, param2:String = ":") : String
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:uint = uint(param1 / 60 % 60);
         var _loc6_:uint = uint(param1 % 3600 % 60);
         if(_loc5_ < 10)
         {
            _loc3_ = "0" + _loc5_.toString() + param2;
         }
         else
         {
            _loc3_ = _loc5_.toString() + param2;
         }
         if(_loc6_ < 10)
         {
            _loc4_ = "0" + _loc6_.toString();
         }
         else
         {
            _loc4_ = _loc6_.toString();
         }
         return _loc3_ + _loc4_;
      }
   }
}

