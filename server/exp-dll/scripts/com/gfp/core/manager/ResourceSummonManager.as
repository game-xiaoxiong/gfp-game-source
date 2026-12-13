package com.gfp.core.manager
{
   import com.gfp.core.config.xml.SummonXMLInfo;
   import com.gfp.core.events.DataEvent;
   import com.gfp.core.info.SummonConfigInfo;
   import com.gfp.core.info.SummonInfo;
   import com.gfp.core.utils.TimeUtil;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class ResourceSummonManager extends EventDispatcher
   {
      
      private static var _instance:ResourceSummonManager;
      
      public static const RES_SUMMON_DATA_BACK:String = "res_summon_data_back";
      
      private static const CD_CELL_1:int = 11077;
      
      private static const CD_CELL_2:int = 11081;
      
      private static const CLAIM_TIME_1:int = 11078;
      
      private static const CLAIM_TIME_2:int = 11082;
      
      private static const SHEN_SHOU_GE_DATA_LIST:Array = [CD_CELL_1,CD_CELL_2,CLAIM_TIME_1,CLAIM_TIME_2];
      
      private var _busyResSummons:Array = [];
      
      public function ResourceSummonManager()
      {
         super();
      }
      
      public static function get instance() : ResourceSummonManager
      {
         if(_instance == null)
         {
            _instance = new ResourceSummonManager();
         }
         return _instance;
      }
      
      public function getBusyResSummons() : void
      {
         ActivityExchangeTimesManager.addEventListeners(SHEN_SHOU_GE_DATA_LIST,this.resSummonRequestBack);
         ActivityExchangeTimesManager.getActivitesTimeInfo(SHEN_SHOU_GE_DATA_LIST);
      }
      
      private function resSummonRequestBack(param1:DataEvent) : void
      {
         var _loc9_:SummonInfo = null;
         var _loc10_:SummonInfo = null;
         var _loc12_:SummonInfo = null;
         var _loc13_:SummonConfigInfo = null;
         ActivityExchangeTimesManager.removeEventListeners(SHEN_SHOU_GE_DATA_LIST,this.resSummonRequestBack);
         this._busyResSummons.length = 0;
         var _loc2_:int = int(ActivityExchangeTimesManager.getTimes(CD_CELL_1));
         var _loc3_:int = int(ActivityExchangeTimesManager.getTimes(CD_CELL_2));
         var _loc4_:int = int(ActivityExchangeTimesManager.getTimes(CLAIM_TIME_1));
         var _loc5_:int = int(ActivityExchangeTimesManager.getTimes(CLAIM_TIME_2));
         var _loc6_:Number = TimeUtil.getServerSecond();
         var _loc7_:Number = _loc6_ - _loc4_;
         var _loc8_:Number = _loc6_ - _loc5_;
         var _loc11_:Array = SummonManager.getSummonListByFuncType(4);
         for each(_loc12_ in _loc11_)
         {
            if(_loc12_.subSummonState == 9)
            {
               _loc12_.subSummonState = 0;
               _loc12_.resClaimTimeSec = 0;
            }
            if(Boolean(_loc2_) && _loc12_.uniqueID == _loc2_)
            {
               _loc9_ = _loc12_;
            }
            if(Boolean(_loc3_) && _loc12_.uniqueID == _loc3_)
            {
               _loc10_ = _loc12_;
            }
         }
         if(_loc9_)
         {
            _loc13_ = SummonXMLInfo.getSummonConfigInfoBySummonType(_loc9_.roleID);
            if(_loc7_ < _loc13_.outItemsCd * 60)
            {
               _loc9_.subSummonState = 9;
               _loc9_.resClaimTimeSec = _loc4_;
               this._busyResSummons[0] = _loc9_;
            }
         }
         if(_loc10_)
         {
            _loc13_ = SummonXMLInfo.getSummonConfigInfoBySummonType(_loc10_.roleID);
            if(_loc8_ < _loc13_.outItemsCd * 60)
            {
               _loc10_.subSummonState = 9;
               _loc10_.resClaimTimeSec = _loc5_;
               this._busyResSummons[1] = _loc10_;
            }
         }
         dispatchEvent(new Event(RES_SUMMON_DATA_BACK));
      }
      
      public function get busyResSummons() : Array
      {
         return this._busyResSummons;
      }
   }
}

