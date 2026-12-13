package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.events.DataEvent;
   import com.gfp.core.info.FightTeamInfo;
   import com.gfp.core.info.FightTeamsInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.utils.ByteArrayUtil;
   import com.gfp.core.utils.StringConstants;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import org.taomee.ds.HashMap;
   import org.taomee.net.SocketEvent;
   
   public class FightTeamsManager extends EventDispatcher
   {
      
      private static var _instance:FightTeamsManager;
      
      public static const ON_ALL_TEAMS_INFO_READY:String = "on_all_teams_info_ready";
      
      public static const TEAM_MEMBER_INFO_READY:String = "team_member_info_ready";
      
      public static const TEAM_EXP:Array = [60000,120000,240000,480000,960000,1920000,2840000,5680000,11360000];
      
      private var _dataArr:Vector.<FightTeamsInfo>;
      
      private var _memberInfoMap:HashMap;
      
      private var _fightServerArr:Array;
      
      public var teamIconData:BitmapData;
      
      public function FightTeamsManager()
      {
         super();
      }
      
      public static function get instance() : FightTeamsManager
      {
         if(_instance == null)
         {
            _instance = new FightTeamsManager();
         }
         return _instance;
      }
      
      public function get dataArr() : Vector.<FightTeamsInfo>
      {
         return this._dataArr;
      }
      
      public function reqAllTeamsInfo() : void
      {
         this.reqFromServer();
      }
      
      private function reqFromServer() : void
      {
         SocketConnection.addCmdListener(CommandID.TEAM_ALL_TEAM_INFO,this.onAllTeamInfo);
         SocketConnection.send(CommandID.TEAM_ALL_TEAM_INFO);
      }
      
      private function onAllTeamInfo(param1:SocketEvent) : void
      {
         var _loc5_:FightTeamsInfo = null;
         this._dataArr = new Vector.<FightTeamsInfo>();
         SocketConnection.removeCmdListener(CommandID.TEAM_ALL_TEAM_INFO,this.onAllTeamInfo);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = new FightTeamsInfo(_loc2_);
            _loc5_.index = _loc4_ + 1;
            this._dataArr.push(_loc5_);
            _loc4_++;
         }
         dispatchEvent(new Event(ON_ALL_TEAMS_INFO_READY));
      }
      
      public function createTeam(param1:String, param2:int) : void
      {
         var _loc3_:ByteArray = ByteArrayUtil.getStringByteArray(param1,16);
         var _loc4_:ByteArray = new ByteArray();
         _loc4_.writeUnsignedInt(param2);
         _loc4_.writeBytes(_loc3_,0,_loc3_.length);
         SocketConnection.send(CommandID.TEAM_CREATE,_loc4_);
      }
      
      public function isCanCreateTeam() : Boolean
      {
         if(MainManager.actorInfo.lv < 30)
         {
            AlertManager.showSimpleAlarm("小侠士, 快快升到 " + 30 + " 级就可以创建侠士团了哟");
            return false;
         }
         if(MainManager.actorInfo.fightTeamId > 0)
         {
            AlertManager.showSimpleAlarm("小侠士,你已经加入了侠士团,不可再建立侠士团");
            return false;
         }
         return true;
      }
      
      public function requestTeamMemberInfo(param1:int) : void
      {
         var _loc2_:FightTeamInfo = null;
         if(Boolean(this._memberInfoMap) && Boolean(this._memberInfoMap.containsKey(param1)) && param1 != MainManager.actorInfo.fightTeamId)
         {
            _loc2_ = this._memberInfoMap.getValue(param1);
            this.dispathMemeberInfoEvent(_loc2_);
         }
         else
         {
            SocketConnection.addCmdListener(CommandID.TEAM_MEMBER_INFO,this.onTeamMemberInfoSock);
            SocketConnection.send(CommandID.TEAM_MEMBER_INFO,param1);
         }
      }
      
      public function getMemberOfficeId(param1:int, param2:UserInfo) : int
      {
         var _loc3_:FightTeamInfo = this._memberInfoMap.getValue(param1);
         var _loc4_:String = param2.userID + StringConstants.SIGN + param2.createTime;
         if(_loc3_)
         {
            return _loc3_.teamMemberOffice.getValue(_loc4_);
         }
         return -1;
      }
      
      private function onTeamMemberInfoSock(param1:SocketEvent) : void
      {
         var _loc2_:FightTeamInfo = null;
         SocketConnection.removeCmdListener(CommandID.TEAM_MEMBER_INFO,this.onTeamMemberInfoSock);
         if(param1)
         {
            _loc2_ = param1.data as FightTeamInfo;
         }
         else
         {
            _loc2_ = new FightTeamInfo(null);
            _loc2_.initTestData();
         }
         if(this._memberInfoMap == null)
         {
            this._memberInfoMap = new HashMap();
         }
         this._memberInfoMap.add(_loc2_.teamID,_loc2_);
         this.dispathMemeberInfoEvent(_loc2_);
      }
      
      private function dispathMemeberInfoEvent(param1:FightTeamInfo) : void
      {
         dispatchEvent(new DataEvent(TEAM_MEMBER_INFO_READY,param1));
      }
      
      public function addTeamExP(param1:uint, param2:int) : void
      {
         var _loc3_:FightTeamInfo = null;
         if(this._memberInfoMap != null)
         {
            _loc3_ = this._memberInfoMap.getValue(param1);
            if(_loc3_)
            {
               _loc3_.addTeamExp(param2);
            }
         }
      }
      
      public function caculateLv(param1:uint) : uint
      {
         var _loc2_:* = int(TEAM_EXP.length - 1);
         while(_loc2_ >= 0)
         {
            if(param1 >= TEAM_EXP[_loc2_])
            {
               return _loc2_ + 2;
            }
            _loc2_--;
         }
         return 1;
      }
      
      public function caculatePercent(param1:uint) : Number
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:Number = 0;
         var _loc3_:uint = this.caculateLv(param1);
         if(_loc3_ == 1)
         {
            _loc2_ = param1 / TEAM_EXP[_loc3_ - 1];
         }
         else
         {
            _loc4_ = param1 - TEAM_EXP[_loc3_ - 2];
            _loc5_ = TEAM_EXP[_loc3_ - 1] - TEAM_EXP[_loc3_ - 2];
            _loc2_ = _loc4_ / _loc5_;
         }
         _loc2_ = _loc2_ > 1 ? 1 : _loc2_;
         return _loc2_ < 0 ? 0 : _loc2_;
      }
      
      public function caculatePercentText(param1:uint) : String
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:uint = this.caculateLv(param1);
         if(_loc2_ == 1)
         {
            return param1 + "/" + TEAM_EXP[_loc2_ - 1];
         }
         _loc3_ = param1 - TEAM_EXP[_loc2_ - 2];
         _loc4_ = TEAM_EXP[_loc2_ - 1] - TEAM_EXP[_loc2_ - 2];
         return _loc3_ + "/" + _loc4_;
      }
      
      public function isFightServer() : Boolean
      {
         if(this._fightServerArr == null)
         {
            this._fightServerArr = ClientConfig.getServerRandeMaxMin(1);
         }
         if(this._fightServerArr != null)
         {
            return MainManager.serverID >= this._fightServerArr[0] && MainManager.serverID <= this._fightServerArr[1];
         }
         return false;
      }
      
      public function hasIcon() : Boolean
      {
         if(MainManager.actorInfo.fightTeamId <= 0)
         {
            return false;
         }
         if(this.teamIconData)
         {
            return true;
         }
         return false;
      }
   }
}

