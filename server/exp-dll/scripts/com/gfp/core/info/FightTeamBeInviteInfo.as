package com.gfp.core.info
{
   import com.gfp.core.manager.MessageManager;
   import flash.utils.IDataInput;
   
   public class FightTeamBeInviteInfo
   {
      
      public var type:uint;
      
      public var teamID:uint;
      
      public var inviteID:uint;
      
      public var inviteNick:String;
      
      public var teamName:String;
      
      public function FightTeamBeInviteInfo(param1:IDataInput)
      {
         super();
         if(param1)
         {
            this.type = MessageManager.FIGHT_TEAM_INVITE;
            this.teamID = param1.readUnsignedInt();
            this.inviteID = param1.readUnsignedInt();
            this.inviteNick = param1.readUTFBytes(16);
            this.teamName = param1.readUTFBytes(16);
         }
      }
   }
}

