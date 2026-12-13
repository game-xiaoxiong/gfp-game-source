package com.gfp.core.info
{
   import com.gfp.core.info.item.SingleItemInfo;
   import flash.utils.IDataInput;
   
   public class EquipDecomposeInfo
   {
      
      public var onlyID:uint;
      
      public var list:Array;
      
      public function EquipDecomposeInfo(param1:IDataInput)
      {
         super();
         this.onlyID = param1.readUnsignedInt();
         var _loc2_:int = int(param1.readUnsignedInt());
         this.list = new Array();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            this.list.push(new SingleItemInfo(param1));
            _loc3_++;
         }
      }
   }
}

