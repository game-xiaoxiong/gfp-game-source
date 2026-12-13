package com.gfp.core.events
{
   import com.gfp.core.info.UserInfo;
   import flash.events.Event;
   
   public class UserListEvent extends Event
   {
      
      public static const LIST_INFO_UPDATE:String = "list_info_update";
      
      private var _data:Vector.<UserInfo> = new Vector.<UserInfo>();
      
      public function UserListEvent(param1:String, param2:Vector.<UserInfo> = null)
      {
         this._data = param2;
         super(param1);
      }
      
      public function get data() : Vector.<UserInfo>
      {
         return this._data;
      }
   }
}

