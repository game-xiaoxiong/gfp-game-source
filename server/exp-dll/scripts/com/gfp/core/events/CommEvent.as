package com.gfp.core.events
{
   import flash.events.Event;
   
   public class CommEvent extends Event
   {
      
      public static const HAVE_SEND:String = "socketHasSend";
      
      private var _data:*;
      
      public function CommEvent(param1:String, param2:* = null, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         this._data = param2;
      }
      
      public function get data() : *
      {
         return this._data;
      }
   }
}

