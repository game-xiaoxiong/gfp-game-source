package com.gfp.core.info.itemsUpgrade
{
   public class ItemsUpgradeInfo
   {
      
      public var id:uint;
      
      public var sourceItems:Vector.<ItemsLineInfo>;
      
      public var materialItems:Vector.<ItemsLineInfo>;
      
      public var destItems:Vector.<ItemsLineInfo>;
      
      public function ItemsUpgradeInfo(param1:XML)
      {
         var _loc2_:XML = null;
         var _loc3_:XMLList = null;
         var _loc4_:XML = null;
         super();
         this.id = uint(param1.@ID);
         this.sourceItems = new Vector.<ItemsLineInfo>();
         this.materialItems = new Vector.<ItemsLineInfo>();
         this.destItems = new Vector.<ItemsLineInfo>();
         _loc2_ = param1.elements("SourceItems")[0];
         _loc3_ = _loc2_.elements("Item");
         for each(_loc4_ in _loc3_)
         {
            this.sourceItems.push(new ItemsLineInfo(_loc4_));
         }
         _loc2_ = param1.elements("MaterialItems")[0];
         if(_loc2_)
         {
            _loc3_ = _loc2_.elements("Item");
            for each(_loc4_ in _loc3_)
            {
               this.materialItems.push(new ItemsLineInfo(_loc4_));
            }
         }
         _loc2_ = param1.elements("DestItems")[0];
         _loc3_ = _loc2_.elements("Item");
         for each(_loc4_ in _loc3_)
         {
            this.destItems.push(new ItemsLineInfo(_loc4_));
         }
      }
   }
}

