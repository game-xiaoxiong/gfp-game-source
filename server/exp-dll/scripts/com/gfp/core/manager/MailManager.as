package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.info.LoginMailListInfo;
   import com.gfp.core.net.SocketConnection;
   import flash.utils.IDataInput;
   import org.taomee.net.SocketEvent;
   
   public class MailManager
   {
      
      public static var mailListInfo:LoginMailListInfo;
      
      public static const TYPE_CHRISTMAS_CARD:uint = 700;
      
      public function MailManager()
      {
         super();
      }
      
      public static function loadMailList() : void
      {
         SocketConnection.addCmdListener(CommandID.MAIL_LIST,onMailListLoad);
         SocketConnection.send(CommandID.MAIL_LIST);
      }
      
      private static function onMailListLoad(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.MAIL_LIST,onMailListLoad);
         mailListInfo = new LoginMailListInfo(param1.data as IDataInput);
      }
   }
}

