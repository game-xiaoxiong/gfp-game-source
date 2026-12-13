package com.gfp.core.info.item
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   
   public class RecipeInfo extends ExtraCareerInfo
   {
      
      public var productExp:uint;
      
      public var productID:uint;
      
      public var productType:uint;
      
      public var productCnt:uint;
      
      public var medicineType:uint;
      
      public function RecipeInfo(param1:XML)
      {
         var _loc5_:SingleItemInfo = null;
         super();
         id = uint(param1.@FormulationID);
         levelLimit = uint(param1.@LevelLimit);
         needLv = levelLimit;
         this.productExp = uint(param1.@AddExp);
         addExp = this.productExp;
         this.productID = uint(param1.@ProductID);
         outId = this.productID;
         useLv = ItemXMLInfo.getUserLevel(this.productID);
         this.productType = uint(param1.@ItemType);
         this.productCnt = uint(param1.@ProductCount);
         subCareerType = uint(param1.@Profession);
         energy = uint(param1.@VitalityPoint);
         this.medicineType = uint(param1.@MedicineType);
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

