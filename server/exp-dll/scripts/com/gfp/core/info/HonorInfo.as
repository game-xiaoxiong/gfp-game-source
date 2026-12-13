package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class HonorInfo
   {
      
      public var id:uint;
      
      public var creatTime:uint;
      
      public var hasGet:Boolean;
      
      public function HonorInfo(param1:IDataInput = null)
      {
         super();
         if(param1)
         {
            this.id = param1.readUnsignedInt();
            this.creatTime = param1.readUnsignedInt();
            this.hasGet = param1.readUnsignedInt() == 1;
         }
      }
   }
}

