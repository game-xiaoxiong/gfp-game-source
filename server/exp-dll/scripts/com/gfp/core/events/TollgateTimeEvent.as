package com.gfp.core.events
{
   import flash.events.Event;
   
   public class TollgateTimeEvent extends Event
   {
      
      public static const TIMER_FRAME:String = "timer_frame";
      
      public static const TIMER_START:String = "timer_start";
      
      private var _time:uint;
      
      public function TollgateTimeEvent(param1:String, param2:uint = 0)
      {
         super(param1);
         this._time = param2;
      }
      
      public function get time() : uint
      {
         return this._time;
      }
   }
}

