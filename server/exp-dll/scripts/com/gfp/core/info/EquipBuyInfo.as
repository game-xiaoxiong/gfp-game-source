package com.gfp.core.info
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import flash.utils.IDataInput;
   
   public class EquipBuyInfo
   {
      
      private var _type:uint;
      
      private var _restCoin:uint;
      
      private var _list:Array;
      
      public function EquipBuyInfo(param1:IDataInput)
      {
         var _loc3_:SingleEquipInfo = null;
         super();
         this._type = param1.readByte();
         this._restCoin = param1.readUnsignedInt();
         this._list = new Array();
         var _loc2_:uint = param1.readUnsignedInt();
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = new SingleEquipInfo();
            _loc3_.itemID = param1.readUnsignedInt();
            _loc3_.duration = ItemXMLInfo.getDuration(_loc3_.itemID) * 50;
            _loc3_.leftTime = param1.readUnsignedInt();
            this._list.push(_loc3_);
            _loc4_++;
         }
      }
      
      public function get type() : uint
      {
         return this._type;
      }
      
      public function get restCoin() : uint
      {
         return this._restCoin;
      }
      
      public function get list() : Array
      {
         return this._list;
      }
   }
}

