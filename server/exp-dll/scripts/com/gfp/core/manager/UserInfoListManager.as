package com.gfp.core.manager
{
   import com.gfp.core.events.UserListEvent;
   import com.gfp.core.info.OnLineInfo;
   import com.gfp.core.info.UserInfo;
   import flash.events.EventDispatcher;
   
   public class UserInfoListManager extends EventDispatcher
   {
      
      private static var _instance:UserInfoListManager;
      
      private var _userInfoList:Vector.<UserInfo>;
      
      private var _applyFunc:Function;
      
      private var _isGetSimpleInfo:Boolean;
      
      private var _loopIndex:uint;
      
      public function UserInfoListManager()
      {
         super();
      }
      
      public static function get instance() : UserInfoListManager
      {
         return _instance = _instance || new UserInfoListManager();
      }
      
      public static function seeOnLine(param1:Vector.<UserInfo>, param2:Function = null) : void
      {
         instance.seeOnLine(param1,param2);
      }
      
      public static function getSimpInfos(param1:Vector.<UserInfo>, param2:Function = null) : void
      {
         instance.getSimpInfos(param1,param2);
      }
      
      public static function sortList(param1:Vector.<UserInfo>) : Vector.<UserInfo>
      {
         return instance.sortList(param1);
      }
      
      public function seeOnLine(param1:Vector.<UserInfo>, param2:Function = null) : void
      {
         this._userInfoList = param1;
         this._applyFunc = param2;
         UserInfoManager.seeOnLine(this.getForUserIDList(),this.onOnlineInfo);
      }
      
      private function getForUserIDList() : Array
      {
         var _loc2_:UserInfo = null;
         var _loc1_:Array = new Array();
         for each(_loc2_ in this._userInfoList)
         {
            _loc1_.push(_loc2_.userID);
         }
         return _loc1_;
      }
      
      private function onOnlineInfo(param1:Array) : void
      {
         var _loc3_:UserInfo = null;
         var _loc4_:uint = 0;
         var _loc5_:OnLineInfo = null;
         var _loc2_:Vector.<UserInfo> = new Vector.<UserInfo>();
         for each(_loc3_ in this._userInfoList)
         {
            _loc4_ = 0;
            while(_loc4_ < param1.length)
            {
               _loc5_ = param1[_loc4_] as OnLineInfo;
               if(_loc3_.userID == _loc5_.userID && _loc3_.roleType == _loc5_.roleType)
               {
                  _loc3_.serverID = _loc5_.serverID;
                  _loc3_.lv = _loc5_.roleLv;
                  _loc3_.createTime = _loc5_.roleTime;
                  _loc2_.push(_loc3_);
               }
               _loc4_++;
            }
         }
         if(this._applyFunc != null)
         {
            this._applyFunc(_loc2_);
         }
         dispatchEvent(new UserListEvent(UserListEvent.LIST_INFO_UPDATE,_loc2_));
      }
      
      public function getSimpInfos(param1:Vector.<UserInfo>, param2:Function = null) : void
      {
         this._userInfoList = param1;
         this._applyFunc = param2;
         this.updateSimpleInfo();
      }
      
      private function updateSimpleInfo() : void
      {
         if(this._userInfoList == null || this._userInfoList.length == 0)
         {
            return;
         }
         var _loc1_:UserInfo = this._userInfoList[0];
         this._loopIndex = 0;
         this.enumerateInfo(_loc1_);
      }
      
      private function enumerateInfo(param1:UserInfo) : void
      {
         if(param1.equals(MainManager.actorInfo))
         {
            this.loopSimpleInfo(MainManager.actorInfo);
         }
         else
         {
            UserInfoManager.upDateSimpleInfo(param1,this.loopSimpleInfo);
         }
      }
      
      private function loopSimpleInfo(param1:UserInfo) : void
      {
         this._userInfoList[this._loopIndex] = param1;
         this._loopIndex += 1;
         if(this._loopIndex >= this._userInfoList.length)
         {
            if(this._applyFunc != null)
            {
               this._applyFunc(this._userInfoList);
            }
            dispatchEvent(new UserListEvent(UserListEvent.LIST_INFO_UPDATE,this._userInfoList));
            return;
         }
         this.enumerateInfo(this._userInfoList[this._loopIndex]);
      }
      
      public function sortList(param1:Vector.<UserInfo>) : Vector.<UserInfo>
      {
         return param1.sort(this.sortFun);
      }
      
      private function sortFun(param1:UserInfo, param2:UserInfo) : Number
      {
         if(param1.priorIndex < param2.priorIndex)
         {
            return 1;
         }
         if(param1.priorIndex > param2.priorIndex)
         {
            return -1;
         }
         return 0;
      }
   }
}

