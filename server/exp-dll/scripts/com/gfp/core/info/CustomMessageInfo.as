package com.gfp.core.info
{
   public class CustomMessageInfo
   {
      
      public var type:uint;
      
      public var userID:uint;
      
      public var creatTime:uint;
      
      public var roleType:uint;
      
      public var nick:String = "";
      
      public var alertDesc:String = "";
      
      public function CustomMessageInfo(param1:* = null)
      {
         super();
         if(param1)
         {
            this.userID = param1["userID"];
            this.creatTime = param1["creatTime"];
            this.roleType = param1["roleType"];
            this.nick = param1["nick"];
         }
      }
   }
}

