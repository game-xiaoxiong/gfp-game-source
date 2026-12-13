package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class TeamMemberUpdateInfo
   {
      
      public var type:uint;
      
      public var teamID:uint;
      
      public var userId:uint;
      
      public var createTime:uint;
      
      public var serverId:int;
      
      public var nickName:String;
      
      public function TeamMemberUpdateInfo(param1:IDataInput)
      {
         super();
         if(param1)
         {
            this.type = param1.readUnsignedInt();
            this.teamID = param1.readUnsignedInt();
            this.userId = param1.readUnsignedInt();
            this.createTime = param1.readUnsignedInt();
            this.serverId = param1.readUnsignedInt();
            this.nickName = param1.readUTFBytes(16);
         }
      }
   }
}

