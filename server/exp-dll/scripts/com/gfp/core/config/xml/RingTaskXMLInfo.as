package com.gfp.core.config.xml
{
   import com.gfp.core.info.task.TaskRingConfigInfo;
   import org.taomee.ds.HashMap;
   
   public class RingTaskXMLInfo
   {
      
      private static var _dataMap:HashMap;
      
      private static var xmlClass:Class = RingTaskXMLInfo_xmlClass;
      
      setup();
      
      public function RingTaskXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc2_:uint = 0;
         var _loc3_:XML = null;
         var _loc1_:XMLList = XML(new xmlClass()).elements("masterTask");
         _dataMap = new HashMap();
         for each(_loc3_ in _loc1_)
         {
            _dataMap.add(uint(_loc3_.@taskId),new TaskRingConfigInfo(_loc3_));
         }
      }
      
      public static function getFactor(param1:uint) : uint
      {
         var _loc2_:TaskRingConfigInfo = _dataMap.getValue(param1);
         return _loc2_.factor;
      }
      
      public static function getSlaveTask(param1:uint, param2:uint) : Array
      {
         var _loc3_:Array = new Array();
         var _loc4_:TaskRingConfigInfo = _dataMap.getValue(param1);
         if((Boolean(_loc4_)) && param2 != 0)
         {
            _loc3_ = _loc4_.getSlaveTask(param2);
         }
         return _loc3_;
      }
   }
}

