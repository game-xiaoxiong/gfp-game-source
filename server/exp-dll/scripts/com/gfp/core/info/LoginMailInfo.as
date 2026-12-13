package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class LoginMailInfo
   {
      
      public var mailID:uint;
      
      public var mailTime:uint;
      
      public var mailState:uint;
      
      public var mailTemplet:uint;
      
      public var mailType:uint;
      
      public var senderID:uint;
      
      public var senderRole:uint;
      
      public var mailTitle:String;
      
      public function LoginMailInfo(param1:IDataInput)
      {
         super();
         this.mailID = param1.readUnsignedInt();
         this.mailTime = param1.readUnsignedInt();
         this.mailState = param1.readUnsignedInt();
         this.mailTemplet = param1.readUnsignedInt();
         this.mailType = param1.readUnsignedInt();
         this.senderID = param1.readUnsignedInt();
         this.senderRole = param1.readUnsignedInt();
         this.mailTitle = param1.readUTFBytes(41);
      }
   }
}

