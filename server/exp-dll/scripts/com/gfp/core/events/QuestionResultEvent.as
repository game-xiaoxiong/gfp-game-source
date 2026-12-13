package com.gfp.core.events
{
   import flash.events.Event;
   
   public class QuestionResultEvent extends Event
   {
      
      public static const CHARACTER_QUESTION:String = "character_question";
      
      public var resultID:uint;
      
      public function QuestionResultEvent(param1:String, param2:uint)
      {
         super(param1,bubbles,cancelable);
         this.resultID = param2;
      }
   }
}

