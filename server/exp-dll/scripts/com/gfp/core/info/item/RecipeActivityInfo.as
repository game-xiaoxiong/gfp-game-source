package com.gfp.core.info.item
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   
   public class RecipeActivityInfo extends ExtraCareerInfo
   {
      
      public var productExp:uint;
      
      public var productID:uint;
      
      public var productCnt:uint;
      
      public function RecipeActivityInfo(param1:XML)
      {
         var _loc5_:SingleItemInfo = null;
         super();
         id = uint(param1.@ID);
         levelLimit = uint(param1.@LevelLimit);
         this.productExp = uint(param1.@AddExp);
         this.productID = uint(param1.@ProductID);
         this.productCnt = uint(param1.@ProductCount);
         subCareerType = uint(param1.@Profession);
         energy = uint(param1.@VitalityPoint);
         productList = new Array();
         materialList = new Array();
         var _loc2_:int = param1.elements("Material").length();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc5_ = new SingleItemInfo();
            _loc5_.itemID = uint(param1.elements("Material")[_loc3_].@ItemID);
            _loc5_.itemNum = uint(param1.elements("Material")[_loc3_].@Cnt);
            materialList.push(_loc5_);
            _loc3_++;
         }
         name = ItemXMLInfo.getName(this.productID);
         var _loc4_:SingleItemInfo = new SingleItemInfo();
         _loc4_.itemID = this.productID;
         productList.push(_loc4_);
      }
   }
}

