package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.config.xml.ActivityExchangeXMLInfo;
   import com.gfp.core.events.DataEvent;
   import com.gfp.core.info.dailyActivity.SwapTimesInfo;
   import com.gfp.core.net.SocketConnection;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import flash.utils.IDataInput;
   import org.taomee.ds.HashMap;
   import org.taomee.net.SocketEvent;
   
   public class ActivityExchangeTimesManager
   {
      
      private static var _dataMap:HashMap;
      
      private static var _eventDis:EventDispatcher = new EventDispatcher();
      
      private static var EVENT_GET_ACTIVITY_TIME:String = "event_get_activity_time";
      
      setup();
      
      public function ActivityExchangeTimesManager()
      {
         super();
      }
      
      private static function setup() : void
      {
         SocketConnection.addCmdListener(CommandID.SWAPACTION_TIMES,onSwapTimeEvent);
      }
      
      public static function readForLogin(param1:IDataInput) : void
      {
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         (param1 as ByteArray).position = 0;
         var _loc2_:uint = param1.readUnsignedInt();
         _dataMap = new HashMap();
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = param1.readUnsignedInt();
            _loc5_ = param1.readUnsignedInt();
            _dataMap.add(_loc4_,_loc5_);
            _loc3_++;
         }
         MainManager.actorInfo.bzdPoint = getTimes(4890);
      }
      
      public static function getTimes(param1:uint) : uint
      {
         return _dataMap.getValue(param1);
      }
      
      public static function updateTimes(param1:uint, param2:uint) : void
      {
         _dataMap.add(param1,param2);
      }
      
      public static function updataTimesByOnce(param1:uint) : void
      {
         var _loc2_:uint = 0;
         if(_dataMap.getKeys().indexOf(param1) != -1)
         {
            _loc2_ = _dataMap.getValue(param1) + 1;
            _dataMap.add(param1,_loc2_);
         }
         else
         {
            _dataMap.add(param1,1);
         }
      }
      
      public static function updataTimes(param1:uint, param2:int) : void
      {
         _dataMap.add(param1,param2);
      }
      
      public static function addEventListener(param1:int, param2:Function) : void
      {
         _eventDis.addEventListener(EVENT_GET_ACTIVITY_TIME + "_" + param1,param2);
      }
      
      public static function removeEventListener(param1:int, param2:Function) : void
      {
         _eventDis.removeEventListener(EVENT_GET_ACTIVITY_TIME + "_" + param1,param2);
      }
      
      public static function addEventListeners(param1:Array, param2:Function) : void
      {
         _eventDis.addEventListener(EVENT_GET_ACTIVITY_TIME + "_" + param1.join("_"),param2);
      }
      
      public static function removeEventListeners(param1:Array, param2:Function) : void
      {
         _eventDis.removeEventListener(EVENT_GET_ACTIVITY_TIME + "_" + param1.join("_"),param2);
      }
      
      public static function getActiviteTimeInfo(param1:int) : void
      {
         SocketConnection.send(CommandID.SWAPACTION_TIMES,param1);
      }
      
      public static function getActivitesTimeInfo(param1:Array) : void
      {
         var flag:int = 0;
         var results:Vector.<SwapTimesInfo> = null;
         var tempFun:Function = null;
         var id:int = 0;
         var ids:Array = param1;
         flag = 0;
         results = new Vector.<SwapTimesInfo>();
         tempFun = function(param1:DataEvent):void
         {
            var _loc3_:String = null;
            var _loc2_:SwapTimesInfo = param1.data as SwapTimesInfo;
            ++flag;
            results.push(_loc2_);
            removeEventListener(_loc2_.dailyID,tempFun);
            if(flag == ids.length)
            {
               _loc3_ = ids.join("_");
               _eventDis.dispatchEvent(new DataEvent(EVENT_GET_ACTIVITY_TIME + "_" + _loc3_,results));
            }
         };
         for each(id in ids)
         {
            addEventListener(id,tempFun);
            getActiviteTimeInfo(id);
         }
      }
      
      public static function getIsToTopLimit(param1:int) : Boolean
      {
         if(ActivityExchangeXMLInfo.getActivityById(param1).limit - ActivityExchangeTimesManager.getTimes(param1) <= 0)
         {
            return true;
         }
         return false;
      }
      
      public static function getUsualLeftTimes(param1:int) : int
      {
         return ActivityExchangeXMLInfo.getActivityById(param1).limit - ActivityExchangeTimesManager.getTimes(param1);
      }
      
      private static function onSwapTimeEvent(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:SwapTimesInfo = new SwapTimesInfo(_loc2_);
         _dataMap.add(_loc3_.dailyID,_loc3_.times);
         _eventDis.dispatchEvent(new DataEvent(EVENT_GET_ACTIVITY_TIME + "_" + _loc3_.dailyID,_loc3_));
      }
   }
}

