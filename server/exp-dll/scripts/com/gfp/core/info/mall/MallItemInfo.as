package com.gfp.core.info.mall
{
   public class MallItemInfo
   {
      
      private var _id:uint;
      
      private var _name:String;
      
      private var _count:uint;
      
      public function MallItemInfo()
      {
         super();
      }
      
      public function initInfo(param1:XML) : void
      {
         this._id = param1.@ID;
         this._name = param1.@Name;
         this._count = param1.@count;
      }
      
      public function get id() : uint
      {
         return this._id;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function get count() : uint
      {
         return this._count;
      }
   }
}

