package com.gfp.core.utils
{
   import com.gfp.core.events.TimeEvent;
   import flash.events.EventDispatcher;
   
   public class TimerManager extends EventDispatcher
   {
      
      private static var _instance:TimerManager;
      
      private static var minuteIndex:int;
      
      private static var date:Date = new Date();
      
      public function TimerManager()
      {
         super();
      }
      
      public static function synTime(param1:uint) : void
      {
         var _loc2_:Date = null;
         if(minuteIndex % 2 == 0)
         {
            _loc2_ = TimeUtil.getSeverDateObject();
            ed.dispatchEvent(new TimeEvent(TimeEvent.TIMER_EVERY_MINUTE,_loc2_));
            switch(_loc2_.getMinutes())
            {
               case 0:
                  ed.dispatchEvent(new TimeEvent(TimeEvent.TIMER_EVERY_FULL_HOUR,_loc2_));
                  break;
               case 15:
                  ed.dispatchEvent(new TimeEvent(TimeEvent.TIMER_EVERY_FIFTEEN_MINUTE,_loc2_));
                  break;
               case 30:
                  ed.dispatchEvent(new TimeEvent(TimeEvent.TIMER_EVERY_THIRTY_MINUTE,_loc2_));
                  break;
               case 45:
                  ed.dispatchEvent(new TimeEvent(TimeEvent.TIMER_EVERY_FORTY_FIVE_MINUTE,_loc2_));
            }
         }
         ++minuteIndex;
      }
      
      public static function get ed() : TimerManager
      {
         return instance;
      }
      
      public static function get instance() : TimerManager
      {
         if(_instance == null)
         {
            _instance = new TimerManager();
         }
         return _instance;
      }
   }
}

