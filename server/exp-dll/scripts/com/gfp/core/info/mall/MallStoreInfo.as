package com.gfp.core.info.mall
{
   public class MallStoreInfo
   {
      
      private var _storeID:uint;
      
      private var _timeLag:uint;
      
      private var _groupNum:uint;
      
      private var _price:uint;
      
      private var _vipPrice:uint;
      
      private var _salePrice:uint;
      
      public function MallStoreInfo(param1:XML)
      {
         super();
         this._storeID = param1.@StoreId;
         this._timeLag = param1.@TimeLag;
         this._groupNum = param1.@GroupNum;
         this._price = param1.@Price;
         this._vipPrice = param1.@VipPrice;
         this._salePrice = param1.@SalePrice;
      }
      
      public function get storeID() : uint
      {
         return this._storeID;
      }
      
      public function get timeLag() : uint
      {
         return this._timeLag;
      }
      
      public function get groupNum() : uint
      {
         return this._groupNum;
      }
      
      public function get price() : uint
      {
         return this._price;
      }
      
      public function get vipPrice() : uint
      {
         return this._vipPrice;
      }
      
      public function get salePrice() : uint
      {
         return this._salePrice;
      }
   }
}

