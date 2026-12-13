package com.gfp.core.info.item
{
   import flash.utils.ByteArray;
   import flash.utils.IDataInput;
   
   public class MaterialsListInfo
   {
      
      private var _list:Array;
      
      public function MaterialsListInfo(param1:IDataInput = null)
      {
         var _loc3_:int = 0;
         var _loc4_:SingleItemInfo = null;
         var _loc5_:SingleItemInfo = null;
         super();
         this._list = new Array();
         if(param1 == null)
         {
            this.initTestData();
            return;
         }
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
      
      public function initTestData() : void
      {
         var _loc2_:ByteArray = null;
         var _loc1_:int = 0;
         while(_loc1_ < 10)
         {
            _loc2_ = new ByteArray();
            _loc2_.writeUnsignedInt(1400001 + _loc1_);
            _loc2_.writeUnsignedInt(5);
            _loc2_.position = 0;
            this._list.push(new SingleItemInfo(_loc2_));
            _loc1_++;
         }
      }
      
      public function get list() : Array
      {
         return this._list;
      }
   }
}

