package com.gfp.core.info
{
   import com.gfp.core.info.fightTeam.FightTeamSummonInfo;
   import com.gfp.core.language.ModuleLanguageDefine;
   import com.gfp.core.manager.FightTeamsManager;
   import com.gfp.core.utils.StringConstants;
   import com.gfp.core.utils.TimeUtil;
   import flash.utils.IDataInput;
   import org.taomee.ds.HashMap;
   
   public class FightTeamInfo
   {
      
      public var teamID:int;
      
      public var teamName:String;
      
      public var teamLv:uint;
      
      public var teamExp:uint;
      
      private var _teamMemberNum:uint;
      
      public var teamIntegral:uint;
      
      public var lastPayCoinSeconds:int;
      
      public var teamMasterID:uint;
      
      public var teamMasterCreteTime:uint;
      
      public var teamIndex:uint;
      
      public var orderIndex:int;
      
      public var recommendValue:int;
      
      public var recommendEndSeconds:int;
      
      public var iconType:int;
      
      public var joinType:int;
      
      public var applyInMembers:Vector.<UserInfo>;
      
      public var summons:Vector.<FightTeamSummonInfo>;
      
      public var teamMemberArr:Vector.<FightTeamMemberInfo>;
      
      public var teamMemberOffice:HashMap = new HashMap();
      
      public var announcement:String;
      
      public var memberTitles:Vector.<String>;
      
      public function FightTeamInfo(param1:IDataInput)
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:uint = 0;
         var _loc6_:UserInfo = null;
         var _loc7_:UserInfo = null;
         var _loc8_:String = null;
         var _loc9_:FightTeamMemberInfo = null;
         super();
         this.teamMemberArr = new Vector.<FightTeamMemberInfo>();
         this.memberTitles = new Vector.<String>();
         if(param1)
         {
            this.teamID = param1.readUnsignedInt();
            this.orderIndex = param1.readUnsignedInt();
            this.teamMasterID = param1.readUnsignedInt();
            this.teamMasterCreteTime = param1.readUnsignedInt();
            this.teamIntegral = param1.readUnsignedInt();
            this.lastPayCoinSeconds = param1.readUnsignedInt();
            this.teamIndex = param1.readUnsignedInt();
            this.teamName = param1.readUTFBytes(16);
            this.teamExp = param1.readUnsignedInt();
            _loc2_ = int(param1.readUnsignedInt());
            this.applyInMembers = new Vector.<UserInfo>();
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _loc7_ = new UserInfo();
               _loc7_.userID = param1.readUnsignedInt();
               _loc7_.createTime = param1.readUnsignedInt();
               this.applyInMembers.push(_loc7_);
               _loc3_++;
            }
            this.recommendValue = param1.readUnsignedInt();
            this.recommendEndSeconds = param1.readUnsignedInt();
            this.iconType = param1.readUnsignedInt();
            this.joinType = param1.readUnsignedInt();
            _loc4_ = 0;
            while(_loc4_ < 5)
            {
               _loc8_ = param1.readUTFBytes(16);
               if(_loc8_ == "")
               {
                  _loc8_ = ModuleLanguageDefine.PALADIN_TEAM_OFFICE[_loc4_ + 1];
               }
               this.memberTitles.push(_loc8_);
               _loc4_++;
            }
            this.updateFightTeamSummon(param1);
            this.teamLv = FightTeamsManager.instance.caculateLv(this.teamExp);
            this.announcement = param1.readUTFBytes(240);
            _loc5_ = param1.readUnsignedInt();
            this._teamMemberNum = _loc5_;
            _loc4_ = 0;
            while(_loc4_ < _loc5_)
            {
               _loc9_ = new FightTeamMemberInfo(param1);
               this.teamMemberOffice.add(_loc9_.userInfo.userID + StringConstants.SIGN + _loc9_.userInfo.createTime,_loc9_.officeId);
               this.teamMemberArr.push(_loc9_);
               _loc4_++;
            }
         }
      }
      
      public function updateFightTeamSummon(param1:IDataInput) : void
      {
         var _loc4_:FightTeamSummonInfo = null;
         this.summons = new Vector.<FightTeamSummonInfo>();
         var _loc2_:int = int(param1.readUnsignedInt());
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new FightTeamSummonInfo();
            _loc4_.summonID = param1.readUnsignedInt();
            _loc4_.growth = param1.readUnsignedInt();
            if(_loc4_.summonID > 0)
            {
               this.summons.push(_loc4_);
            }
            _loc3_++;
         }
      }
      
      public function getLeaderInfo() : FightTeamMemberInfo
      {
         var _loc1_:FightTeamMemberInfo = null;
         for each(_loc1_ in this.teamMemberArr)
         {
            if(_loc1_.userInfo.userID == this.teamMasterID && _loc1_.userInfo.createTime == this.teamMasterCreteTime)
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      public function changeMemberOffice(param1:uint, param2:uint, param3:uint) : void
      {
         var _loc4_:FightTeamMemberInfo = null;
         this.teamMemberOffice.remove(param1 + StringConstants.SIGN + param2);
         this.teamMemberOffice.add(param1 + StringConstants.SIGN + param2,param3);
         for each(_loc4_ in this.teamMemberArr)
         {
            if(_loc4_.userInfo.userID == param1 && _loc4_.userInfo.createTime == param2)
            {
               _loc4_.officeId = param3;
               break;
            }
         }
      }
      
      public function setTeamIntegral(param1:uint) : void
      {
         this.teamIntegral = param1;
      }
      
      public function setTeamExp(param1:uint) : void
      {
         this.teamExp = param1;
         var _loc2_:uint = uint(FightTeamsManager.TEAM_EXP[FightTeamsManager.TEAM_EXP.length - 1]);
         if(this.teamExp >= _loc2_)
         {
            this.teamExp = _loc2_;
         }
         this.teamLv = FightTeamsManager.instance.caculateLv(this.teamExp);
      }
      
      public function addTeamExp(param1:uint) : void
      {
         this.teamExp += param1;
         var _loc2_:uint = uint(FightTeamsManager.TEAM_EXP[FightTeamsManager.TEAM_EXP.length - 1]);
         if(this.teamExp >= _loc2_)
         {
            this.teamExp = _loc2_;
         }
         this.teamLv = FightTeamsManager.instance.caculateLv(this.teamExp);
      }
      
      public function todayPayedCoin() : Boolean
      {
         var _loc1_:Date = new Date();
         _loc1_.time = this.lastPayCoinSeconds * 1000;
         var _loc2_:Date = TimeUtil.getSeverDateObject();
         return _loc1_.fullYear == _loc2_.fullYear && _loc1_.month == _loc2_.month && _loc1_.date == _loc2_.date;
      }
      
      public function getSummonInfo(param1:int) : FightTeamSummonInfo
      {
         var _loc2_:FightTeamSummonInfo = null;
         for each(_loc2_ in this.summons)
         {
            if(_loc2_.configID == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function get teamMemberNum() : uint
      {
         if(this.teamMemberArr)
         {
            return this.teamMemberArr.length;
         }
         return 0;
      }
      
      public function initTestData() : void
      {
      }
   }
}

