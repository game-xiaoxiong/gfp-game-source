package com.gfp.core.events
{
   import flash.events.Event;
   
   public class TaskCommonEvent extends Event
   {
      
      public static const TASK_BRUISE_LESSLIMIT:String = "bruiselessLimit";
      
      public static const TASK_FIGHTPVP_WIN:String = "fightPvpWin";
      
      public static const TASK_FIGHTPVP_PERFECT_WIN:String = "fightPvpPerfectWin";
      
      public static const TASK_PASSTIME_LESSLIMIT:String = "passtimelessLimit";
      
      public static const TASK_PVP_STATUS:String = "pvpStatus";
      
      private var _data:*;
      
      public function TaskCommonEvent(param1:String, param2:* = null)
      {
         super(param1,param2);
         this._data = param2;
      }
      
      public function get data() : *
      {
         return this._data;
      }
   }
}

