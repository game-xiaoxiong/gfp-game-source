package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class ItemFallListInfo
   {
      
      public var list:Array = new Array();
      
      public function ItemFallListInfo(param1:IDataInput)
      {
         super();
         var _loc2_:uint = param1.readUnsignedInt();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            this.list.push(new ItemFallInfo(param1));
            _loc3_++;
         }
      }
   }
}

