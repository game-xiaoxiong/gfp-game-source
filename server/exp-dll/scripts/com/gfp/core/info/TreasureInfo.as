package com.gfp.core.info
{
   public class TreasureInfo
   {
      
      public var id:int;
      
      public var boxID:int;
      
      public var subSpeed:Number;
      
      public var tollgateID:int;
      
      public var sceneID:int;
      
      public var costItem:Array;
      
      public function TreasureInfo(param1:XML)
      {
         super();
         this.id = uint(param1.@ID);
         this.boxID = uint(param1.@BoxID);
         this.subSpeed = Number(param1.@subSpeed);
         this.tollgateID = uint(param1.@TollgateID);
         this.sceneID = uint(param1.@SceneID);
         this.costItem = String(param1.@costItem).split(",");
      }
   }
}

