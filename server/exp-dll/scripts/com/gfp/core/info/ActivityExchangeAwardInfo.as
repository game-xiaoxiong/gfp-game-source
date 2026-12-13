package com.gfp.core.info
{
   import com.gfp.core.info.itemsUpgrade.ItemsLineInfo;
   import flash.utils.IDataInput;
   
   public class ActivityExchangeAwardInfo
   {
      
      public var id:uint;
      
      public var type:uint;
      
      public var delCnt:uint;
      
      public var addCnt:uint;
      
      public var delVec:Vector.<ItemsLineInfo>;
      
      public var addVec:Vector.<ItemsLineInfo>;
      
      public function ActivityExchangeAwardInfo(param1:IDataInput)
      {
         var _loc2_:uint = 0;
         var _loc3_:ItemsLineInfo = null;
         super();
         if(param1)
         {
            this.type = param1.readUnsignedInt();
            this.id = param1.readUnsignedInt();
            this.delCnt = param1.readUnsignedInt();
            this.addCnt = param1.readUnsignedInt();
            this.delVec = new Vector.<ItemsLineInfo>();
            _loc2_ = 0;
            while(_loc2_ < this.delCnt)
            {
               _loc3_ = new ItemsLineInfo();
               _loc3_.type = param1.readUnsignedInt();
               _loc3_.id = String(param1.readUnsignedInt());
               _loc3_.count = param1.readUnsignedInt();
               this.delVec.push(_loc3_);
               _loc2_++;
            }
            this.addVec = new Vector.<ItemsLineInfo>();
            _loc2_ = 0;
            while(_loc2_ < this.addCnt)
            {
               _loc3_ = new ItemsLineInfo();
               _loc3_.type = param1.readUnsignedInt();
               _loc3_.id = String(param1.readUnsignedInt());
               _loc3_.count = param1.readUnsignedInt();
               this.addVec.push(_loc3_);
               _loc2_++;
            }
         }
      }
   }
}

