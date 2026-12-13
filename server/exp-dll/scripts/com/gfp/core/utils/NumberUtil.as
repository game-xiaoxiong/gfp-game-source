package com.gfp.core.utils
{
   public class NumberUtil
   {
      
      public function NumberUtil()
      {
         super();
      }
      
      public static function randRange(param1:Number, param2:Number) : Number
      {
         return Math.floor(Math.random() * (param2 - param1 + 1)) + param1;
      }
      
      public static function tranBitToMB(param1:Number) : Number
      {
         return param1 / 1048576;
      }
      
      public static function getScaleNum(param1:int, param2:int) : Number
      {
         var _loc3_:Number = param1 / param2;
         _loc3_ = _loc3_ > 1 ? 1 : _loc3_;
         return _loc3_ < 0 ? 0 : _loc3_;
      }
      
      public static function getCompleteFlag(param1:int) : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         while(_loc3_ < param1)
         {
            _loc2_ |= 1 << _loc3_;
            _loc3_++;
         }
         return _loc2_;
      }
      
      public static function parseStrToIntArray(param1:String) : Array
      {
         var _loc2_:Array = [];
         var _loc3_:Array = param1.split("|");
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc2_.push(int(_loc3_[_loc5_]));
            _loc5_++;
         }
         return _loc2_;
      }
      
      public static function getIntDigit(param1:int) : int
      {
         var _loc2_:int = 1;
         while(param1 * 0.1 >= 1)
         {
            param1 *= 0.1;
            _loc2_++;
         }
         return _loc2_;
      }
   }
}

