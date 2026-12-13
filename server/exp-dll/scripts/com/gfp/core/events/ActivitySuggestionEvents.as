package com.gfp.core.events
{
   import flash.events.Event;
   
   public class ActivitySuggestionEvents extends Event
   {
      
      public static const MAP_COMPLETE:String = "as_map_complete";
      
      private var _data:String;
      
      public function ActivitySuggestionEvents(param1:String, param2:String)
      {
         super(param1);
         this._data = param2;
      }
      
      public function get data() : String
      {
         return this._data;
      }
   }
}

