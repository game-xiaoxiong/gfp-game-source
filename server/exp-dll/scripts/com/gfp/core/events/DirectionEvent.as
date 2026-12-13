package com.gfp.core.events
{
   import flash.events.Event;
   
   public class DirectionEvent extends Event
   {
      
      public static const DIRECTION_CHANGE:String = "directionChange";
      
      private var _dir:String;
      
      public function DirectionEvent(param1:String, param2:String)
      {
         super(param1);
         this._dir = param2;
      }
      
      public function get direction() : String
      {
         return this._dir;
      }
   }
}

