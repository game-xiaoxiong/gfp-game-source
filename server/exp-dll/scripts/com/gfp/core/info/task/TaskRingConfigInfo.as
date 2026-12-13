package com.gfp.core.info.task
{
   import org.taomee.ds.HashMap;
   
   public class TaskRingConfigInfo
   {
      
      private var _dataMap:HashMap;
      
      private var _xml:XML;
      
      private var _factor:uint;
      
      public function TaskRingConfigInfo(param1:XML)
      {
         var _loc3_:XML = null;
         var _loc4_:uint = 0;
         super();
         this._factor = uint(param1.@factor);
         var _loc2_:XMLList = param1.elements("slave");
         this._dataMap = new HashMap();
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = uint(_loc3_.@group);
            this._dataMap.add(_loc4_,_loc3_);
         }
      }
      
      public function get factor() : uint
      {
         return this._factor;
      }
      
      public function getSlaveTask(param1:uint) : Array
      {
         var _loc5_:XML = null;
         var _loc6_:uint = 0;
         var _loc2_:Array = new Array();
         var _loc3_:XML = this._dataMap.getValue(param1);
         var _loc4_:XMLList = _loc3_.elements("slaveTask");
         for each(_loc5_ in _loc4_)
         {
            _loc6_ = uint(_loc5_.@taskId);
            _loc2_.push(_loc6_);
         }
         return _loc2_;
      }
   }
}

