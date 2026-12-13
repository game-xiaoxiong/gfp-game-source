package org.taomee.net
{
   import flash.utils.ByteArray;
   
   internal class RequestPacker
   {
      
      public function RequestPacker()
      {
         super();
      }
      
      internal static function createHead(param1:uint, param2:uint, param3:uint, param4:int, param5:String) : ByteArray
      {
         var _loc6_:ByteArray = new ByteArray();
         if(param5 != null && param5 != "")
         {
            _loc6_.endian = param5;
         }
         _loc6_.writeUnsignedInt(param1);
         _loc6_.writeShort(param2);
         _loc6_.writeUnsignedInt(param3);
         _loc6_.writeInt(param4);
         _loc6_.writeInt(0);
         return _loc6_;
      }
      
      internal static function createBody(param1:Array, param2:String) : ByteArray
      {
         var _loc4_:* = undefined;
         var _loc3_:ByteArray = new ByteArray();
         if(param2 != null && param2 != "")
         {
            _loc3_.endian = param2;
         }
         for each(_loc4_ in param1)
         {
            if(_loc4_ is String)
            {
               _loc3_.writeUTFBytes(_loc4_);
            }
            else if(_loc4_ is ByteArray)
            {
               _loc3_.writeBytes(_loc4_);
            }
            else
            {
               _loc3_.writeUnsignedInt(_loc4_);
            }
         }
         return _loc3_;
      }
   }
}

