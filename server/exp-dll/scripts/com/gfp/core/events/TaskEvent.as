package com.gfp.core.events
{
   import flash.events.Event;
   
   public class TaskEvent extends Event
   {
      
      public static const ACCEPT:String = "accept";
      
      public static const COMPLETE:String = "complete";
      
      public static const QUIT:String = "quit";
      
      public static const OPEN:String = "open";
      
      public static const GET_PRO_STATUS:String = "getProStatus";
      
      public static const SET_PRO_STATUS:String = "setProStatus";
      
      public static const GET_PRO_STATUS_LIST:String = "getProStatusList";
      
      public static const PRO_COMPLETE:String = "proComplete";
      
      public static const PRO_CHANGE:String = "pro_change";
      
      private var _taskID:uint;
      
      private var _proID:uint;
      
      public function TaskEvent(param1:String, param2:uint, param3:uint = 0)
      {
         this._taskID = param2;
         this._proID = param3;
         super(param1);
      }
      
      public function get proID() : uint
      {
         return this._proID;
      }
      
      public function get taskID() : uint
      {
         return this._taskID;
      }
   }
}

