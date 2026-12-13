package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class ItemFallInfo
   {
      
      public var onlyID:uint;
      
      public var itemID:uint;
      
      public var posX:uint;
      
      public var posY:uint;
      
      public function ItemFallInfo(param1:IDataInput)
      {
         super();
         this.onlyID = param1.readUnsignedInt();
         this.itemID = param1.readUnsignedInt();
         this.posX = param1.readUnsignedInt();
         this.posY = param1.readUnsignedInt();
      }
   }
}

