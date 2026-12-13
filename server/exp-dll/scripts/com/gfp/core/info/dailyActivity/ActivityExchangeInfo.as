package com.gfp.core.info.dailyActivity
{
   import com.gfp.core.utils.TimeUtil;
   
   public class ActivityExchangeInfo extends DailyActivityInfo
   {
      
      public var startTime:uint;
      
      public var endTime:uint;
      
      public var vip:uint;
      
      public var cdTime:uint;
      
      public var porio:int;
      
      public var restrFlag:uint;
      
      public var detailLuType:String;
      
      public var notShowAlert:Boolean;
      
      public function ActivityExchangeInfo()
      {
         super();
      }
      
      public function setStartTime(param1:String) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:Date = null;
         if(param1 != "")
         {
            _loc2_ = String(param1.split(" ")[0]).split("-");
            _loc3_ = String(param1.split(" ")[1]).split(":");
            _loc4_ = new Date(_loc2_[0],_loc2_[1] - 1,_loc2_[2],_loc3_[0],_loc3_[1],_loc3_[2]);
            this.startTime = (_loc4_.getTime() + TimeUtil.getTimeZoneOffsetSeconds()) / 1000;
         }
      }
      
      public function setEndTime(param1:String) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:Date = null;
         if(param1 != "")
         {
            _loc2_ = String(param1.split(" ")[0]).split("-");
            _loc3_ = String(param1.split(" ")[1]).split(":");
            _loc4_ = new Date(_loc2_[0],_loc2_[1] - 1,_loc2_[2],_loc3_[0],_loc3_[1],_loc3_[2]);
            this.endTime = (_loc4_.getTime() + TimeUtil.getTimeZoneOffsetSeconds()) / 1000;
         }
      }
   }
}

