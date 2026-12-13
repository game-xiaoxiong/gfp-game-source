package com.gfp.core.info
{
   public class CardConfigInfo
   {
      
      public var id:int;
      
      public var categoryId:int;
      
      public var rare:int;
      
      public var getWay:String;
      
      public var costItemId:int;
      
      public function CardConfigInfo()
      {
         super();
      }
      
      public function initForXml(param1:XML) : void
      {
         this.id = param1.@id;
         this.rare = param1.@rare;
         this.getWay = param1.@getWay;
         this.costItemId = param1.@costItemId;
      }
   }
}

