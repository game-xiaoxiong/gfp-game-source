package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class WuLinMemberInfo
   {
      
      public var state:uint;
      
      public var winnerID:uint;
      
      public var userID:uint;
      
      public var creatTime:uint;
      
      public var roleType:uint;
      
      public var nick:String = "";
      
      public function WuLinMemberInfo(param1:IDataInput = null)
      {
         super();
         if(param1)
         {
            this.userID = param1.readUnsignedInt();
            this.creatTime = param1.readUnsignedInt();
            this.roleType = param1.readUnsignedInt();
            this.nick = param1.readUTFBytes(16);
         }
      }
   }
}

