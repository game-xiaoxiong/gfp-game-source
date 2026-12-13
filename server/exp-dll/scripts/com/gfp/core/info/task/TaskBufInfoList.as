package com.gfp.core.info.task
{
   import flash.utils.IDataInput;
   
   public class TaskBufInfoList
   {
      
      private var _infoList:Array;
      
      public function TaskBufInfoList(param1:IDataInput)
      {
         super();
         this._infoList = new Array();
         var _loc2_:uint = param1.readUnsignedInt();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            this._infoList.push(new TaskBufInfo(param1));
            _loc3_++;
         }
      }
      
      public function get infoList() : Array
      {
         return this._infoList;
      }
   }
}

