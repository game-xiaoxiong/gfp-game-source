package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class RollInfo
   {
      
      public var roomId:int;
      
      public var count:int;
      
      public var rollItems:Array;
      
      public function RollInfo(param1:IDataInput)
      {
         super();
         this.roomId = param1.readUnsignedInt();
         this.count = param1.readUnsignedInt();
         this.rollItems = new Array();
         var _loc2_:int = 0;
         while(_loc2_ < this.count)
         {
            this.rollItems.push(new RollItemInfo(this.roomId,param1));
            _loc2_++;
         }
      }
   }
}

