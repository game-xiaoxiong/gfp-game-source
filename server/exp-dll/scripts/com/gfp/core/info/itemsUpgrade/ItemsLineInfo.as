package com.gfp.core.info.itemsUpgrade
{
   public class ItemsLineInfo
   {
      
      public var type:uint;
      
      public var id:String;
      
      public var count:uint;
      
      public var isAddToBag:Boolean = true;
      
      public function ItemsLineInfo(param1:XML = null)
      {
         super();
         if(param1)
         {
            this.type = uint(param1.@type);
            this.id = String(param1.@id);
            this.count = uint(param1.@count);
         }
      }
   }
}

