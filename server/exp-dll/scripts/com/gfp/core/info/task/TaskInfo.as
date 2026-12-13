package com.gfp.core.info.task
{
   public class TaskInfo
   {
      
      public var id:uint;
      
      public var rewardType:uint;
      
      public var status:Boolean;
      
      public var isComplete:Boolean;
      
      public var type:uint;
      
      public function TaskInfo(param1:uint)
      {
         super();
         this.id = param1;
      }
   }
}

