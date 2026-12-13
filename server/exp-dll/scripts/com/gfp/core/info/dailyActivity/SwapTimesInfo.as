package com.gfp.core.info.dailyActivity
{
   import flash.utils.IDataInput;
   
   public class SwapTimesInfo
   {
      
      public var dailyID:uint;
      
      public var limits:uint;
      
      public var times:uint;
      
      public var senconds:int;
      
      public function SwapTimesInfo(param1:IDataInput)
      {
         super();
         if(param1)
         {
            this.dailyID = param1.readUnsignedInt();
            this.limits = param1.readUnsignedInt();
            this.times = param1.readUnsignedInt();
            this.senconds = param1.readInt();
         }
      }
   }
}

