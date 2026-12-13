package com.gfp.core.config.xml
{
   import com.gfp.core.info.RoleInfo;
   import com.gfp.core.info.dailyActivity.ActivityExchangeInfo;
   import com.gfp.core.info.dailyActivity.CostInfo;
   import com.gfp.core.info.dailyActivity.DailyActivityInfo;
   import com.gfp.core.info.dailyActivity.NeedInfo;
   import com.gfp.core.info.dailyActivity.RewardInfo;
   import flash.net.registerClassAlias;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   import org.taomee.ds.HashMap;
   
   public class ActivityExchangeXMLInfo
   {
      
      public static var _dataMap:HashMap;
      
      private static var _cacheExchangeInfoArr:Array;
      
      private static const ITEMNAME:String = "swapActionInfo";
      
      private static var xmlClass:Class = ActivityExchangeXMLInfo_xmlClass;
      
      setup();
      
      public function ActivityExchangeXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc2_:RoleInfo = null;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc6_:ActivityExchangeInfo = null;
         registerClassAlias("Vector.<NeedInfo>",Vector.<NeedInfo> as Class);
         registerClassAlias("Vector.<CostInfo>",Vector.<CostInfo> as Class);
         registerClassAlias("Vector.<RewardInfo>",Vector.<RewardInfo> as Class);
         registerClassAlias("com.gfp.core.info.dailyActivity.ActivityExchangeInfo",ActivityExchangeInfo);
         registerClassAlias("com.gfp.core.info.dailyActivity.DailyActivityInfo",DailyActivityInfo);
         registerClassAlias("com.gfp.core.info.dailyActivity.NeedInfo",NeedInfo);
         registerClassAlias("com.gfp.core.info.dailyActivity.CostInfo",CostInfo);
         registerClassAlias("com.gfp.core.info.dailyActivity.RewardInfo",RewardInfo);
         var _loc1_:uint = uint(getTimer());
         _dataMap = new HashMap();
         var _loc5_:ByteArray = new ByteArray();
         _loc5_ = new xmlClass();
         _loc5_.uncompress();
         _cacheExchangeInfoArr = _loc5_.readObject();
         for each(_loc6_ in _cacheExchangeInfoArr)
         {
            _dataMap.add(_loc6_.id,_loc6_);
         }
         WebTraceLog.log("[ActivityExchange]" + (getTimer() - _loc1_));
      }
      
      public static function exportByteArray(param1:XML) : ByteArray
      {
         var _loc3_:XML = null;
         var _loc4_:ByteArray = null;
         var _loc5_:ActivityExchangeInfo = null;
         var _loc6_:XMLList = null;
         var _loc7_:XML = null;
         var _loc8_:XMLList = null;
         var _loc9_:XML = null;
         var _loc10_:XMLList = null;
         var _loc11_:XML = null;
         var _loc12_:NeedInfo = null;
         var _loc13_:CostInfo = null;
         var _loc14_:RewardInfo = null;
         var _loc2_:XMLList = param1.descendants("Restriction");
         _cacheExchangeInfoArr = new Array();
         for each(_loc3_ in _loc2_)
         {
            _loc5_ = new ActivityExchangeInfo();
            _loc5_.id = int(_loc3_.@ID);
            _loc5_.type = int(_loc3_.@Type);
            _loc5_.name = _loc3_.@Name;
            _loc5_.limit = _loc3_.@Toplimit;
            _loc5_.vip = _loc3_.@Vip;
            _loc5_.cdTime = _loc3_.@CDTime;
            _loc5_.setStartTime(_loc3_.@From);
            _loc5_.setEndTime(_loc3_.@To);
            _loc5_.porio = int(_loc3_.@porio);
            _loc5_.restrFlag = uint(_loc3_.@Restr_Flag);
            _loc5_.detailLuType = String(_loc3_.@detailLuType);
            _loc5_.notShowAlert = _loc3_.@NotShowAlert == 1;
            _loc5_.needVect = new Vector.<NeedInfo>();
            _loc6_ = _loc3_.descendants("Need");
            for each(_loc7_ in _loc6_)
            {
               _loc12_ = new NeedInfo();
               _loc12_.type = int(_loc7_.@need_type);
               _loc12_.typeID = int(_loc7_.@active_id);
               _loc12_.range = int(_loc7_.@range);
               _loc12_.count = int(_loc7_.@need_cnt);
               _loc5_.needVect.push(_loc12_);
            }
            _loc5_.costVect = new Vector.<CostInfo>();
            _loc8_ = _loc3_.descendants("Cost");
            for each(_loc9_ in _loc8_)
            {
               _loc13_ = new CostInfo();
               _loc13_.type = int(_loc9_.@give_type);
               _loc13_.id = int(_loc9_.@give_id);
               _loc13_.count = int(_loc9_.@count);
               _loc13_.name = String(_loc9_.@Name);
               _loc13_.roleType = int(_loc9_.@role_type);
               _loc5_.costVect.push(_loc13_);
            }
            _loc5_.rewardVect = new Vector.<RewardInfo>();
            _loc10_ = _loc3_.descendants("Reward");
            for each(_loc11_ in _loc10_)
            {
               _loc14_ = new RewardInfo();
               _loc14_.type = int(_loc11_.@give_type);
               _loc14_.id = int(_loc11_.@give_id);
               _loc14_.count = int(_loc11_.@count);
               _loc14_.name = String(_loc11_.@Name);
               _loc14_.roleType = int(_loc11_.@role_type);
               _loc14_.gid = uint(_loc11_.@Gid);
               _loc5_.rewardVect.push(_loc14_);
            }
            _dataMap.add(_loc5_.id,_loc5_);
            _cacheExchangeInfoArr.push(_loc5_);
         }
         _loc4_ = new ByteArray();
         _loc4_.writeObject(_cacheExchangeInfoArr);
         _loc4_.compress();
         return _loc4_;
      }
      
      public static function getActivityById(param1:int) : ActivityExchangeInfo
      {
         return _dataMap.getValue(param1);
      }
      
      public static function getAllActivity() : Array
      {
         return _dataMap.getValues();
      }
      
      public static function getActivityByType(param1:int) : Array
      {
         var _loc6_:ActivityExchangeInfo = null;
         var _loc2_:Array = new Array();
         var _loc3_:Array = _dataMap.getValues();
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = _loc3_[_loc5_] as ActivityExchangeInfo;
            if(_loc6_.type == param1)
            {
               _loc2_.push(_loc6_);
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      public static function getActivityByTypeSpecail(param1:int, param2:String, param3:*) : Array
      {
         var _loc8_:ActivityExchangeInfo = null;
         var _loc4_:Array = new Array();
         var _loc5_:Array = getActivityByType(param1);
         var _loc6_:int = int(_loc5_.length);
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_)
         {
            _loc8_ = _loc5_[_loc7_] as ActivityExchangeInfo;
            if(String(_loc8_[param2]).split("|").indexOf(param3) > -1)
            {
               _loc4_.push(_loc8_);
            }
            _loc7_++;
         }
         return _loc4_;
      }
   }
}

