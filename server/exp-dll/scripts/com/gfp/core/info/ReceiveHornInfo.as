package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class ReceiveHornInfo
   {
      
      public var sendNickName:String;
      
      public var frontID:uint;
      
      public var messageContent:String;
      
      public var type:int;
      
      public function ReceiveHornInfo(param1:IDataInput)
      {
         super();
         if(param1)
         {
            this.type = param1.readByte();
            this.sendNickName = param1.readUTFBytes(16);
            this.frontID = param1.readUnsignedInt();
            this.messageContent = param1.readUTFBytes(75);
         }
      }
   }
}

