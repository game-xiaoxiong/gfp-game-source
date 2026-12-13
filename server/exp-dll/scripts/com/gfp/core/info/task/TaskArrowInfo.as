package com.gfp.core.info.task
{
   public class TaskArrowInfo
   {
      
      public static const ACCEPT:int = 0;
      
      public static const PROGRESS:int = 1;
      
      public static const COMPLETE:int = 2;
      
      public var type:int;
      
      public var taskId:int;
      
      public var proId:int;
      
      public function TaskArrowInfo()
      {
         super();
      }
   }
}

