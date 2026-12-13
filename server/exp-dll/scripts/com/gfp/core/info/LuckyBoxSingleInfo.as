package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class LuckyBoxSingleInfo
   {
      
      public var boxQuality:int;
      
      public var getFlag:Boolean;
      
      public var itemID:int;
      
      public var itemCount:int;
      
      public var isToBag:Boolean;
      
      public var duration:int;
      
      public var unique:int;
      
      public var strengthenLevel:uint;
      
      public function LuckyBoxSingleInfo(param1:IDataInput)
      {
         super();
         this.boxQuality = param1.readUnsignedShort();
         var _loc2_:int = param1.readByte();
         this.getFlag = _loc2_ == 0 ? false : true;
         this.isToBag = _loc2_ > 1 ? false : true;
         this.itemID = param1.readUnsignedInt();
         this.itemCount = param1.readUnsignedInt();
         this.duration = param1.readUnsignedInt();
         this.unique = param1.readUnsignedInt();
         this.strengthenLevel = param1.readUnsignedInt();
      }
      
      public function initTestData() : void
      {
         this.boxQuality = 1;
         this.itemID = this.randRange(1,5);
         this.itemID = this.itemID > 4 ? 100001 : this.itemID;
         this.itemID = 100001;
         this.itemCount = this.randRange(1,500);
      }
      
      public function randRange(param1:Number, param2:Number) : Number
      {
         return Math.floor(Math.random() * (param2 - param1 + 1)) + param1;
      }
   }
}

