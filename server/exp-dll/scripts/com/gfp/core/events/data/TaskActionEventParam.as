package com.gfp.core.events.data
{
   public class TaskActionEventParam
   {
      
      public var params:Array;
      
      public function TaskActionEventParam(param1:Array)
      {
         super();
         this.params = param1;
      }
      
      public function toString() : String
      {
         if(this.params == null)
         {
            return "";
         }
         return this.params.join("_");
      }
   }
}

