package com.gfp.core.info
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.info.item.SingleItemInfo;
   import flash.utils.IDataInput;
   
   public class DailyActiveAwardInfo
   {
      
      public var type:int;
      
      public var dailyActivityId:int;
      
      public var itemCount:int;
      
      public var itemArr:Array;
      
      public var equiptCount:int;
      
      public var equiptArr:Array;
      
      public function DailyActiveAwardInfo(param1:IDataInput)
      {
         var _loc4_:SingleItemInfo = null;
         var _loc5_:SingleEquipInfo = null;
         super();
         this.type = param1.readUnsignedInt();
         this.dailyActivityId = param1.readUnsignedInt();
         this.itemCount = param1.readUnsignedInt();
         this.itemArr = new Array();
         this.equiptArr = new Array();
         var _loc2_:int = 0;
         while(_loc2_ < this.itemCount)
         {
            _loc4_ = new SingleItemInfo();
            _loc4_.itemID = param1.readUnsignedInt();
            _loc4_.itemNum = param1.readUnsignedInt();
            this.itemArr.push(_loc4_);
            _loc2_++;
         }
         this.equiptCount = param1.readUnsignedInt();
         var _loc3_:int = 0;
         while(_loc3_ < this.equiptCount)
         {
            _loc5_ = new SingleEquipInfo();
            _loc5_.itemID = param1.readUnsignedInt();
            _loc5_.leftTime = param1.readUnsignedInt();
            _loc5_.gotTimeInSecond = param1.readUnsignedInt();
            _loc5_.endTimeInSecond = param1.readUnsignedInt();
            _loc5_.duration = int(ItemXMLInfo.getDuration(_loc5_.itemID)) * 50;
            this.equiptArr.push(_loc5_);
            _loc3_++;
         }
      }
   }
}

