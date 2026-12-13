package com.gfp.core.info.item
{
   import flash.utils.IDataInput;
   
   public class ItemListInfo
   {
      
      private var _list:Array;
      
      private var _capacity:uint;
      
      public function ItemListInfo(param1:IDataInput = null)
      {
         var _loc3_:int = 0;
         var _loc4_:SingleItemInfo = null;
         var _loc5_:SingleItemInfo = null;
         super();
         this._list = new Array();
         this._capacity = param1.readUnsignedInt();
         var _loc2_:int = param1.readInt();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc5_ = new SingleItemInfo(param1);
            if(_loc5_.itemNum > 0)
            {
               this._list.push(_loc5_);
            }
            _loc3_++;
         }
      }
      
      public function get list() : Array
      {
         return this._list;
      }
      
      public function get capacity() : int
      {
         return this._capacity;
      }
   }
}

