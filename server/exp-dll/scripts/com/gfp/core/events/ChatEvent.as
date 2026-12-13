package com.gfp.core.events
{
   import com.gfp.core.info.ChatInfo;
   import flash.events.Event;
   
   public class ChatEvent extends Event
   {
      
      public static const TALK:String = "talk_";
      
      public static const CHAT_COM:String = "chatCom";
      
      public static const CHAT_CHANGE:String = "chat_change";
      
      private var _info:ChatInfo;
      
      public function ChatEvent(param1:String, param2:ChatInfo = null)
      {
         super(param1,false,false);
         this._info = param2;
      }
      
      public function get info() : ChatInfo
      {
         return this._info;
      }
   }
}

