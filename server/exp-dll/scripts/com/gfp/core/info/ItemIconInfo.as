package com.gfp.core.info
{
   public class ItemIconInfo
   {
      
      public var itemID:uint;
      
      private var _class:Class;
      
      public function ItemIconInfo()
      {
         super();
      }
      
      public function set info(param1:Class) : void
      {
         this._class = param1;
      }
      
      public function get info() : Class
      {
         return this._class;
      }
   }
}

