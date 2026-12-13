package com.gfp.core.info
{
   public class CardCategoryInfo
   {
      
      public var id:int;
      
      public var name:String;
      
      public var swapId:int;
      
      public function CardCategoryInfo()
      {
         super();
      }
      
      public function initForXml(param1:XML) : void
      {
         this.id = param1.@id;
         this.name = param1.@name;
         this.swapId = param1.@swapId;
      }
   }
}

