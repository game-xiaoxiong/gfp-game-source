package com.gfp.core.events
{
   import com.gfp.core.net.udp.UdpItemInfo;
   import flash.events.Event;
   
   public class UdpEvent extends Event
   {
      
      public static const ACTION_SYN:String = "action_syn";
      
      public static const POSTION_SYN:String = "postion_syn";
      
      private var _userID:uint;
      
      private var _data:UdpItemInfo;
      
      public function UdpEvent(param1:String, param2:uint, param3:UdpItemInfo)
      {
         super(param1);
         this._userID = param2;
         this._data = param3;
      }
      
      public function get userID() : uint
      {
         return this._userID;
      }
      
      public function get data() : UdpItemInfo
      {
         return this._data;
      }
   }
}

