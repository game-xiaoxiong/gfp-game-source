package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.events.CommEvent;
   import com.gfp.core.info.SnowCarnivalRewardInfo;
   import com.gfp.core.net.SocketConnection;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import flash.utils.ByteArray;
   import org.taomee.net.SocketEvent;
   
   public class SnowCarnivalManager extends EventDispatcher
   {
      
      private static var _instance:SnowCarnivalManager;
      
      public static const SNOW_CARNIVAL_GET_LIST:String = "SNOW_CARNIVAL_GET_LIST";
      
      public static const SNOW_BIG_ITEM_ID:uint = 3;
      
      public var rewardUserList:Array;
      
      public var canGetReward:int;
      
      public var canGetRewardUniqueIds:Array;
      
      public function SnowCarnivalManager(param1:IEventDispatcher = null)
      {
         super(param1);
         this.rewardUserList = [];
         this.canGetRewardUniqueIds = [];
      }
      
      public static function get instance() : SnowCarnivalManager
      {
         if(!_instance)
         {
            _instance = new SnowCarnivalManager();
         }
         return _instance;
      }
      
      public function getAwardUserList() : void
      {
         SocketConnection.addCmdListener(CommandID.SNOW_CARNIVAL_GET_LIST,this.getAwardUserListBack);
         SocketConnection.send(CommandID.SNOW_CARNIVAL_GET_LIST);
      }
      
      private function getAwardUserListBack(param1:SocketEvent) : void
      {
         var _loc5_:SnowCarnivalRewardInfo = null;
         SocketConnection.removeCmdListener(CommandID.SNOW_CARNIVAL_GET_LIST,this.getAwardUserListBack);
         this.rewardUserList = [];
         this.canGetRewardUniqueIds = [];
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         this.canGetReward = 0;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = new SnowCarnivalRewardInfo(_loc2_);
            if(_loc5_.userId == MainManager.actorID && _loc5_.roleTime == MainManager.actorInfo.createTime && _loc5_.rewardId == SNOW_BIG_ITEM_ID && _loc5_.rewardFlag == 0)
            {
               ++this.canGetReward;
               this.canGetRewardUniqueIds.push(_loc5_.uniqueId);
            }
            this.rewardUserList.push(_loc5_);
            _loc4_++;
         }
         this.rewardUserList = this.rewardUserList.sortOn("rewardTime");
         this.dispatchEvent(new CommEvent(SNOW_CARNIVAL_GET_LIST));
      }
      
      public function reduceOneReward() : void
      {
         this.canGetRewardUniqueIds.shift();
         --this.canGetReward;
      }
   }
}

