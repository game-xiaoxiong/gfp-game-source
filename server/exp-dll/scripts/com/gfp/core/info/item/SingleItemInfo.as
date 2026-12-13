package com.gfp.core.info.item
{
   import flash.utils.IDataInput;
   
   public class SingleItemInfo
   {
      
      public var itemID:uint;
      
      public var itemNum:uint;
      
      public function SingleItemInfo(param1:IDataInput = null)
      {
         super();
         if(param1)
         {
            this.itemID = param1.readUnsignedInt();
            this.itemNum = param1.readUnsignedInt();
         }
      }
      
      public function clone() : SingleItemInfo
      {
         var _loc1_:SingleItemInfo = new SingleItemInfo();
         _loc1_.itemID = this.itemID;
         _loc1_.itemNum = this.itemNum;
         return _loc1_;
      }
   }
}

