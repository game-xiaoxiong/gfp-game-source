package com.gfp.core.info
{
   import com.gfp.core.config.xml.RingTaskXMLInfo;
   import org.taomee.ds.HashMap;
   
   public class CurrentChainTaskInfo
   {
      
      public static const STATE_PROCESS:uint = 1;
      
      public var taskCurrentID:uint = 0;
      
      public var taskCurrentParentID:uint = 0;
      
      public var taskCurrentArray:Array = new Array();
      
      public var taskCurrentChainNum:uint = 0;
      
      private var _completeCountHash:HashMap = new HashMap();
      
      private var _groupId:int;
      
      public function CurrentChainTaskInfo()
      {
         super();
      }
      
      public function addCompleteCount(param1:uint, param2:uint) : void
      {
         this._completeCountHash.add(param1,param2);
      }
      
      public function getCompleteCount(param1:uint) : uint
      {
         return uint(this._completeCountHash.getValue(param1));
      }
      
      public function setGroupId(param1:int) : void
      {
         this._groupId = param1;
         this.initChainInfo();
      }
      
      private function initChainInfo() : void
      {
         this.taskCurrentArray = RingTaskXMLInfo.getSlaveTask(this.taskCurrentParentID,this._groupId);
      }
      
      public function get groupId() : int
      {
         return this._groupId;
      }
      
      public function destroy() : void
      {
         this.taskCurrentID = 0;
         this.taskCurrentParentID = 0;
         this.taskCurrentArray = [];
         this.taskCurrentChainNum = 0;
      }
   }
}

