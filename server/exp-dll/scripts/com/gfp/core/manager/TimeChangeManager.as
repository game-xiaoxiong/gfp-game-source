package com.gfp.core.manager
{
   import com.gfp.core.utils.TimeUtil;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.setInterval;
   
   public class TimeChangeManager extends EventDispatcher
   {
      
      private static var _instance:TimeChangeManager;
      
      public static const MINUTE_CHANGE:String = "minute_change";
      
      public static const HOUR_CHANGE:String = "hour_change";
      
      private var _minute:int;
      
      private var _hour:int;
      
      public function TimeChangeManager(param1:Helper)
      {
         super();
         if(param1 == null)
         {
            throw new Error("使用TimeChangeManager.getInstance()");
         }
         var _loc2_:Date = this.getDate();
         this._minute = _loc2_.minutes;
         this._hour = _loc2_.hours;
         setInterval(this.running,1000);
      }
      
      public static function getInstance() : TimeChangeManager
      {
         return _instance = _instance || new TimeChangeManager(new Helper());
      }
      
      private function running() : void
      {
         var _loc1_:Date = this.getDate();
         if(this._minute != _loc1_.minutes)
         {
            this._minute = _loc1_.minutes;
            dispatchEvent(new Event(MINUTE_CHANGE));
         }
         if(this._hour != _loc1_.hours)
         {
            this._hour = _loc1_.hours;
            dispatchEvent(new Event(HOUR_CHANGE));
         }
      }
      
      public function getDate() : Date
      {
         return TimeUtil.getSeverDateObject();
      }
   }
}

class Helper
{
   
   public function Helper()
   {
      super();
   }
}
