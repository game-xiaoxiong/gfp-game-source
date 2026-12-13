package com.gfp.core.events
{
   import flash.events.Event;
   
   public class SkillLearnEvent extends Event
   {
      
      public static const LEARN_SKILL:String = "learn_Skill";
      
      public static const RIDE_BE_SKILL:String = "ride_be_skill";
      
      public static const UN_RIDE_BE_SKILL:String = "un_ride_be_skill";
      
      public var skillId:int;
      
      public function SkillLearnEvent(param1:String, param2:int)
      {
         super(param1);
         this.skillId = param2;
      }
   }
}

