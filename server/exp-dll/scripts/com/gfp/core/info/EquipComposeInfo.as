package com.gfp.core.info
{
   import com.gfp.core.config.xml.ComposeXMLInfo;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.info.item.SingleItemInfo;
   import flash.utils.IDataInput;
   
   public class EquipComposeInfo
   {
      
      public var equipInfo:SingleEquipInfo;
      
      public var itemInfo:SingleItemInfo;
      
      public var methodID:uint;
      
      public var coins:uint;
      
      public var list:Array;
      
      public var useItemID:uint;
      
      public var randomProductID:uint;
      
      public var materialEquipList:Array;
      
      public function EquipComposeInfo(param1:IDataInput)
      {
         super();
         var _loc2_:uint = param1.bytesAvailable;
         var _loc3_:uint = param1.readUnsignedByte();
         this.methodID = param1.readUnsignedInt();
         if(_loc3_ == 0)
         {
            this.equipInfo = new SingleEquipInfo();
            this.equipInfo.itemID = param1.readUnsignedInt();
            this.equipInfo.leftTime = param1.readUnsignedInt();
            this.equipInfo.duration = ItemXMLInfo.getDuration(this.equipInfo.itemID) * 50;
         }
         else if(_loc3_ == 1)
         {
            this.itemInfo = new SingleItemInfo(param1);
         }
         this.useItemID = param1.readUnsignedInt();
         this.randomProductID = param1.readUnsignedInt();
         this.materialEquipList = new Array();
         var _loc4_:uint = param1.readUnsignedInt();
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            this.materialEquipList.push(param1.readUnsignedInt());
            _loc5_++;
         }
         this.coins = ComposeXMLInfo.getCoins(this.methodID);
         this.list = ComposeXMLInfo.getMaterials(this.methodID);
      }
   }
}

