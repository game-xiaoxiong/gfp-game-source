package com.gfp.core.info
{
   public class DailyTaskInfo
   {
      
      public static const STATE_QUIT:uint = 0;
      
      public static const STATE_PROCESS:uint = 1;
      
      public static const STATE_COMPLETE:uint = 2;
      
      public var taskID:uint;
      
      public var taskState:uint;
      
      public function DailyTaskInfo(param1:uint, param2:uint)
      {
         super();
         this.taskID = param1;
         this.taskState = param2;
      }
   }
}

