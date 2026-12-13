package com.gfp.core.controller
{
   import com.gfp.core.CommandID;
   import com.gfp.core.events.DataEvent;
   import com.gfp.core.net.SocketConnection;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import org.taomee.ds.HashMap;
   import org.taomee.net.SocketEvent;
   
   public class ServerSessionControl extends EventDispatcher
   {
      
      private static var _instance:ServerSessionControl;
      
      public static const EVENT_SESSION_READY:String = "session_ready";
      
      public static const SESSION_TYPE_WEB:int = 1;
      
      public static const SESSION_TYPE_CHANGE_LINE:int = 2;
      
      public static var sessionMap:HashMap = new HashMap();
      
      public function ServerSessionControl()
      {
         super();
         SocketConnection.addCmdListener(CommandID.WEB_SESSION,this.onWebSession);
      }
      
      public static function get instance() : ServerSessionControl
      {
         if(_instance == null)
         {
            _instance = new ServerSessionControl();
         }
         return _instance;
      }
      
      public static function addSessionTypeListener(param1:int, param2:Function) : void
      {
         instance.addEventListener(EVENT_SESSION_READY + "_" + param1,param2);
      }
      
      public static function removeSessionTypeListener(param1:int, param2:Function) : void
      {
         instance.removeEventListener(EVENT_SESSION_READY + "_" + param1,param2);
      }
      
      public static function addSessionID(param1:uint, param2:String = "") : void
      {
         sessionMap.add(param1,param2);
      }
      
      public static function getSessionID(param1:uint) : String
      {
         return sessionMap.getValue(param1) || "";
      }
      
      public function sendSessionReq(param1:int, param2:int) : void
      {
         SocketConnection.send(CommandID.WEB_SESSION,param2);
      }
      
      private function onWebSession(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:String = _loc2_.readUTFBytes(32);
         dispatchEvent(new DataEvent(EVENT_SESSION_READY + "_" + 1,_loc3_));
      }
   }
}

