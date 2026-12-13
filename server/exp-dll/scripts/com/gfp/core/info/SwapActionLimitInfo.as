package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class SwapActionLimitInfo
   {
      
      public var dailyID:uint;
      
      public var limitCount:uint;
      
      public function SwapActionLimitInfo(param1:IDataInput = null)
      {
         super();
         if(param1)
         {
            this.dailyID = param1.readUnsignedInt();
            this.limitCount = param1.readUnsignedInt();
         }
      }
   }
}

