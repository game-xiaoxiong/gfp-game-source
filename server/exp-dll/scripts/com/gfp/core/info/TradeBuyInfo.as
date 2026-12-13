package com.gfp.core.info
{
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.info.item.SingleItemInfo;
   import flash.utils.IDataInput;
   
   public class TradeBuyInfo
   {
      
      public var type:uint;
      
      public var grid:uint;
      
      public var id:uint;
      
      public var uniqueID:uint;
      
      public var num:uint;
      
      public var info:*;
      
      public function TradeBuyInfo(param1:IDataInput)
      {
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         super();
         if(param1)
         {
            this.type = param1.readUnsignedInt();
            this.grid = param1.readUnsignedInt();
            this.id = param1.readUnsignedInt();
            this.uniqueID = param1.readUnsignedInt();
            this.num = param1.readUnsignedInt();
            _loc2_ = param1.readUnsignedInt();
            _loc3_ = param1.readUnsignedInt();
            _loc4_ = param1.readUnsignedInt();
            _loc5_ = param1.readUnsignedInt();
            _loc6_ = int(param1.readUnsignedInt());
            _loc7_ = int(param1.readUnsignedInt());
            _loc8_ = int(param1.readUnsignedInt());
            _loc9_ = int(param1.readUnsignedInt());
            _loc10_ = int(param1.readUnsignedInt());
            _loc11_ = int(param1.readUnsignedInt());
            _loc12_ = int(param1.readUnsignedInt());
            if(this.type == 1)
            {
               this.info = new SingleEquipInfo();
               this.info.itemID = this.id;
               this.info.leftTime = this.uniqueID;
               this.info.duration = _loc2_;
               this.info.strengthenLV = _loc3_;
               this.info.skillID = _loc4_;
               this.info.skillRate = _loc5_;
               this.info.enchantedType = _loc6_;
               this.info.enchantedValue = _loc7_;
               this.info.enchantedValue2 = _loc8_;
               this.info.classType = _loc9_;
               this.info.classValue = _loc10_;
               this.info.ronglianMode = _loc11_;
               this.info.tradeMode = _loc12_;
            }
            else
            {
               this.info = new SingleItemInfo();
               this.info.itemID = this.id;
               this.info.itemNum = this.num;
            }
         }
      }
   }
}

