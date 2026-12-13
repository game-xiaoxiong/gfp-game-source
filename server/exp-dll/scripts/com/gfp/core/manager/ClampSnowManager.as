package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.events.CommEvent;
   import com.gfp.core.info.SnowmanInfo;
   import com.gfp.core.net.SocketConnection;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import org.taomee.net.SocketEvent;
   
   public class ClampSnowManager
   {
      
      public static var snowmanUserId:uint;
      
      public static var snowmanRoleId:uint;
      
      public static var snowmanList:Array;
      
      private static var _eventDispatch:EventDispatcher;
      
      public static const CLAMP_SNOWMAN_GET_INFO:String = "CLAMP_SNOWMAN_GET_INFO";
      
      public static const CLAMP_SNOWMAN_STATE_CHANGE:String = "CLAMP_SNOWMAN_STATE_CHANGE";
      
      public static const CLAMP_SNOWMAN_GET_REWARD:String = "CLAMP_SNOWMAN_GET_REWARD";
      
      public static const ITEM_ID_XUETUAN:uint = 1500575;
      
      public static const ITEM_ID_HEITAO:uint = 1300005;
      
      public static const ITEM_ID_HONGZAO:uint = 1300002;
      
      public static const ITEM_ID_QISIHUISHENGCAOZENG:uint = 1302001;
      
      public function ClampSnowManager()
      {
         super();
      }
      
      public static function getSnowmanInfo(param1:uint, param2:uint) : void
      {
         snowmanUserId = param1;
         snowmanRoleId = param2;
         SocketConnection.addCmdListener(CommandID.SNOWMAN_GET_INFO,getSnowmanInfoBack);
         SocketConnection.send(CommandID.SNOWMAN_GET_INFO);
      }
      
      private static function getSnowmanInfoBack(param1:SocketEvent) : void
      {
         var _loc7_:SnowmanInfo = null;
         SocketConnection.removeCmdListener(CommandID.SNOWMAN_GET_INFO,getSnowmanInfoBack);
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:uint = _loc2_.readUnsignedInt();
         if(snowmanUserId != _loc3_ && snowmanRoleId != _loc4_)
         {
            return;
         }
         var _loc5_:uint = _loc2_.readUnsignedInt();
         if(_loc5_ == 0 && snowmanUserId == MainManager.actorID)
         {
            SocketConnection.addCmdListener(CommandID.SNOWMAN_ADD_SNOMMAN,addSnowManHandler);
            SocketConnection.send(CommandID.SNOWMAN_ADD_SNOMMAN,1);
            return;
         }
         snowmanList = new Array();
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = new SnowmanInfo(_loc2_);
            snowmanList.push(_loc7_);
            eventDispatch.dispatchEvent(new CommEvent(CLAMP_SNOWMAN_GET_INFO,null));
            _loc6_++;
         }
      }
      
      private static function addSnowManHandler(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.SNOWMAN_ADD_SNOMMAN,addSnowManHandler);
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         snowmanList = new Array();
         var _loc3_:SnowmanInfo = new SnowmanInfo(_loc2_);
         snowmanList.push(_loc3_);
         eventDispatch.dispatchEvent(new CommEvent(CLAMP_SNOWMAN_GET_INFO,null));
      }
      
      public static function clampSnowman(param1:uint, param2:uint) : void
      {
         SocketConnection.addCmdListener(CommandID.SNOWMAN_CLAMP_SNOW,clampSnowmanBack);
         SocketConnection.send(CommandID.SNOWMAN_CLAMP_SNOW,param1,param2);
      }
      
      private static function clampSnowmanBack(param1:SocketEvent) : void
      {
         var bakData:ByteArray;
         var type:uint;
         var deleteItemNum:uint;
         var i:int;
         var snowmanInfo:SnowmanInfo = null;
         var itemId:uint = 0;
         var evt:SocketEvent = param1;
         SocketConnection.removeCmdListener(CommandID.SNOWMAN_CLAMP_SNOW,clampSnowmanBack);
         bakData = evt.data as ByteArray;
         bakData.position = 0;
         type = bakData.readUnsignedInt();
         snowmanInfo = new SnowmanInfo(bakData);
         deleteItemNum = bakData.readUnsignedInt();
         i = 0;
         while(i < deleteItemNum)
         {
            itemId = bakData.readUnsignedInt();
            ItemManager.removeItem(itemId,1);
            i++;
         }
         snowmanList.some(function(param1:Object, param2:int, param3:Array):Boolean
         {
            if(snowmanInfo.snowmanId == param1.snowmanId)
            {
               SnowmanInfo(param1).snowmanSchedule = snowmanInfo.snowmanSchedule;
               SnowmanInfo(param1).snowmanState = snowmanInfo.snowmanState;
               eventDispatch.dispatchEvent(new CommEvent(CLAMP_SNOWMAN_STATE_CHANGE,null));
               return true;
            }
            return false;
         });
      }
      
      public static function exchangeSnowman(param1:uint) : void
      {
         SocketConnection.addCmdListener(CommandID.SNOWMAN_GET_REWARD,exchangeSnowmanBack);
         SocketConnection.send(CommandID.SNOWMAN_GET_REWARD,param1);
      }
      
      private static function exchangeSnowmanBack(param1:SocketEvent) : void
      {
         var bakData:ByteArray;
         var snowmanInfo:SnowmanInfo = null;
         var rewardItemId:uint = 0;
         var evt:SocketEvent = param1;
         SocketConnection.removeCmdListener(CommandID.SNOWMAN_GET_REWARD,exchangeSnowmanBack);
         bakData = evt.data as ByteArray;
         bakData.position = 0;
         snowmanInfo = new SnowmanInfo(bakData);
         rewardItemId = bakData.readUnsignedInt();
         snowmanList.some(function(param1:Object, param2:int, param3:Array):Boolean
         {
            if(snowmanInfo.snowmanId == param1.snowmanId)
            {
               SnowmanInfo(param1).snowmanState = 2;
               eventDispatch.dispatchEvent(new CommEvent(CLAMP_SNOWMAN_GET_REWARD,rewardItemId));
               return true;
            }
            return false;
         });
      }
      
      public static function get eventDispatch() : EventDispatcher
      {
         if(!_eventDispatch)
         {
            _eventDispatch = new EventDispatcher();
         }
         return _eventDispatch;
      }
   }
}

