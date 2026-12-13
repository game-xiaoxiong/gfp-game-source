package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class SnowmanInfo
   {
      
      public var snowmanId:uint;
      
      public var snowmanSchedule:uint;
      
      public var snowmanState:uint;
      
      public var snowmanTime:uint;
      
      public function SnowmanInfo(param1:IDataInput = null)
      {
         super();
         if(param1)
         {
            this.snowmanId = param1.readUnsignedInt();
            this.snowmanTime = param1.readUnsignedInt();
            this.snowmanSchedule = param1.readUnsignedInt();
            this.snowmanState = param1.readUnsignedInt();
         }
      }
   }
}

