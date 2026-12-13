package com.gfp.core.info.dailyActivity
{
   public class DailyActivityInfo
   {
      
      public var id:int;
      
      public var type:int;
      
      public var name:String;
      
      public var limit:int;
      
      public var needVect:Vector.<NeedInfo>;
      
      public var costVect:Vector.<CostInfo>;
      
      public var rewardVect:Vector.<RewardInfo>;
      
      public function DailyActivityInfo()
      {
         super();
      }
   }
}

