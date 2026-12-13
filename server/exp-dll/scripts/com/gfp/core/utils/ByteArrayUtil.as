package com.gfp.core.utils
{
   import flash.utils.ByteArray;
   
   public class ByteArrayUtil
   {
      
      public function ByteArrayUtil(param1:Blocker)
      {
         super();
      }
      
      public static function clone(param1:ByteArray) : ByteArray
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeBytes(param1);
         param1.position = 0;
         _loc2_.position = 0;
         return _loc2_;
      }
      
      public static function getNickNameByteArray(param1:String) : ByteArray
      {
         return getStringByteArray(param1,16);
      }
      
      public static function getStringByteArray(param1:String, param2:uint) : ByteArray
      {
         var _loc7_:ByteArray = null;
         var _loc3_:ByteArray = new ByteArray();
         var _loc4_:int = int(param2);
         var _loc5_:int = param1.length;
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = new ByteArray();
            _loc7_.writeUTFBytes(param1.charAt(_loc6_));
            if(_loc3_.length + _loc7_.length > _loc4_)
            {
               break;
            }
            _loc3_.writeUTFBytes(param1.charAt(_loc6_));
            _loc6_++;
         }
         while(_loc3_.length < _loc4_)
         {
            _loc3_.writeByte(0);
         }
         return _loc3_;
      }
   }
}

class Blocker
{
   
   public function Blocker()
   {
      super();
   }
}
