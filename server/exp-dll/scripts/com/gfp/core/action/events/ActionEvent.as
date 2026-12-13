package com.gfp.core.action.events
{
   import com.gfp.core.action.ActionInfo;
   import flash.events.Event;
   
   public class ActionEvent extends Event
   {
      
      public static const ACTION_START:String = "Action_start";
      
      public static const ACTION_GOING:String = "ACTION_GOING";
      
      public static const ACTION_SKILL:String = "actionSkill";
      
      public static const ACTION_FINISHED:String = "actionFinished";
      
      public var info:ActionInfo;
      
      public function ActionEvent(param1:String, param2:ActionInfo)
      {
         super(param1);
         this.info = param2;
      }
   }
}

