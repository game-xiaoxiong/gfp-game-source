package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class CarnivalInfo
   {
      
      public var userId:uint;
      
      public var roleTime:uint;
      
      public var roleJob:uint;
      
      public var roleLv:uint;
      
      public var nick:String;
      
      public function CarnivalInfo(param1:IDataInput)
      {
         super();
         this.userId = param1.readUnsignedInt();
         this.roleTime = param1.readUnsignedInt();
         this.roleJob = param1.readUnsignedInt();
         this.roleLv = param1.readUnsignedInt();
         this.nick = param1.readUTFBytes(16);
      }
   }
}

