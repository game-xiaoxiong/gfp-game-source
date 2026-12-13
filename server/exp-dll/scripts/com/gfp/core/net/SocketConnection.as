package com.gfp.core.net
{
   import com.gfp.core.encrypt.AutoHideInt;
   import com.gfp.core.events.CommEvent;
   import com.gfp.core.utils.Logger;
   import flash.events.Event;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import org.taomee.net.SocketEvent;
   import org.taomee.net.tmf.*;
   
   public class SocketConnection
   {
      
      private static var _mainSocket:SocketImplGFP;
      
      public static var resNo:int;
      
      private static var _timeID:uint;
      
      public static var fuckNum:AutoHideInt = new AutoHideInt(0,10000);
      
      public static var shitNum:AutoHideInt = new AutoHideInt(0,10000);
      
      private static var _blockSet:Dictionary = new Dictionary();
      
      public function SocketConnection()
      {
         super();
      }
      
      public static function get mainSocket() : SocketImplGFP
      {
         if(_mainSocket == null)
         {
            _mainSocket = new SocketImplGFP();
         }
         return _mainSocket;
      }
      
      public static function addCmdListener(param1:uint, param2:Function) : void
      {
         mainSocket.addCommandListener(param1,param2);
         mainSocket.addCommandListener(param1,onSocketData);
      }
      
      public static function removeCmdListener(param1:uint, param2:Function) : void
      {
         mainSocket.removeCommandListener(param1,param2);
         mainSocket.removeCommandListener(param1,onSocketData);
      }
      
      private static function onSocketData(param1:SocketEvent) : void
      {
      }
      
      public static function enabledSendCMD(param1:int) : void
      {
         _blockSet[param1] = false;
         delete _blockSet[param1];
      }
      
      public static function disabledSendCMD(param1:int) : void
      {
         _blockSet[param1] = true;
      }
      
      public static function hasCmdListener(param1:uint) : Boolean
      {
         return mainSocket.hasCommandListener(param1);
      }
      
      public static function addErrorListener(param1:uint, param2:Function) : void
      {
         mainSocket.addErrorListener(param1,param2);
      }
      
      public static function removeErrorListener(param1:uint, param2:Function) : void
      {
         mainSocket.removeErrorListener(param1,param2);
      }
      
      public static function hasErrorListener(param1:uint) : Boolean
      {
         return mainSocket.hasErrorListener(param1);
      }
      
      public static function addEventListener(param1:String, param2:Function) : void
      {
         mainSocket.addEventListener(param1,param2);
      }
      
      public static function removeEventListener(param1:String, param2:Function) : void
      {
         mainSocket.removeEventListener(param1,param2);
      }
      
      public static function hasEventListener(param1:String) : Boolean
      {
         return mainSocket.hasEventListener(param1);
      }
      
      public static function initialize(param1:uint, param2:uint) : void
      {
         mainSocket.userId = param1;
         mainSocket.delayId = param2;
      }
      
      private static function getCrc(param1:ByteArray) : uint
      {
         var _loc2_:int = int(param1.length);
         var _loc3_:uint = 0;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = uint((_loc3_ ^ param1[_loc4_]) & 0xFF);
            _loc4_++;
         }
         return _loc3_ & 0xFFFFFFFF;
      }
      
      public static function send(param1:uint, ... rest) : void
      {
         if(!mainSocket.connected)
         {
            mainSocket.dispatchEvent(new Event(Event.CLOSE));
            return;
         }
         if(_blockSet[param1] == true)
         {
            return;
         }
         mainSocket.send(param1,rest);
         mainSocket.dispatchEvent(new CommEvent(CommEvent.HAVE_SEND,{
            "cmdID":param1,
            "args":rest
         }));
      }
      
      internal static function send_2(param1:uint, param2:Array) : void
      {
         if(!mainSocket.connected)
         {
            mainSocket.dispatchEvent(new Event(Event.CLOSE));
            return;
         }
         mainSocket.send(param1,param2);
      }
      
      public static function startNetworkDelay() : void
      {
         mainSocket.syncDelay();
         _timeID = setInterval(onRender,5000);
      }
      
      public static function stopNetworkDelay() : void
      {
         clearInterval(_timeID);
      }
      
      private static function onRender() : void
      {
         mainSocket.syncDelay();
         Logger.fatal(mainSocket,"delayTime:" + mainSocket.delayTime);
      }
   }
}

