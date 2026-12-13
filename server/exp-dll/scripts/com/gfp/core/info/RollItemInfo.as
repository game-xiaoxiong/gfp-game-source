package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class RollItemInfo
   {
      
      public var roomId:int;
      
      public var rollID:int;
      
      public var rollItemID:int;
      
      public var rollCount:int;
      
      public function RollItemInfo(param1:int, param2:IDataInput)
      {
         super();
         this.roomId = param1;
         this.rollID = param2.readUnsignedInt();
         this.rollItemID = param2.readUnsignedInt();
         this.rollCount = param2.readUnsignedInt();
      }
   }
}

