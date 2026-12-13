package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class ItemBuyInfo
   {
      
      private var _restCoin:uint;
      
      private var _itemID:uint;
      
      private var _count:uint;
      
      public function ItemBuyInfo(param1:IDataInput)
      {
         super();
         this._restCoin = param1.readUnsignedInt();
         this._itemID = param1.readUnsignedInt();
         this._count = param1.readUnsignedInt();
      }
      
      public function get restCoin() : uint
      {
         return this._restCoin;
      }
      
      public function get itemID() : uint
      {
         return this._itemID;
      }
      
      public function get count() : uint
      {
         return this._count;
      }
   }
}

