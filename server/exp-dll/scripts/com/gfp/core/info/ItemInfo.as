package com.gfp.core.info
{
   import com.gfp.core.utils.ItemType;
   import flash.utils.IDataInput;
   
   public class ItemInfo
   {
      
      private var _id:uint;
      
      public var total:uint;
      
      public var leftTime:uint;
      
      public var type:uint;
      
      public function ItemInfo(param1:IDataInput = null)
      {
         super();
         if(param1)
         {
            this.id = param1.readUnsignedInt();
            this.total = param1.readUnsignedInt();
            this.leftTime = param1.readUnsignedInt();
         }
      }
      
      public function set id(param1:uint) : void
      {
         this._id = param1;
         if(this._id >= 100001 && this._id <= 101001)
         {
            this.type = ItemType.CLOTH;
         }
         else if(this._id >= 200001 && this._id <= 300000)
         {
            this.type = ItemType.DOODLE;
         }
         else if(this._id >= 300001 && this._id <= 400000)
         {
            this.type = ItemType.PET_PROPERTY;
         }
         else if(this._id >= 400001 && this._id <= 500000)
         {
            this.type = ItemType.COLLECTON;
         }
      }
      
      public function get id() : uint
      {
         return this._id;
      }
   }
}

