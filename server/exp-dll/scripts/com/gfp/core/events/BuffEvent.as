package com.gfp.core.events
{
   import flash.events.Event;
   
   public class BuffEvent extends Event
   {
      
      public static const BUFF_START:String = "buff_start";
      
      public static const BUFF_START_ON_SERVER:String = "buff_start_on_server";
      
      public static const BUFF_END:String = "buff_end";
      
      public static const BUFF_END_ON_SERVER:String = "buff_end_on_server";
      
      public static const BUFF_CHANGE:String = "buff_change";
      
      public static const BUFFS_CLEAR:String = "buffs_clear";
      
      private var _buffID:uint;
      
      public function BuffEvent(param1:String, param2:uint = 0)
      {
         super(param1);
         this._buffID = param2;
      }
      
      public function get buffID() : uint
      {
         return this._buffID;
      }
   }
}

