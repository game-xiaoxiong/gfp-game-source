package com.gfp.core.events
{
   import flash.events.Event;
   
   public class SkillStateEvent extends Event
   {
      
      public static const CHANGE:String = "skill_state_change";
      
      public var newState:int;
      
      public var oldState:int;
      
      public var skillID:int;
      
      public function SkillStateEvent(param1:String, param2:int, param3:int, param4:int)
      {
         this.skillID = param2;
         this.oldState = param3;
         this.newState = param4;
         super(param1,false,false);
      }
   }
}

