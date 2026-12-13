package com.gfp.core.info
{
   public class GroupUserInfo
   {
      
      public var type:uint;
      
      private var _userInfo:UserInfo;
      
      public var isReady:Boolean;
      
      public function GroupUserInfo()
      {
         super();
      }
      
      public function get userInfo() : UserInfo
      {
         return this._userInfo;
      }
      
      public function set userInfo(param1:UserInfo) : void
      {
         this._userInfo = param1;
      }
   }
}

