package com.gfp.core.events
{
   import flash.events.Event;
   
   public class InviteEvent extends Event
   {
      
      public static const AUTO_PK_INVITE:String = "auto_pk_invite";
      
      private var _data:*;
      
      public function InviteEvent(param1:String, param2:*)
      {
         super(param1);
         this._data = param2;
      }
      
      public function get data() : *
      {
         return this._data;
      }
   }
}

