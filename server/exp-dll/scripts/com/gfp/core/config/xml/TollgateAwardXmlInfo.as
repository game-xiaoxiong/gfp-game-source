package com.gfp.core.config.xml
{
   import com.gfp.core.info.dailyActivity.ActivityExchangeInfo;
   import com.gfp.core.info.dailyActivity.RewardInfo;
   import org.taomee.ds.HashMap;
   
   public class TollgateAwardXmlInfo
   {
      
      public static var map:HashMap;
      
      private static var _dayNumMap:HashMap;
      
      private static var xmlClass:Class = TollgateAwardXmlInfo_xmlClass;
      
      setup();
      
      public function TollgateAwardXmlInfo()
      {
         super();
      }
      
      public static function setup() : void
      {
         var _loc3_:XML = null;
         var _loc4_:int = 0;
         var _loc5_:XMLList = null;
         var _loc6_:XML = null;
         var _loc7_:int = 0;
         map = new HashMap();
         _dayNumMap = new HashMap();
         var _loc1_:XML = new XML(new xmlClass());
         var _loc2_:XMLList = _loc1_.elements("stage");
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = int(_loc3_.@id);
            _loc5_ = _loc3_.elements("reward");
            for each(_loc6_ in _loc5_)
            {
               _loc7_ = int(_loc6_.@line);
               map.add(_loc4_ + "_" + _loc7_ + "_1",int(_loc6_.@reward_a));
               map.add(_loc4_ + "_" + _loc7_ + "_2",int(_loc6_.@reward_b));
               map.add(_loc4_ + "_" + _loc7_ + "_3",int(_loc6_.@reward_c));
               _dayNumMap.add(_loc4_ + "_" + _loc7_ + "_1",int(_loc6_.@day_a));
               _dayNumMap.add(_loc4_ + "_" + _loc7_ + "_2",int(_loc6_.@day_b));
               _dayNumMap.add(_loc4_ + "_" + _loc7_ + "_3",int(_loc6_.@day_c));
            }
         }
      }
      
      public static function getTollgateswapId(param1:int, param2:int, param3:int) : int
      {
         var _loc4_:String = param1 + "_" + param2 + "_" + param3;
         return map.getValue(_loc4_);
      }
      
      public static function getTollgateAward(param1:int, param2:int, param3:int) : Vector.<RewardInfo>
      {
         var _loc5_:ActivityExchangeInfo = null;
         var _loc4_:int = getTollgateswapId(param1,param2,param3);
         if(_loc4_ > 0)
         {
            _loc5_ = ActivityExchangeXMLInfo.getActivityById(_loc4_);
            return _loc5_.rewardVect;
         }
         return null;
      }
      
      public static function getTollgateDayNum(param1:int, param2:int, param3:int) : int
      {
         var _loc4_:String = param1 + "_" + param2 + "_" + param3;
         return _dayNumMap.getValue(_loc4_);
      }
   }
}

