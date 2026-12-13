package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class InformInfo
   {
      
      public var type:uint;
      
      public var userID:uint;
      
      public var createTime:uint;
      
      public var roleType:uint;
      
      public var userLv:uint;
      
      public var nick:String;
      
      public var accept:uint;
      
      public var serverID:uint;
      
      public var mapType:uint;
      
      public var mapID:uint;
      
      public var mapName:String;
      
      public function InformInfo(param1:IDataInput)
      {
         super();
         if(param1)
         {
            this.type = param1.readUnsignedInt();
            this.userID = param1.readUnsignedInt();
            this.createTime = param1.readUnsignedInt();
            this.roleType = param1.readUnsignedInt();
            this.userLv = param1.readUnsignedInt();
            this.nick = param1.readUTFBytes(16);
            this.accept = param1.readUnsignedInt();
            this.serverID = param1.readUnsignedInt();
            this.mapType = param1.readUnsignedInt();
            this.mapID = param1.readUnsignedInt();
            this.mapName = param1.readUTFBytes(64);
         }
      }
   }
}

