package com.gfp.core.info
{
   import com.gfp.core.utils.TextUtil;
   import flash.utils.IDataInput;
   
   public class FriendInviteInfo
   {
      
      public static const PVE:uint = 1;
      
      public static const PVP:uint = 2;
      
      public static const GLORY_PVP:uint = 3;
      
      public static const CITY_WAR_PVP:uint = 4;
      
      public static const GROUP_QUICK_PVE:uint = 5;
      
      public static const EGOISTIC_PVP:uint = 6;
      
      public static const FIGHT_FOR_PET:uint = 7;
      
      public static const PVP_SIDE_YABIAO:uint = 8;
      
      public static const ELIMINATION_FIGHT_PVP:uint = 8;
      
      public static const VIP_FIGHT_PVP:uint = 9;
      
      public static const GUARANTEE_TRADE:uint = 11;
      
      public var type:uint;
      
      public var inviterId:uint;
      
      public var inviterLv:uint;
      
      public var inviterName:String;
      
      public var inviterServerId:uint;
      
      public var roomId:uint;
      
      public var stageId:uint;
      
      public var difficulty:uint;
      
      public function FriendInviteInfo(param1:IDataInput)
      {
         super();
         this.type = param1.readUnsignedInt();
         this.inviterId = param1.readUnsignedInt();
         this.inviterLv = param1.readUnsignedInt();
         this.inviterName = param1.readUTFBytes(16);
         this.inviterName = TextUtil.htmlEncode(this.inviterName);
         param1.readUnsignedInt();
         this.inviterServerId = param1.readUnsignedInt();
         this.roomId = param1.readUnsignedInt();
         this.stageId = param1.readUnsignedInt();
         this.difficulty = param1.readUnsignedInt();
      }
   }
}

