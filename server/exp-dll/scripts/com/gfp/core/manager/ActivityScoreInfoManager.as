package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.net.SocketConnection;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import org.taomee.net.SocketEvent;
   
   public class ActivityScoreInfoManager
   {
      
      private static var _ed:EventDispatcher;
      
      public static const SCORE_INFO_COMPLETE:String = "Score_Info_complete";
      
      private static var _data:Dictionary = new Dictionary();
      
      public function ActivityScoreInfoManager()
      {
         super();
      }
      
      public static function requestData() : void
      {
         SocketConnection.addCmdListener(CommandID.ACTIVITY_SCORE_INFO,onGetInfo);
         SocketConnection.send(CommandID.ACTIVITY_SCORE_INFO);
      }
      
      private static function onGetInfo(param1:SocketEvent) : void
      {
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _loc2_.readUnsignedInt();
            _loc6_ = _loc2_.readUnsignedInt();
            _data[_loc5_] = _loc6_;
            _loc4_++;
         }
         dispatchEvent(new Event(SCORE_INFO_COMPLETE));
      }
      
      public static function addEventListener(param1:String, param2:Function) : void
      {
         ed.addEventListener(param1,param2);
      }
      
      public static function removeEventListener(param1:String, param2:Function) : void
      {
         ed.removeEventListener(param1,param2);
      }
      
      public static function dispatchEvent(param1:Event) : Boolean
      {
         return ed.dispatchEvent(param1);
      }
      
      private static function get ed() : EventDispatcher
      {
         if(_ed == null)
         {
            _ed = new EventDispatcher();
         }
         return _ed;
      }
      
      public static function getScore(param1:uint) : uint
      {
         if(_data.hasOwnProperty(param1))
         {
            return _data[param1];
         }
         return 0;
      }
   }
}

