package com.gfp.core.manager
{
   import com.gfp.core.utils.TimeUtil;
   import com.taomee.analytics.Analytics;
   import com.taomee.analytics.type.ErrorTypes;
   
   public class TimeIntervalManager
   {
      
      private static var _indicatorInterval:Number;
      
      private static const JUDGE_RANGE:uint = 60000;
      
      private static const JUDGE_TIME:uint = 2;
      
      private static var _statFlag:Boolean = false;
      
      private static var _times:uint = 0;
      
      public function TimeIntervalManager()
      {
         super();
      }
      
      public static function init(param1:uint) : void
      {
         _indicatorInterval = 0;
      }
      
      public static function checkInterval(param1:uint, param2:uint) : void
      {
         var _loc3_:Number = new Date().getTime() - param1 * 1000 - param2;
         if(!_statFlag)
         {
            if(Math.abs(_indicatorInterval - _loc3_) > JUDGE_RANGE)
            {
               ++_times;
               if(_times >= JUDGE_TIME)
               {
                  _statFlag = true;
                  Analytics.submitErrorInfo(ErrorTypes.PLUG_IN,"加速器疑似病例");
               }
            }
            _indicatorInterval = _loc3_;
         }
      }
      
      public static function calculateServer() : uint
      {
         return TimeUtil.getLoginTimeInSecond();
      }
      
      public static function calculateServerMillisecond() : uint
      {
         return TimeUtil.getSeverMillisecond();
      }
   }
}

