package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class FieldInfo
   {
      
      public var fieldID:uint;
      
      public var plantID:uint;
      
      public var uniqueID:uint;
      
      public function FieldInfo(param1:IDataInput = null)
      {
         super();
         if(param1)
         {
            this.fieldID = param1.readUnsignedInt();
            this.plantID = param1.readUnsignedInt();
            this.uniqueID = param1.readUnsignedInt();
         }
      }
   }
}

