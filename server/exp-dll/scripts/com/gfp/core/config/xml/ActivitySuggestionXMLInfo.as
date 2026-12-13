package com.gfp.core.config.xml
{
   import com.gfp.core.info.activitySuggestion.ActivitySuggestionInfo;
   import com.gfp.core.info.activitySuggestion.ActivitySuggestionTimeInfo;
   import com.gfp.core.utils.TimeUtil;
   import org.taomee.ds.HashMap;
   
   public class ActivitySuggestionXMLInfo
   {
      
      private static var _dataMap:HashMap;
      
      private static var xmlClass:Class = ActivitySuggestionXMLInfo_xmlClass;
      
      setup();
      
      public function ActivitySuggestionXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc3_:XML = null;
         var _loc4_:ActivitySuggestionInfo = null;
         var _loc5_:Array = null;
         var _loc6_:XMLList = null;
         var _loc7_:XML = null;
         var _loc8_:uint = 0;
         var _loc9_:ActivitySuggestionTimeInfo = null;
         var _loc10_:Array = null;
         _dataMap = new HashMap();
         var _loc1_:XML = XML(new xmlClass());
         var _loc2_:XMLList = _loc1_.descendants("Activity");
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new ActivitySuggestionInfo();
            _loc4_.id = uint(_loc3_.@id);
            _loc4_.lvl = uint(_loc3_.@lvl);
            _loc4_.type = uint(_loc3_.@type);
            _loc4_.name = _loc3_.@name;
            _loc4_.tran = _loc3_.@tran;
            _loc4_.times = int(_loc3_.@times);
            _loc4_.totalOut = _loc3_.@totalOut;
            _loc4_.tooltip = _loc3_.@tooltip;
            _loc4_.desc = _loc3_.@desc;
            _loc4_.teamType = _loc3_.@teamType;
            _loc4_.outcome = _loc3_.@outcome;
            _loc4_.prior = uint(_loc3_.@prior);
            _loc5_ = String(_loc3_.@restrict).split(",");
            _loc4_.restrict = new Vector.<uint>();
            if(String(_loc3_.@restrict) != "")
            {
               _loc8_ = 0;
               while(_loc8_ < _loc5_.length)
               {
                  _loc4_.restrict.push(uint(_loc5_[_loc8_]));
                  _loc8_++;
               }
            }
            _loc4_.timeStr = _loc3_.descendants("timeStr")[0].toString();
            _loc4_.timeVec = new Vector.<ActivitySuggestionTimeInfo>();
            _loc6_ = _loc3_.descendants("time");
            for each(_loc7_ in _loc6_)
            {
               _loc9_ = new ActivitySuggestionTimeInfo();
               _loc9_.data = uint(_loc7_.@data);
               _loc10_ = String(_loc7_.@start).split(":");
               _loc9_.startTimeHour = uint(_loc10_[0]);
               _loc9_.startTimeMinutes = uint(_loc10_[1]);
               _loc10_ = String(_loc7_.@end).split(":");
               _loc9_.endTimeHour = uint(_loc10_[0]);
               _loc9_.endTimeMinutes = uint(_loc10_[1]);
               _loc4_.timeVec.push(_loc9_);
            }
            _dataMap.add(_loc4_.id,_loc4_);
         }
      }
      
      public static function getActivityByID(param1:uint) : ActivitySuggestionInfo
      {
         return _dataMap.getValue(param1);
      }
      
      public static function getActivityVecByRestrictID(param1:uint) : Vector.<ActivitySuggestionInfo>
      {
         var _loc5_:ActivitySuggestionInfo = null;
         var _loc6_:uint = 0;
         var _loc2_:Vector.<ActivitySuggestionInfo> = new Vector.<ActivitySuggestionInfo>();
         var _loc3_:Array = _dataMap.getValues();
         var _loc4_:uint = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc4_];
            _loc6_ = 0;
            while(_loc6_ < _loc5_.restrict.length)
            {
               if(_loc5_.restrict[_loc6_] == param1)
               {
                  _loc2_.push(_loc5_);
               }
               _loc6_++;
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public static function getActivityVecByLvl(param1:uint, param2:uint) : Vector.<ActivitySuggestionInfo>
      {
         var _loc6_:ActivitySuggestionInfo = null;
         var _loc3_:Vector.<ActivitySuggestionInfo> = new Vector.<ActivitySuggestionInfo>();
         var _loc4_:Array = _dataMap.getValues();
         var _loc5_:uint = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc6_ = _loc4_[_loc5_] as ActivitySuggestionInfo;
            if(_loc6_.lvl >= param1 && _loc6_.lvl <= param2)
            {
               _loc3_.push(_loc6_);
            }
            _loc5_++;
         }
         return _loc3_;
      }
      
      public static function checkTimeAvailible(param1:uint) : Boolean
      {
         var _loc6_:ActivitySuggestionTimeInfo = null;
         var _loc7_:uint = 0;
         var _loc2_:uint = TimeUtil.getSeverWeekIndex();
         var _loc3_:ActivitySuggestionInfo = getActivityByID(param1);
         var _loc4_:Vector.<ActivitySuggestionTimeInfo> = _loc3_.timeVec;
         var _loc5_:uint = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc6_ = _loc4_[_loc5_];
            if(_loc6_.data == _loc2_)
            {
               _loc7_ = TimeUtil.getSeverDateObject().getHours();
               if(_loc7_ < _loc6_.endTimeHour && _loc7_ >= _loc6_.startTimeHour)
               {
                  return true;
               }
            }
            _loc5_++;
         }
         return false;
      }
   }
}

