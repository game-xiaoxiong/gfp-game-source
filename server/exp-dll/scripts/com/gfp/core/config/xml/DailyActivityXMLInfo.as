package com.gfp.core.config.xml
{
   import com.gfp.core.info.dailyActivity.CostInfo;
   import com.gfp.core.info.dailyActivity.DailyActivityInfo;
   import com.gfp.core.info.dailyActivity.RewardInfo;
   import org.taomee.ds.HashMap;
   
   public class DailyActivityXMLInfo
   {
      
      private static var _dataMap:HashMap;
      
      private static var _rankHash:HashMap;
      
      public static const TYPE_HUNT_AWARD:int = 1;
      
      public static const TYPE_MID_AUTUMN:int = 2;
      
      public static const TYPE_VIP:int = 3;
      
      public static const TYPE_EXP:int = 4;
      
      public static const TYPE_ACTIVITY:int = 5;
      
      public static const TYPE_REAP_MATERIAL:int = 6;
      
      public static const TYPE_ONLY_ONE:int = 7;
      
      public static const TYPE_EXTENDS_BAG:int = 8;
      
      public static const TYPE_USE_SURVEY:int = 9;
      
      public static const TYPE_VIP_HAMMER:int = 10;
      
      public static const TYPE_HALLOWMAS_ACTIVITY:int = 11;
      
      public static const TYPE_SUIT_UPDATE:int = 12;
      
      public static const TYPE_ONLINE_ACTIVITY:int = 13;
      
      public static const TYPE_RICEAWARD_ACTIVITY:int = 14;
      
      public static const TYPE_TREASUREBOX:int = 15;
      
      public static const TYPE_AMBER:int = 16;
      
      public static const TYPE_STORE_DECORATION:int = 17;
      
      public static const TYPE_NEW_YEAR_PRESENT:int = 18;
      
      public static const TYPE_STONE_REWARD:int = 19;
      
      public static const TYPE_TOWER_RANK_AWARD:int = 20;
      
      public static const TYPE_MALL_CHANGE:int = 21;
      
      public static const TYPE_AMBASSADOR_OFF_REWARD:int = 22;
      
      public static const TYPE_NEWYEAR_REWARD:int = 23;
      
      public static const TYPE_YUANXIAO:int = 25;
      
      public static const TYPE_YUANXIAOMAKE:int = 26;
      
      public static const TYPE_ICEWATER:int = 27;
      
      public static const TYPE_SUMMONEXP:int = 28;
      
      public static const TYPE_QINGYA:int = 31;
      
      public static const TYPE_HEROMEET:int = 32;
      
      public static const TYPE_THREE_HEROMEET:int = 34;
      
      private static var xmlClass:Class = DailyActivityXMLInfo_xmlClass;
      
      setup();
      
      public function DailyActivityXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc3_:XML = null;
         var _loc4_:DailyActivityInfo = null;
         var _loc5_:XMLList = null;
         var _loc6_:XML = null;
         var _loc7_:XMLList = null;
         var _loc8_:XML = null;
         var _loc9_:CostInfo = null;
         var _loc10_:RewardInfo = null;
         _dataMap = new HashMap();
         var _loc1_:XML = XML(new xmlClass());
         var _loc2_:XMLList = _loc1_.descendants("Restriction");
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new DailyActivityInfo();
            _loc4_.id = int(_loc3_.@ID);
            _loc4_.type = int(_loc3_.@Type);
            _loc4_.name = _loc3_.@Name;
            _loc4_.limit = _loc3_.@Toplimit;
            _loc4_.costVect = new Vector.<CostInfo>();
            _loc5_ = _loc3_.descendants("Cost");
            for each(_loc6_ in _loc5_)
            {
               _loc9_ = new CostInfo();
               _loc9_.type = int(_loc6_.@give_type);
               _loc9_.id = int(_loc6_.@give_id);
               _loc9_.count = int(_loc6_.@count);
               _loc4_.costVect.push(_loc9_);
            }
            _loc4_.rewardVect = new Vector.<RewardInfo>();
            _loc7_ = _loc3_.descendants("Reward");
            for each(_loc8_ in _loc7_)
            {
               _loc10_ = new RewardInfo();
               _loc10_.type = int(_loc8_.@give_type);
               _loc10_.id = int(_loc8_.@give_id);
               _loc10_.count = int(_loc8_.@count);
               _loc4_.rewardVect.push(_loc10_);
            }
            _dataMap.add(_loc4_.id,_loc4_);
         }
      }
      
      public static function getActivityById(param1:int) : DailyActivityInfo
      {
         return _dataMap.getValue(param1);
      }
      
      public static function getActivityByType(param1:int) : Array
      {
         var _loc6_:DailyActivityInfo = null;
         var _loc2_:Array = new Array();
         var _loc3_:Array = _dataMap.getValues();
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = _loc3_[_loc5_] as DailyActivityInfo;
            if(_loc6_.type == param1)
            {
               _loc2_.push(_loc6_);
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      public static function getTowerRankHash() : HashMap
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         var _loc3_:DailyActivityInfo = null;
         if(_rankHash == null)
         {
            _rankHash = new HashMap();
            _loc1_ = getActivityByType(TYPE_TOWER_RANK_AWARD);
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               _loc3_ = _loc1_[_loc2_] as DailyActivityInfo;
               _rankHash.add(_loc3_.id,_loc3_.rewardVect[0].id);
               _loc2_++;
            }
         }
         return _rankHash;
      }
      
      public static function getAwardInfoById(param1:uint) : RewardInfo
      {
         var _loc3_:RewardInfo = null;
         var _loc2_:DailyActivityInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.rewardVect[0];
         }
         return null;
      }
   }
}

