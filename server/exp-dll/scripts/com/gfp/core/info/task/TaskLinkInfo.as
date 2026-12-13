package com.gfp.core.info.task
{
   public class TaskLinkInfo
   {
      
      public var id:uint;
      
      public var taskProcess:Array;
      
      private var _taskAccept:Array;
      
      private var _taskOver:Array;
      
      public function TaskLinkInfo(param1:XML = null)
      {
         super();
         this._taskAccept = new Array();
         this._taskOver = new Array();
         if(!param1)
         {
            return;
         }
         this.id = uint(param1.@id);
         var _loc2_:String = param1.@taskProcess;
         if(_loc2_ != "")
         {
            this.taskProcess = _loc2_.split("|");
         }
         else
         {
            this.taskProcess = new Array();
         }
      }
      
      public function get accepts() : Array
      {
         return this._taskAccept;
      }
      
      public function get overs() : Array
      {
         return this._taskOver;
      }
      
      public function get process() : Array
      {
         return this.taskProcess;
      }
      
      public function addAcceptLink(param1:int) : void
      {
         this._taskAccept.push(param1);
      }
      
      public function addOverLink(param1:int) : void
      {
         this._taskOver.push(param1);
      }
   }
}

