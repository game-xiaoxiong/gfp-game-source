package com.gfp.core.info
{
   public class ItemViewInfo
   {
      
      public var roleID:uint;
      
      public var resID:uint;
      
      private var _classArray:Array;
      
      public function ItemViewInfo()
      {
         super();
      }
      
      public function set info(param1:Array) : void
      {
         this._classArray = param1;
      }
      
      public function get info() : Array
      {
         return this._classArray;
      }
   }
}

