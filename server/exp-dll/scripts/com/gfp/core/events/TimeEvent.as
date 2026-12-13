package com.gfp.core.events
{
   import flash.events.Event;
   
   public class TimeEvent extends Event
   {
      
      public static const TIMER_EVERY_MINUTE:String = "TIMER_EVERY_MINUTE";
      
      public static const TIMER_EVERY_FIFTEEN_MINUTE:String = "TIMER_EVERY_FIFTEEN_MINUTE";
      
      public static const TIMER_EVERY_THIRTY_MINUTE:String = "TIMER_EVERY_THIRTY_MINUTE";
      
      public static const TIMER_EVERY_FORTY_FIVE_MINUTE:String = "TIMER_EVERY_FORTY_FIVE_MINUTE";
      
      public static const TIMER_EVERY_FULL_HOUR:String = "TIMER_EVERY_FULL_HOUR";
      
      private var _date:Date;
      
      public function TimeEvent(param1:String, param2:Date, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         this._date = param2;
      }
      
      public function get date() : Date
      {
         return this._date;
      }
   }
}

