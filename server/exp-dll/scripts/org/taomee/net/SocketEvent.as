package org.taomee.net
{
   import flash.events.Event;
   import org.taomee.net.tmf.HeadInfo;
   
   public class SocketEvent extends Event
   {
      
      public static const SOCKET_ERROR:String = "socketError";
      
      private var _headInfo:HeadInfo;
      
      private var _data:Object;
      
      public function SocketEvent(param1:String, param2:HeadInfo, param3:Object = null)
      {
         super(param1);
         this._headInfo = param2;
         this._data = param3;
      }
      
      public function get headInfo() : HeadInfo
      {
         return this._headInfo;
      }
      
      public function get data() : Object
      {
         return this._data;
      }
   }
}

