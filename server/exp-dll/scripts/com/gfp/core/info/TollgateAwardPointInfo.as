package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class TollgateAwardPointInfo
   {
      
      public var tollgateId:int = 0;
      
      public var firstPoint:int = 0;
      
      public var secondPoint:int = 0;
      
      public var threePoing:int = 0;
      
      public function TollgateAwardPointInfo(param1:IDataInput)
      {
         super();
         if(param1 != null)
         {
            this.tollgateId = param1.readUnsignedInt();
            this.firstPoint = param1.readUnsignedInt();
            this.secondPoint = param1.readUnsignedInt();
            this.threePoing = param1.readUnsignedInt();
         }
      }
   }
}

