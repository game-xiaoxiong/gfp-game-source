package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class FriendInviteReplyInfo
   {
      
      public static const REFUSE:uint = 0;
      
      public static const ACCEPT:uint = 1;
      
      public static const OFFLINE:uint = 2;
      
      public static const IN_FIGHT:uint = 3;
      
      public static const IN_TRADE:uint = 4;
      
      public static const IN_ROOKIE:uint = 5;
      
      public static const REPLAY_SUCCESS:uint = 6;
      
      public static const REFUSE_ALL_PVP:uint = 7;
      
      public static const SD:uint = 8;
      
      public static const GUARANTEE_TRADE_RESPONSE:uint = 12;
      
      public static const ESCORT_RESPONSE:uint = 12;
      
      public static const ESCORT_FIGHTED:uint = 13;
      
      public var type:uint;
      
      public var replierId:uint;
      
      public var replierLv:uint;
      
      public var replierName:String;
      
      public var replyResult:uint;
      
      public var replierServerId:uint;
      
      public var roomId:uint;
      
      public var stageId:uint;
      
      public var difficulty:uint;
      
      public function FriendInviteReplyInfo(param1:IDataInput)
      {
         super();
         this.type = param1.readUnsignedInt();
         this.replierId = param1.readUnsignedInt();
         this.replierLv = param1.readUnsignedInt();
         this.replierName = param1.readUTFBytes(16);
         this.replyResult = param1.readUnsignedInt();
         this.replierServerId = param1.readUnsignedInt();
         this.roomId = param1.readUnsignedInt();
         this.stageId = param1.readUnsignedInt();
         this.difficulty = param1.readUnsignedInt();
      }
   }
}

