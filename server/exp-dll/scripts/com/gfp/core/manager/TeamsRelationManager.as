package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.events.DataEvent;
   import com.gfp.core.events.UserEvent;
   import com.gfp.core.info.FightTeamBeInviteInfo;
   import com.gfp.core.info.FightTeamInfo;
   import com.gfp.core.info.FightTeamMemberInfo;
   import com.gfp.core.info.OnLineInfo;
   import com.gfp.core.info.TeamMemberOnlineChangeInfo;
   import com.gfp.core.info.TeamMemberUpdateInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.info.fightTeam.FightTeamSummonConfig;
   import com.gfp.core.info.fightTeam.FightTeamSummonInfo;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.ui.alert.TextAlert;
   import com.gfp.core.utils.StringConstants;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import org.taomee.net.SocketEvent;
   
   public class TeamsRelationManager extends EventDispatcher
   {
      
      private static var _instance:TeamsRelationManager;
      
      public static const PALADIN_TEAM_OFFICE:Array = [1,2,3,4,5];
      
      public static const PALADIN_TEAM_OFFICE_NUM:Array = [];
      
      private static var _FIGHT_TEAM_MEMBER_MAX:uint = 25;
      
      public static const FIGHT_TEAM_MIN_LV:uint = 30;
      
      public static const FIGHT_TEAM_MEMBER_INFO_READY:String = "fight_team_member_info_ready";
      
      public static const FIGHT_TEAM_MEMBER_UPDATE:String = "fight_team_member_update";
      
      public static const FIGHT_TEAM_OFFICE_UPDATE:String = "fight_team_office_update";
      
      public static const FIGHT_TEAM_ANNOUNCEMENT_UPDATE:String = "fight_team_announcement_update";
      
      public static const APPLY_JOIN_RESPONSE:String = "apply_join_response";
      
      public static const SUMMON_INTIMACY_UPDATE:String = "summon_intimacy_update";
      
      public static const SUMMON_EVOLVE:String = "summon_evolve";
      
      public static var NUMS:Array = [30,35,40,45,50,60,70,80,90,100];
      
      private var _fightTeamsMemberInfo:FightTeamInfo;
      
      private var _loopIndex:uint;
      
      private var _leaderInfo:UserInfo;
      
      private var _fightTeamBeInviteInfo:FightTeamBeInviteInfo;
      
      private var _isGetSimpleInfo:Boolean;
      
      public var appliedTeamIDs:Array;
      
      private var _summonAddProp0:Array = [["5|500","5|800","5|1200","5|2000","5|3200","5|5000"],["5|1000","5|2000","5|3600","5|6000","5|1000","5|18000"]];
      
      private var _summonAddProp1:Array = [["7|50","7|80","7|120","7|200","7|320","7|500"],["7|100","7|200","7|360","7|600","7|100","7|1800"]];
      
      private var _summonAddProp2:Array = [["11|50","11|80","11|120","11|200","11|320","11|500"],["11|100","11|200","11|360","11|600","11|100","11|1800"]];
      
      public function TeamsRelationManager()
      {
         super();
         PALADIN_TEAM_OFFICE_NUM[0] = [1,1,3,29,29];
         PALADIN_TEAM_OFFICE_NUM[1] = [1,1,4,34,34];
         PALADIN_TEAM_OFFICE_NUM[2] = [1,1,5,39,39];
         PALADIN_TEAM_OFFICE_NUM[3] = [1,2,5,44,44];
         PALADIN_TEAM_OFFICE_NUM[4] = [1,2,6,49,49];
         PALADIN_TEAM_OFFICE_NUM[5] = [1,2,7,59,59];
         PALADIN_TEAM_OFFICE_NUM[6] = [1,2,8,69,69];
         PALADIN_TEAM_OFFICE_NUM[7] = [1,2,9,79,79];
         PALADIN_TEAM_OFFICE_NUM[8] = [1,3,9,89,89];
         PALADIN_TEAM_OFFICE_NUM[9] = [1,3,10,99,99];
         SocketConnection.addCmdListener(CommandID.TEAM_CHANGE_OFFICE,this.whenChangeOfficeHandler);
         SocketConnection.addCmdListener(CommandID.TEAM_ASSIGNMENT_LEADER,this.onAssignmengLeader);
         SocketConnection.addCmdListener(CommandID.TEAM_CHANGE_ANNOUNCEMENT,this.whenAnnouncementChange);
         SocketConnection.addCmdListener(CommandID.TEAM_CHANGE_NAME,this.changeNameBackHandler);
         SocketConnection.addCmdListener(CommandID.TEAM_APPLY_IN,this.responseApplyJoin);
         SocketConnection.addCmdListener(CommandID.TEAM_APPLY_RESULT_TO_USER,this.responseApplyResult);
         this.addTeamProp();
         this.appliedTeamIDs = [];
         var _loc1_:int = int(ActivityExchangeTimesManager.getTimes(6527));
         _loc1_ > 0 && this.appliedTeamIDs.push(_loc1_);
         _loc1_ = int(ActivityExchangeTimesManager.getTimes(6528));
         _loc1_ > 0 && this.appliedTeamIDs.push(_loc1_);
         _loc1_ = int(ActivityExchangeTimesManager.getTimes(6529));
         _loc1_ > 0 && this.appliedTeamIDs.push(_loc1_);
      }
      
      public static function get instance() : TeamsRelationManager
      {
         if(_instance == null)
         {
            _instance = new TeamsRelationManager();
         }
         return _instance;
      }
      
      public static function get FIGHT_TEAM_MEMBER_MAX() : uint
      {
         return NUMS[instance.fightTeamsMemberInfo.teamLv - 1];
      }
      
      public function setup() : void
      {
         if(MainManager.actorInfo.fightTeamId > 0)
         {
            this.reqFightTeamsMemberInfo();
         }
         SocketConnection.addCmdListener(CommandID.TEAM_BE_INVITE,this.onTeamBeInviteSocket);
      }
      
      private function responseApplyResult(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:Boolean = _loc2_.readUnsignedInt() == 3;
         _loc2_.readUnsignedInt();
         var _loc4_:int = int(_loc2_.readUnsignedInt());
         var _loc5_:int = this.appliedTeamIDs.indexOf(_loc4_);
         if(_loc5_ != -1)
         {
            this.appliedTeamIDs.splice(_loc5_,1);
         }
         if(_loc3_)
         {
            MainManager.actorInfo.fightTeamId = _loc4_;
            AlertManager.showSimpleAlarm("恭喜你, 小侠士你已成功的加入了侠士团" + _loc4_);
            TeamsRelationManager.instance.reqFightTeamsMemberInfo();
            this.appliedTeamIDs = [];
         }
         else
         {
            AlertManager.showSimpleAlarm("小侠士，侠士团" + _loc4_ + "拒绝了您的请求");
         }
         dispatchEvent(new Event(APPLY_JOIN_RESPONSE));
      }
      
      public function applyJoin(param1:int) : Boolean
      {
         if(this.todayLeaveTeam())
         {
            AlertManager.showSimpleAlarm("今日退过侠士团，请明日再来！");
            return false;
         }
         if(MainManager.actorInfo.fightTeamId > 0)
         {
            AlertManager.showSimpleAlarm("小侠士,你已经加入了侠士团，不可再申请加入！");
            return false;
         }
         if(this.appliedTeamIDs.length >= 3)
         {
            AlertManager.showSimpleAlarm("你今天已经申请了3个侠士团了，请耐心等待审核或取消后再申请！");
            return false;
         }
         SocketConnection.send(CommandID.TEAM_APPLY_IN,1,param1);
         return true;
      }
      
      public function cancelApplyJoin(param1:int) : Boolean
      {
         if(MainManager.actorInfo.fightTeamId > 0)
         {
            AlertManager.showSimpleAlarm("小侠士,你已经加入了侠士团，不可取消！");
            return false;
         }
         if(this.appliedTeamIDs.indexOf(param1) == -1)
         {
            AlertManager.showSimpleAlarm("请求的侠士团id非法！");
            return false;
         }
         SocketConnection.send(CommandID.TEAM_APPLY_IN,2,param1);
         return true;
      }
      
      private function responseApplyJoin(param1:SocketEvent) : void
      {
         var _loc5_:int = 0;
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:int = int(_loc2_.readUnsignedInt());
         if(_loc3_ == 1)
         {
            this.appliedTeamIDs.push(_loc4_);
            AlertManager.showSimpleAlarm("你的申请已经提交，请耐心等待审核！");
         }
         else if(_loc3_ == 2)
         {
            _loc5_ = this.appliedTeamIDs.indexOf(_loc4_);
            if(_loc5_ != -1)
            {
               this.appliedTeamIDs.splice(_loc5_,1);
            }
         }
         else if(_loc3_ == 77777)
         {
            MainManager.actorInfo.fightTeamId = _loc4_;
            AlertManager.showSimpleAlarm("恭喜你,小侠士你已成功加入了侠士团" + _loc4_);
            TeamsRelationManager.instance.reqFightTeamsMemberInfo();
            this.appliedTeamIDs = [];
         }
         dispatchEvent(new Event(APPLY_JOIN_RESPONSE));
      }
      
      private function changeNameBackHandler(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         var _loc3_:String = _loc2_.readUTFBytes(16);
         var _loc4_:String = _loc2_.readUTFBytes(16);
         this._fightTeamsMemberInfo.teamName = _loc4_;
         TextAlert.show(_loc3_ + "将侠士团的名称修改为:" + _loc4_);
      }
      
      public function reqFightTeamsMemberInfo() : void
      {
         this.sendToGetFightTeamsMemberInfo();
      }
      
      private function sendToGetFightTeamsMemberInfo() : void
      {
         FightTeamsManager.instance.addEventListener(FightTeamsManager.TEAM_MEMBER_INFO_READY,this.onTeamMemberInfoSock);
         FightTeamsManager.instance.requestTeamMemberInfo(MainManager.actorInfo.fightTeamId);
      }
      
      private function onTeamMemberInfoSock(param1:DataEvent) : void
      {
         var _loc2_:FightTeamInfo = null;
         var _loc3_:FightTeamMemberInfo = null;
         if(param1)
         {
            _loc2_ = param1.data as FightTeamInfo;
            if(_loc2_.teamID == MainManager.actorInfo.fightTeamId)
            {
               FightTeamsManager.instance.removeEventListener(FightTeamsManager.TEAM_MEMBER_INFO_READY,this.onTeamMemberInfoSock);
               this._fightTeamsMemberInfo = param1.data as FightTeamInfo;
               UserInfoManager.seeOnLine(this.getMemberIdList(),this.onOnlineInfo);
               MainManager.actorInfo.fightTeamName = this._fightTeamsMemberInfo.teamName;
               _loc3_ = this.getMemberInfo(MainManager.actorID,MainManager.actorInfo.createTime);
               if(_loc3_)
               {
                  MainManager.actorInfo.fightTeamJobName = this._fightTeamsMemberInfo.memberTitles[_loc3_.officeId - 1];
                  MainManager.actorInfo.dispatchEvent(new UserEvent(UserEvent.FIGHT_TEAM_INFO_CHANGE));
               }
            }
         }
         else
         {
            this._fightTeamsMemberInfo = new FightTeamInfo(null);
            this._fightTeamsMemberInfo.initTestData();
         }
         dispatchEvent(new Event(FIGHT_TEAM_MEMBER_INFO_READY));
         if(this.isTeamLeader())
         {
            this._leaderInfo = MainManager.actorInfo;
         }
      }
      
      private function onOnlineInfo(param1:Array) : void
      {
         var _loc5_:OnLineInfo = null;
         var _loc6_:FightTeamMemberInfo = null;
         var _loc7_:UserInfo = null;
         var _loc2_:int = int(param1.length);
         var _loc3_:Vector.<FightTeamMemberInfo> = this._fightTeamsMemberInfo.teamMemberArr;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = param1[_loc4_] as OnLineInfo;
            for each(_loc6_ in _loc3_)
            {
               _loc7_ = _loc6_.userInfo;
               if(_loc7_.userID == _loc5_.userID && _loc7_.createTime == _loc5_.roleTime)
               {
                  _loc7_.serverID = _loc5_.serverID;
               }
            }
            _loc4_++;
         }
         dispatchEvent(new Event(TeamsRelationManager.FIGHT_TEAM_MEMBER_UPDATE));
      }
      
      private function getMemberIdList() : Array
      {
         var _loc3_:FightTeamMemberInfo = null;
         var _loc1_:Vector.<FightTeamMemberInfo> = this._fightTeamsMemberInfo.teamMemberArr;
         var _loc2_:Array = new Array();
         for each(_loc3_ in _loc1_)
         {
            _loc2_.push(_loc3_.userInfo.userID);
         }
         return _loc2_;
      }
      
      public function getMemberInfo(param1:uint, param2:uint) : FightTeamMemberInfo
      {
         var _loc4_:FightTeamMemberInfo = null;
         var _loc3_:Vector.<FightTeamMemberInfo> = this._fightTeamsMemberInfo.teamMemberArr;
         for each(_loc4_ in _loc3_)
         {
            if(_loc4_.userInfo.userID == param1 && _loc4_.userInfo.createTime == param2)
            {
               return _loc4_;
            }
         }
         return null;
      }
      
      public function getTeamSimpleInfo() : void
      {
         if(this._fightTeamsMemberInfo == null)
         {
            return;
         }
         if(this._isGetSimpleInfo)
         {
            this.teamMemberUpdate();
            return;
         }
         var _loc1_:UserInfo = new UserInfo();
         _loc1_.userID = this._fightTeamsMemberInfo.teamMemberArr[0].userInfo.userID;
         _loc1_.createTime = this._fightTeamsMemberInfo.teamMemberArr[0].userInfo.createTime;
         this._loopIndex = 0;
         this.getSimpleInfo(_loc1_);
      }
      
      private function getSimpleInfo(param1:UserInfo) : void
      {
         if(param1.equals(MainManager.actorInfo))
         {
            this.loopSimpleInfo(MainManager.actorInfo);
         }
         else
         {
            UserInfoManager.upDateSimpleInfo(param1,this.loopSimpleInfo);
         }
      }
      
      private function loopSimpleInfo(param1:UserInfo) : void
      {
         var _loc2_:uint = 0;
         if(param1.userID != 0)
         {
            _loc2_ = this._fightTeamsMemberInfo.teamMemberArr[this._loopIndex].userInfo.serverID;
            param1.serverID = _loc2_;
            this._fightTeamsMemberInfo.teamMemberArr[this._loopIndex].userInfo = param1;
         }
         this._loopIndex += 1;
         if(this._loopIndex >= this._fightTeamsMemberInfo.teamMemberArr.length)
         {
            this.teamMemberUpdate();
            return;
         }
         param1 = new UserInfo();
         param1.userID = this._fightTeamsMemberInfo.teamMemberArr[this._loopIndex].userInfo.userID;
         param1.createTime = this._fightTeamsMemberInfo.teamMemberArr[this._loopIndex].userInfo.createTime;
         this.getSimpleInfo(param1);
      }
      
      public function get fightTeamsMemberInfo() : FightTeamInfo
      {
         return this._fightTeamsMemberInfo;
      }
      
      public function isTeamLeader() : FightTeamInfo
      {
         if(this._fightTeamsMemberInfo)
         {
            if(this._fightTeamsMemberInfo.teamMasterID == MainManager.actorInfo.userID && this._fightTeamsMemberInfo.teamMasterCreteTime == MainManager.actorInfo.createTime)
            {
               return this._fightTeamsMemberInfo;
            }
         }
         return null;
      }
      
      public function checkTeamLeader(param1:uint, param2:uint) : Boolean
      {
         return this._fightTeamsMemberInfo.teamMasterID == param1 && this._fightTeamsMemberInfo.teamMasterCreteTime == param2;
      }
      
      public function KickOutMember(param1:uint, param2:uint) : void
      {
         this.sendLeave(param1,param2);
      }
      
      public function leave(param1:uint, param2:uint) : void
      {
         this.sendLeave(param1,param2);
      }
      
      public function deleteTeam() : void
      {
         SocketConnection.send(CommandID.TEAM_DELETE,MainManager.actorInfo.fightTeamId);
      }
      
      public function onTeamDelete() : void
      {
         MainManager.actorInfo.fightTeamId = 0;
         this._fightTeamsMemberInfo = null;
         TeamsRelationManager._instance.deleteTeamBack();
         ModuleManager.destroy(ClientConfig.getAppModule("FightTeamsMemberListPanel"));
         this._isGetSimpleInfo = false;
      }
      
      private function sendLeave(param1:uint, param2:uint) : void
      {
         SocketConnection.send(CommandID.TEAM_MEMEBER_LEAVE,param1,param2);
      }
      
      public function getSealfTeamName() : String
      {
         if(this._fightTeamsMemberInfo)
         {
            return this._fightTeamsMemberInfo.teamName;
         }
         return "";
      }
      
      public function getSealfTeamID() : String
      {
         if(this._fightTeamsMemberInfo)
         {
            return String(this._fightTeamsMemberInfo.teamID);
         }
         return "";
      }
      
      private function requestTeamLeaderInfo() : void
      {
         this._leaderInfo = new UserInfo();
         this._leaderInfo.userID = this._fightTeamsMemberInfo.teamMasterID;
         this._leaderInfo.createTime = this._fightTeamsMemberInfo.teamMasterCreteTime;
         UserInfoManager.getSimpleInfo(this._fightTeamsMemberInfo.teamMasterID,this._fightTeamsMemberInfo.teamMasterCreteTime,this.onGetLeaderInfo,true);
      }
      
      private function onGetLeaderInfo(param1:UserInfo) : void
      {
         this._leaderInfo = param1;
      }
      
      public function inviteTeamMember(param1:UserInfo) : void
      {
         if(MainManager.actorInfo.fightTeamId <= 0)
         {
            AlertManager.showSimpleAlarm("还没有侠士团，无法邀请他人!");
            return;
         }
         SocketConnection.send(CommandID.TEAM_INVITE,param1.userID);
         SocketConnection.addCmdListener(CommandID.TEAM_ANSWER_FROM_INVITE,this.onAnswerFromInvite);
         TextAlert.show("对 " + param1.nick + " 的邀请已发出，等待回应");
      }
      
      private function onTeamBeInviteSocket(param1:SocketEvent) : void
      {
         this._fightTeamBeInviteInfo = param1.data as FightTeamBeInviteInfo;
         if(MainManager.actorInfo.fightTeamId <= 0 && MainManager.actorInfo.lv >= FIGHT_TEAM_MIN_LV)
         {
            MessageManager.addFightTeamInviteInfo(this._fightTeamBeInviteInfo);
         }
      }
      
      public function sendJoinResult(param1:uint, param2:uint, param3:Boolean) : void
      {
         if(MainManager.actorInfo.fightTeamId > 0)
         {
            return;
         }
         SocketConnection.send(CommandID.TEAM_ANSWER_BE_INVITE,param1,param2,uint(param3));
      }
      
      private function onAnswerFromInvite(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:uint = _loc2_.readUnsignedInt();
         var _loc5_:String = _loc2_.readUTFBytes(16);
         var _loc6_:uint = _loc2_.readUnsignedInt();
         if(_loc6_ == 0)
         {
            TextAlert.show(_loc5_ + "拒绝了侠士团邀请");
         }
         else if(_loc6_ == 2)
         {
            TextAlert.show(_loc5_ + "接受了你的侠士团邀请");
         }
         else if(_loc6_ == 3)
         {
            TextAlert.show(_loc5_ + " 已加入了某个侠士团");
         }
      }
      
      public function addTeamMember(param1:TeamMemberUpdateInfo) : void
      {
         var _loc2_:UserInfo = null;
         var _loc3_:FightTeamMemberInfo = null;
         if(this._fightTeamsMemberInfo)
         {
            if(this.checkExsitUser(param1))
            {
               return;
            }
            _loc2_ = new UserInfo();
            _loc2_.userID = param1.userId;
            _loc2_.createTime = param1.createTime;
            _loc2_.serverID = param1.serverId;
            _loc3_ = new FightTeamMemberInfo(null);
            _loc3_.userInfo = _loc2_;
            this._fightTeamsMemberInfo.teamMemberArr.push(_loc3_);
            this._fightTeamsMemberInfo.teamMemberOffice.add(param1.userId + StringConstants.SIGN + param1.createTime,0);
            UserInfoManager.upDateSimpleInfo(_loc2_,this.onGetNewMemberInfo);
            this.teamMemberUpdate();
            this.showMemberUpdateInfo(param1.nickName + "加入了侠士团");
            UserInfoManager.seeOnLine(this.getMemberIdList(),this.onOnlineInfo);
         }
      }
      
      private function checkExsitUser(param1:TeamMemberUpdateInfo) : Boolean
      {
         var _loc2_:FightTeamMemberInfo = null;
         var _loc3_:UserInfo = null;
         for each(_loc2_ in this._fightTeamsMemberInfo.teamMemberArr)
         {
            _loc3_ = _loc2_.userInfo;
            if(param1.userId == _loc3_.userID && param1.createTime == _loc3_.createTime)
            {
               return true;
            }
         }
         return false;
      }
      
      private function onGetNewMemberInfo(param1:UserInfo) : void
      {
         var _loc5_:FightTeamMemberInfo = null;
         var _loc2_:Vector.<FightTeamMemberInfo> = this._fightTeamsMemberInfo.teamMemberArr;
         var _loc3_:uint = _loc2_.length;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _loc2_[_loc4_];
            if(_loc5_.userInfo.equals(param1))
            {
               _loc2_[_loc4_].userInfo = param1;
               this.teamMemberUpdate();
               return;
            }
            _loc4_++;
         }
      }
      
      public function subTeamMember(param1:TeamMemberUpdateInfo) : void
      {
         var _loc2_:Vector.<FightTeamMemberInfo> = null;
         var _loc3_:uint = 0;
         var _loc4_:int = 0;
         var _loc5_:UserInfo = null;
         if(this._fightTeamsMemberInfo)
         {
            _loc2_ = this._fightTeamsMemberInfo.teamMemberArr;
            _loc3_ = _loc2_.length;
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc5_ = _loc2_[_loc4_].userInfo;
               if(_loc5_.userID == param1.userId && _loc5_.createTime == param1.createTime)
               {
                  _loc2_.splice(_loc4_,1);
                  if(this.teamMemberUpdateIsSalef(param1))
                  {
                     MainManager.actorInfo.fightTeamId = 0;
                     this._isGetSimpleInfo = false;
                     this._fightTeamsMemberInfo = null;
                     this.showMemberUpdateInfo("小侠士你已离开了侠士团");
                     ModuleManager.destroy(ClientConfig.getAppModule("FightTeamsMemberListPanel"));
                  }
                  else
                  {
                     this.showMemberUpdateInfo(param1.userId + "离开了侠士团");
                     this.teamMemberUpdate();
                     this._fightTeamsMemberInfo.teamMemberOffice.remove(param1.userId + StringConstants.SIGN + param1.createTime);
                  }
                  return;
               }
               _loc4_++;
            }
         }
      }
      
      private function showMemberUpdateInfo(param1:String) : void
      {
         TextAlert.show(param1);
      }
      
      private function teamMemberUpdateIsSalef(param1:TeamMemberUpdateInfo) : Boolean
      {
         return param1.userId == MainManager.actorInfo.userID && param1.createTime == MainManager.actorInfo.createTime;
      }
      
      public function changeMemberOnlineInfo(param1:TeamMemberOnlineChangeInfo) : void
      {
         var _loc5_:UserInfo = null;
         if(this._fightTeamsMemberInfo == null)
         {
            return;
         }
         var _loc2_:Vector.<FightTeamMemberInfo> = this._fightTeamsMemberInfo.teamMemberArr;
         var _loc3_:uint = _loc2_.length;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _loc2_[_loc4_].userInfo;
            if(_loc5_.userID == param1.userId && _loc5_.createTime == param1.createTime)
            {
               _loc5_.serverID = param1.serverId;
               this.teamMemberUpdate();
               return;
            }
            _loc4_++;
         }
      }
      
      private function teamMemberUpdate() : void
      {
         this.sortMemberList();
         dispatchEvent(new Event(FIGHT_TEAM_MEMBER_UPDATE));
      }
      
      public function deleteTeamBack() : void
      {
         this._fightTeamsMemberInfo = null;
      }
      
      private function sortMemberList() : void
      {
         var _loc1_:Vector.<FightTeamMemberInfo> = null;
         if(this._fightTeamsMemberInfo)
         {
            _loc1_ = this._fightTeamsMemberInfo.teamMemberArr;
            _loc1_.sort(this.sortFun);
         }
      }
      
      private function sortFun(param1:FightTeamMemberInfo, param2:FightTeamMemberInfo) : Number
      {
         var _loc3_:UserInfo = param1.userInfo;
         var _loc4_:UserInfo = param2.userInfo;
         var _loc5_:int = _loc3_.priorIndex;
         var _loc6_:int = _loc4_.priorIndex;
         if(_loc3_.serverID)
         {
            _loc5_ += param1.contributeExP;
         }
         if(_loc4_.serverID)
         {
            _loc6_ += param2.contributeExP;
         }
         if(_loc5_ < _loc6_)
         {
            return 1;
         }
         if(_loc5_ > _loc6_)
         {
            return -1;
         }
         return 0;
      }
      
      public function getSelfTeamMemberNum() : int
      {
         if(this._fightTeamsMemberInfo)
         {
            return this._fightTeamsMemberInfo.teamMemberNum;
         }
         return 0;
      }
      
      public function getSelfTeamLv() : int
      {
         if(this._fightTeamsMemberInfo)
         {
            return this._fightTeamsMemberInfo.teamLv;
         }
         return 0;
      }
      
      private function onAssignmengLeader(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:int = int(_loc2_.readUnsignedInt());
         var _loc5_:String = _loc2_.readUTFBytes(16);
         if(this._fightTeamsMemberInfo.teamMasterID != _loc3_)
         {
            this._fightTeamsMemberInfo.changeMemberOffice(this._fightTeamsMemberInfo.teamMasterID,this._fightTeamsMemberInfo.teamMasterCreteTime,0);
         }
         this._fightTeamsMemberInfo.teamMasterID = _loc3_;
         this._fightTeamsMemberInfo.teamMasterCreteTime = _loc4_;
         this._fightTeamsMemberInfo.changeMemberOffice(_loc3_,_loc4_,1);
         dispatchEvent(new Event(FIGHT_TEAM_OFFICE_UPDATE));
         MainManager.actorInfo.dispatchEvent(new UserEvent(UserEvent.FIGHT_TEAM_INFO_CHANGE));
      }
      
      private function whenChangeOfficeHandler(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:String = _loc2_.readUTFBytes(16);
         var _loc4_:uint = _loc2_.readUnsignedInt();
         var _loc5_:uint = _loc2_.readUnsignedInt();
         var _loc6_:uint = _loc2_.readUnsignedInt();
         this._fightTeamsMemberInfo.changeMemberOffice(_loc4_,_loc5_,_loc6_);
         dispatchEvent(new Event(FIGHT_TEAM_OFFICE_UPDATE));
      }
      
      private function whenAnnouncementChange(param1:SocketEvent) : void
      {
         var _loc2_:String = ByteArray(param1.data).readUTFBytes(240);
         this._fightTeamsMemberInfo.announcement = _loc2_;
         dispatchEvent(new Event(FIGHT_TEAM_ANNOUNCEMENT_UPDATE));
      }
      
      public function getMemberOfficeId(param1:UserInfo) : int
      {
         var _loc2_:String = param1.userID + StringConstants.SIGN + param1.createTime;
         if(this._fightTeamsMemberInfo)
         {
            return this._fightTeamsMemberInfo.teamMemberOffice.getValue(_loc2_);
         }
         return -1;
      }
      
      private function destory() : void
      {
         MainManager.actorInfo.fightTeamId = 0;
         SocketConnection.removeCmdListener(CommandID.TEAM_BE_INVITE,this.onTeamBeInviteSocket);
         SocketConnection.removeCmdListener(CommandID.TEAM_CHANGE_OFFICE,this.whenChangeOfficeHandler);
         SocketConnection.removeCmdListener(CommandID.TEAM_ASSIGNMENT_LEADER,this.onAssignmengLeader);
         SocketConnection.removeCmdListener(CommandID.TEAM_CHANGE_ANNOUNCEMENT,this.whenAnnouncementChange);
         SocketConnection.removeCmdListener(CommandID.TEAM_CHANGE_NAME,this.changeNameBackHandler);
         _instance = null;
      }
      
      public function permissionChangeTitle() : Boolean
      {
         var _loc1_:Array = [1];
         if(_loc1_.indexOf(this.getMemberOfficeId(MainManager.actorInfo)) != -1)
         {
            return true;
         }
         return false;
      }
      
      public function permissionChangeAnnouncement() : Boolean
      {
         var _loc1_:Array = [1,2];
         if(_loc1_.indexOf(this.getMemberOfficeId(MainManager.actorInfo)) != -1)
         {
            return true;
         }
         return false;
      }
      
      public function permissionChangeOffice() : Boolean
      {
         var _loc1_:Array = [1];
         if(_loc1_.indexOf(this.getMemberOfficeId(MainManager.actorInfo)) != -1)
         {
            return true;
         }
         return false;
      }
      
      public function permissionAddMember() : Boolean
      {
         var _loc1_:Array = [1,2,3];
         if(_loc1_.indexOf(this.getMemberOfficeId(MainManager.actorInfo)) != -1)
         {
            return true;
         }
         return false;
      }
      
      public function permissionRemoveMember() : Boolean
      {
         var _loc1_:Array = [1];
         if(_loc1_.indexOf(this.getMemberOfficeId(MainManager.actorInfo)) != -1)
         {
            return true;
         }
         return false;
      }
      
      private function addTeamProp() : void
      {
      }
      
      public function getTeamPropString() : String
      {
         var _loc1_:String = null;
         var _loc2_:int = 0;
         var _loc3_:FightTeamSummonInfo = null;
         if(this._fightTeamsMemberInfo)
         {
            _loc1_ = "";
            _loc2_ = 0;
            while(_loc2_ < FightTeamSummonConfig.SUMMONS.length)
            {
               _loc3_ = this._fightTeamsMemberInfo.getSummonInfo(FightTeamSummonConfig.SUMMONS[_loc2_]);
               if(_loc3_)
               {
                  _loc1_ += FightTeamSummonConfig.getSummonAddPropInfo(_loc3_.configID,_loc3_.level,MainManager.actorInfo.isTurnBack) + "\n";
               }
               _loc2_++;
            }
            return _loc1_;
         }
         return "";
      }
      
      public function todayLeaveTeam() : Boolean
      {
         return ActivityExchangeTimesManager.getTimes(1440) > 0;
      }
   }
}

