package com.gfp.core.info.task
{
   public class TaskConditionListInfo
   {
      
      public var conditionList:Array = new Array();
      
      public function TaskConditionListInfo(param1:XML = null)
      {
         var _loc3_:XML = null;
         super();
         if(param1 == null)
         {
            return;
         }
         var _loc2_:XMLList = param1.elements("pro");
         for each(_loc3_ in _loc2_)
         {
            this.conditionList.push(new TaskConditionInfo(_loc3_));
         }
      }
   }
}

