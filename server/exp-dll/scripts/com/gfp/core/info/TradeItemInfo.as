package com.gfp.core.info
{
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.info.item.SingleItemInfo;
   import flash.utils.IDataInput;
   
   public class TradeItemInfo
   {
      
      public static const EQUIP:uint = 0;
      
      public static const ITEM:uint = 1;
      
      public static const MATERIAL:uint = 2;
      
      public var type:uint;
      
      public var id:uint;
      
      public var uniqueID:uint;
      
      public var price:uint;
      
      public var yp:uint;
      
      public var num:uint = 1;
      
      public var gridID:uint;
      
      public var duration:uint;
      
      public var strengthenLV:uint;
      
      public var skillID:uint;
      
      public var skillRate:uint;
      
      public var enchantedType:int;
      
      public var enchantedValue:int;
      
      public var enchantedValue2:int;
      
      public var classType:int;
      
      public var classValue:int;
      
      public var ronglianMode:int;
      
      public var tradeMode:int;
      
      public var info:*;
      
      public function TradeItemInfo(param1:IDataInput = null)
      {
         super();
      }
      
      public function readForTrade(param1:IDataInput) : void
      {
         if(param1)
         {
            this.gridID = param1.readUnsignedInt();
            this.id = param1.readUnsignedInt();
            this.uniqueID = param1.readUnsignedInt();
            this.strengthenLV = param1.readByte();
            this.skillID = param1.readUnsignedInt();
            this.skillRate = param1.readUnsignedInt();
            this.enchantedType = param1.readUnsignedInt();
            this.enchantedValue = param1.readUnsignedInt();
            this.enchantedValue2 = param1.readUnsignedInt();
            this.duration = param1.readUnsignedInt();
            this.price = param1.readUnsignedInt();
            this.yp = param1.readUnsignedInt();
            this.num = param1.readUnsignedInt();
            this.classType = param1.readUnsignedInt();
            this.classValue = param1.readUnsignedInt();
            this.ronglianMode = param1.readUnsignedInt();
            this.tradeMode = param1.readUnsignedInt();
            if(this.uniqueID != 0)
            {
               this.type = TradeItemInfo.EQUIP;
               this.info = new SingleEquipInfo();
               this.info.itemID = this.id;
               this.info.leftTime = this.uniqueID;
               this.info.duration = this.duration;
               this.info.strengthenLV = this.strengthenLV;
               this.info.skillID = this.skillID;
               this.info.skillRate = this.skillRate;
               this.info.enchantedType = this.enchantedType;
               this.info.enchantedValue = this.enchantedValue;
               this.info.enchantedValue2 = this.enchantedValue2;
               this.info.classType = this.classType;
               this.info.classValue = this.classValue;
               this.info.ronglianMode = this.ronglianMode;
               this.info.tradeMode = this.tradeMode;
            }
            else
            {
               this.type = TradeItemInfo.ITEM;
               this.info = new SingleItemInfo();
               this.info.itemID = this.id;
            }
         }
      }
      
      public function clone() : TradeItemInfo
      {
         var _loc1_:TradeItemInfo = new TradeItemInfo();
         _loc1_.type = this.type;
         _loc1_.id = this.id;
         _loc1_.uniqueID = this.uniqueID;
         _loc1_.price = this.price;
         _loc1_.yp = this.yp;
         _loc1_.num = this.num;
         _loc1_.gridID = this.gridID;
         _loc1_.duration = this.duration;
         _loc1_.strengthenLV = this.strengthenLV;
         _loc1_.skillID = this.skillID;
         _loc1_.skillRate = this.skillRate;
         _loc1_.info = this.info;
         _loc1_.enchantedType = this.enchantedType;
         _loc1_.enchantedValue = this.enchantedValue;
         _loc1_.enchantedValue2 = this.enchantedValue2;
         return _loc1_;
      }
   }
}

