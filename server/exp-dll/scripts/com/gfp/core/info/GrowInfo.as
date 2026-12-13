package com.gfp.core.info
{
   import flash.utils.ByteArray;
   import flash.utils.IDataInput;
   
   public class GrowInfo
   {
      
      public var exp:Number;
      
      public var expPlus:Number;
      
      public var skillPoint:uint;
      
      public var lv:uint;
      
      public var coin:uint;
      
      public var silverCoin:uint;
      
      public var bzdValue:uint;
      
      public function GrowInfo(param1:IDataInput)
      {
         var _loc2_:ByteArray = null;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         super();
         if(param1)
         {
            _loc2_ = param1 as ByteArray;
            if(_loc2_)
            {
               _loc2_.position = 0;
            }
            this.lv = param1.readUnsignedShort();
            _loc3_ = param1.readUnsignedInt();
            _loc4_ = param1.readUnsignedInt();
            this.exp = (_loc3_ << 32) + _loc4_;
            this.expPlus = param1.readUnsignedInt() / 10;
            this.skillPoint = param1.readUnsignedInt();
            this.coin = param1.readUnsignedInt();
            this.silverCoin = param1.readUnsignedInt();
            this.bzdValue = param1.readUnsignedInt();
         }
      }
   }
}

