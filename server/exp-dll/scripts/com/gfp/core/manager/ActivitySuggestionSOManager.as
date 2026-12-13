package com.gfp.core.manager
{
   import flash.net.SharedObject;
   
   public class ActivitySuggestionSOManager
   {
      
      public function ActivitySuggestionSOManager()
      {
         super();
      }
      
      public static function checkShouldReset() : Boolean
      {
         var _loc1_:SharedObject = getSO();
         var _loc2_:String = getDataString();
         var _loc3_:String = MainManager.actorInfo.createTime.toString();
         return _loc2_ != String(_loc1_.data[_loc3_]);
      }
      
      public static function resetSO() : void
      {
         var _loc1_:SharedObject = getSO();
         var _loc2_:String = getDataString();
         var _loc3_:String = MainManager.actorInfo.createTime.toString();
         _loc1_.data[_loc3_] = _loc2_;
         _loc1_.data[_loc3_ + "activityID"] = [];
         _loc1_.data[_loc3_ + "activityTimes"] = [];
         SOManager.flush(_loc1_);
      }
      
      public static function updataTimesByID(param1:uint) : void
      {
         var _loc6_:uint = 0;
         var _loc2_:SharedObject = getSO();
         var _loc3_:String = MainManager.actorInfo.createTime.toString();
         var _loc4_:Array = _loc2_.data[_loc3_ + "activityID"];
         var _loc5_:Array = _loc2_.data[_loc3_ + "activityTimes"];
         if(_loc4_.indexOf(param1) != -1)
         {
            _loc6_ = uint(_loc4_.indexOf(param1));
            _loc5_[_loc6_] += 1;
         }
         else
         {
            _loc4_.push(param1);
            _loc5_.push(1);
         }
         _loc2_.data[_loc3_ + "activityID"] = _loc4_;
         _loc2_.data[_loc3_ + "activityTimes"] = _loc5_;
         SOManager.flush(_loc2_);
      }
      
      public static function getTimesByID(param1:uint) : uint
      {
         var _loc6_:uint = 0;
         var _loc2_:SharedObject = getSO();
         var _loc3_:String = MainManager.actorInfo.createTime.toString();
         var _loc4_:Array = _loc2_.data[_loc3_ + "activityID"];
         var _loc5_:Array = _loc2_.data[_loc3_ + "activityTimes"];
         if(_loc4_.indexOf(param1) != -1)
         {
            _loc6_ = uint(_loc4_.indexOf(param1));
            return _loc5_[_loc6_];
         }
         return 0;
      }
      
      public static function checkNullArr() : void
      {
         var _loc1_:SharedObject = getSO();
         var _loc2_:String = MainManager.actorInfo.createTime.toString();
         var _loc3_:Array = _loc1_.data[_loc2_ + "activityID"];
         var _loc4_:Array = _loc1_.data[_loc2_ + "activityTimes"];
         if(!_loc3_ || !_loc4_)
         {
            _loc1_.data[_loc2_ + "activityID"] = [];
            _loc1_.data[_loc2_ + "activityTimes"] = [];
            SOManager.flush(_loc1_);
         }
      }
      
      private static function getSO() : SharedObject
      {
         return SOManager.getUserSO(SOManager.ACTIVITY_SUGGESTION);
      }
      
      private static function getDataString() : String
      {
         var _loc1_:Date = new Date();
         _loc1_.setTime(MainManager.loginTimeInSecond * 1000);
         return _loc1_.getFullYear() + "-" + (_loc1_.getMonth() + 1) + "-" + _loc1_.getDate();
      }
   }
}

