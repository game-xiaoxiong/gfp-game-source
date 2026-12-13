package com.gfp.core.net
{
   import com.fcc.MDecrypt;
   import com.fcc.MEncrypt;
   import flash.utils.ByteArray;
   import flash.utils.Endian;
   
   public class MessageEncrypt
   {
      
      public function MessageEncrypt()
      {
         super();
      }
      
      public static function encrypt(param1:ByteArray) : ByteArray
      {
         param1.position = 0;
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.endian = Endian.LITTLE_ENDIAN;
         MEncrypt(param1,param1.length,_loc2_);
         _loc2_.endian = Endian.BIG_ENDIAN;
         _loc2_.position = 0;
         return _loc2_;
      }
      
      public static function decrypt(param1:ByteArray) : ByteArray
      {
         param1.position = 0;
         var _loc2_:ByteArray = new ByteArray();
         param1.endian = Endian.BIG_ENDIAN;
         MDecrypt(param1,param1.length,_loc2_);
         _loc2_.position = 0;
         return _loc2_;
      }
   }
}

