package org.taomee.bean
{
   import flash.events.Event;
   import flash.events.ProgressEvent;
   
   public class BeanEvent extends Event
   {
      
      public static const OPEN:String = Event.OPEN;
      
      public static const COMPLETE:String = Event.COMPLETE;
      
      public static const PROGRESS:String = ProgressEvent.PROGRESS;
      
      private var _current:int;
      
      private var _total:int;
      
      public function BeanEvent(param1:String, param2:int = 0, param3:int = 0)
      {
         super(param1);
         this._current = param2;
         this._total = param3;
      }
      
      public function get current() : int
      {
         return this._current;
      }
      
      public function get total() : int
      {
         return this._total;
      }
   }
}

