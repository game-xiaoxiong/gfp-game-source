package com.gfp.core.utils
{
   import flash.utils.ByteArray;
   
   public class IPAddress
   {
      
      public function IPAddress()
      {
         super();
      }
      
      public static function parseIntToIP(param1:uint) : String
      {
         var _loc2_:String = "";
         var _loc3_:ByteArray = new ByteArray();
         _loc3_.writeUnsignedInt(param1);
         _loc3_.position = 0;
         var _loc4_:int = 0;
         while(_loc4_ < 4)
         {
            _loc2_ += _loc3_.readUnsignedByte() + ".";
            _loc4_++;
         }
         return _loc2_.substr(0,_loc2_.length - 1);
      }
      
      public static function pareIPToInt(param1:String) : uint
      {
         var _loc2_:Array = param1.split(".");
         if(_loc2_.length != 4)
         {
            Logger.error(null,param1 + " bad ip address");
            return 0;
         }
         var _loc3_:ByteArray = new ByteArray();
         var _loc4_:int = 0;
         while(_loc4_ < 4)
         {
            _loc3_.writeByte(_loc2_[_loc4_]);
            _loc4_++;
         }
         _loc3_.position = 0;
         return _loc3_.readUnsignedInt();
      }
   }
}

