package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class TitleInfo
   {
      
      public var type:uint;
      
      public var id:uint;
      
      public var creatTime:uint;
      
      public function TitleInfo(param1:IDataInput = null)
      {
         super();
         if(param1)
         {
            this.type = param1.readByte();
            this.id = param1.readUnsignedInt();
            this.creatTime = param1.readUnsignedInt();
         }
      }
   }
}

