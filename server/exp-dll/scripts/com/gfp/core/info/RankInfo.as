package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class RankInfo
   {
      
      public var userID:uint;
      
      public var creatTime:uint;
      
      public var roleType:uint;
      
      public var level:uint;
      
      public var nick:String = "";
      
      public var teamID:uint;
      
      public var teamLv:uint;
      
      public var teamName:String = "";
      
      public var socre:int;
      
      public var rankIndex:uint;
      
      public function RankInfo(param1:IDataInput = null)
      {
         super();
         if(param1)
         {
            this.userID = param1.readUnsignedInt();
            this.creatTime = param1.readUnsignedInt();
            this.roleType = param1.readUnsignedInt();
            this.level = param1.readUnsignedInt();
            this.nick = param1.readUTFBytes(16);
            this.teamID = param1.readUnsignedInt();
            this.teamLv = param1.readUnsignedInt();
            this.teamName = param1.readUTFBytes(16);
            this.socre = param1.readUnsignedInt();
         }
      }
      
      public function get index() : uint
      {
         return this.rankIndex;
      }
   }
}

