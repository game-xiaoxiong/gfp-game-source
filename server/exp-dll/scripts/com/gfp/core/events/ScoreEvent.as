package com.gfp.core.events
{
   import flash.events.Event;
   
   public class ScoreEvent extends Event
   {
      
      public static const ACTVITY_SCORE:String = "activity_socre";
      
      private var _score:uint;
      
      private var _activityID:uint;
      
      public function ScoreEvent(param1:String, param2:uint = 0, param3:uint = 0)
      {
         super(param1);
         this._score = param2;
         this._activityID = param3;
      }
      
      public function get score() : uint
      {
         return this._score;
      }
      
      public function get activityID() : uint
      {
         return this._activityID;
      }
   }
}

