package com.gfp.core.manager
{
   import com.gfp.core.config.xml.NpcXMLInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.utils.ArrayUtilGFP;
   import com.gfp.core.utils.TimeUtil;
   import flash.net.SharedObject;
   import org.taomee.data.HashMapProvider;
   
   public class RecentFriendManager
   {
      
      private static var _so:SharedObject;
      
      public static const MAX_RECENT:int = 20;
      
      private static var _recentFriendDataTable:HashMapProvider = new HashMapProvider();
      
      setup();
      
      public function RecentFriendManager()
      {
         super();
      }
      
      public static function setup() : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc1_:Object = getSo().data;
         for(_loc2_ in _loc1_)
         {
            _loc3_ = _loc1_[_loc2_];
            _recentFriendDataTable.add(_loc2_,_loc3_);
         }
      }
      
      private static function getSo() : SharedObject
      {
         if(_so == null)
         {
            _so = SOManager.getUserSO(SOManager.RECENT_FRIEND);
         }
         return _so;
      }
      
      public static function addRecentFriend(param1:int) : void
      {
         var _loc2_:Object = null;
         if(_recentFriendDataTable.length > 20)
         {
         }
         if(_recentFriendDataTable.containsKey(param1))
         {
            _loc2_ = _recentFriendDataTable.getValue(param1);
            _loc2_["recentTime"] = TimeUtil.getSeverDateObject().getTime();
         }
         else
         {
            _loc2_ = new Object();
            _loc2_["userId"] = param1;
            _loc2_["recentTime"] = TimeUtil.getSeverDateObject().getTime();
            _recentFriendDataTable.add(param1,_loc2_);
         }
         getSo().data[param1] = _loc2_;
         getSo().flush();
      }
      
      public static function removeRecentFriend(param1:int) : void
      {
         _recentFriendDataTable.remove(param1);
         delete getSo().data[param1];
      }
      
      public static function getRecentInfos() : Array
      {
         var _loc3_:Object = null;
         var _loc4_:UserInfo = null;
         var _loc1_:Array = _recentFriendDataTable.getValues();
         ArrayUtilGFP.sortOnDESC("recentTime",_loc1_);
         var _loc2_:Array = new Array();
         for each(_loc3_ in _loc1_)
         {
            if(_loc3_["userId"] == 1000)
            {
               _loc4_ = new UserInfo();
               _loc4_.userID = NpcXMLInfo.GF_HELPER_ID;
               _loc4_.nick = "万通通";
               _loc4_.hasSimpleInfo = true;
               _loc4_.serverID = 111;
            }
            else
            {
               _loc4_ = UserInfoManager.creatInfo(_loc3_["userId"]);
            }
            _loc2_.push(_loc4_);
         }
         return _loc2_;
      }
      
      public static function isRecentFriend(param1:uint) : Boolean
      {
         return _recentFriendDataTable.containsKey(param1);
      }
      
      public static function addRecentFriendListener(param1:String, param2:Function) : void
      {
         _recentFriendDataTable.addEventListener(param1,param2);
      }
      
      public static function removeRecentFriendListener(param1:String, param2:Function) : void
      {
         _recentFriendDataTable.removeEventListener(param1,param2);
      }
      
      private function removelastRecent() : void
      {
         var _loc1_:Array = _recentFriendDataTable.getValues();
         ArrayUtilGFP.sortOnDESC("recentTime",_loc1_);
         var _loc2_:Object = _loc1_[_loc1_.length - 1];
         var _loc3_:int = int(_loc2_["userId"]);
         removeRecentFriend(_loc3_);
      }
   }
}

