package com.gfp.core.info
{
   import com.gfp.core.Constant;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.config.xml.PlayerOrgeXMLInfo;
   import com.gfp.core.config.xml.SummonXMLInfo;
   import com.gfp.core.events.UserEvent;
   import com.gfp.core.honor.HonorXMLInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.info.subCareer.SubCareerInfo;
   import com.gfp.core.language.ModuleLanguageDefine;
   import com.gfp.core.manager.ActivityExchangeTimesManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.RideManager;
   import com.gfp.core.manager.SummonManager;
   import com.gfp.core.manager.TasksManager;
   import com.gfp.core.manager.UserInfoManager;
   import com.gfp.core.manager.UserManager;
   import com.gfp.core.player.PlayerType;
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   import flash.utils.ByteArray;
   import flash.utils.IDataInput;
   import org.taomee.ds.HashMap;
   
   public class UserInfo extends EventDispatcher
   {
      
      public var propChangeBackCallFunc:Function;
      
      public var fixedCache:Boolean = false;
      
      public var priorLevel:uint;
      
      public var masterID:uint;
      
      public var userID:uint;
      
      public var createTime:uint;
      
      private var _roleType:uint = 1;
      
      public var timePoke:uint;
      
      private var _hasSimpleInfo:Boolean = false;
      
      public var hasMoreInfo:Boolean = false;
      
      private var _nick:String = "";
      
      public var vip:uint;
      
      public var viped:uint;
      
      public var mapType:uint;
      
      public var mapID:uint;
      
      public var pos:Point = new Point();
      
      private var _coins:int;
      
      private var _silverCoin:int;
      
      public var status:uint;
      
      public var clothes:Vector.<SingleEquipInfo> = new Vector.<SingleEquipInfo>();
      
      public var fashionClothes:Vector.<SingleEquipInfo> = new Vector.<SingleEquipInfo>();
      
      public var equipAddition:EquipAdditionInfo = new EquipAdditionInfo();
      
      private var _serverID:uint;
      
      public var actionID:uint;
      
      public var direction:uint;
      
      public var petNum:uint;
      
      public var timeToday:uint;
      
      public var loginCnt:uint;
      
      public var inviter:uint;
      
      public var teamID:uint;
      
      public var fightBadge:uint;
      
      public var ambassadorTaskState:uint;
      
      public var secretNewsLV:uint;
      
      public var ridedID:uint;
      
      public var heroSoulType:int;
      
      public var changeClothID:uint;
      
      private var _hp:int;
      
      public var mp:int;
      
      public var lv:uint;
      
      private var _exp:Number;
      
      private var _addHp:uint;
      
      private var _addMp:uint;
      
      private var _deExp:uint;
      
      public var skills:Vector.<KeyInfo>;
      
      public var items:Vector.<KeyInfo> = new Vector.<KeyInfo>(4,true);
      
      public var skillPoint:uint;
      
      public var bzdPoint:uint;
      
      public var troop:uint;
      
      public var title:String = "";
      
      public var honor:int;
      
      private var _badge:int;
      
      public var winNum:int;
      
      public var loseNum:int;
      
      public var maxCombo:int;
      
      public var huntAward:int;
      
      public var isCanBeTeacher:Boolean;
      
      public var teacherID:uint;
      
      public var studentID:uint;
      
      public var graduationCount:uint;
      
      public var petAllNum:uint;
      
      public var petMaxLev:uint;
      
      public var bossAchievement:Array = [];
      
      public var fightFlag:uint;
      
      public var monKingWin:uint;
      
      public var curStage:uint;
      
      public var maxStage:uint;
      
      public var maxArenaWins:uint;
      
      public var fightRage:uint;
      
      public var isVip:Boolean;
      
      private var _isYearVip:Boolean;
      
      public var vipLevel:uint;
      
      private var _vip_type:uint;
      
      private var _vipExp:uint;
      
      public var vipDuration:uint;
      
      public var monsterID:uint;
      
      public var skillMonsterID:uint;
      
      public var hammerTime:int = -1;
      
      private var _subCareerHashMap:HashMap = new HashMap();
      
      public var towerInfo:uint;
      
      private var _maxHp:uint;
      
      public var maxMp:uint;
      
      public var cityMaxHp:uint;
      
      public var cityMaxMp:uint;
      
      public var overHeadState:int;
      
      public var achievePoint:uint;
      
      public var titleID:uint;
      
      public var energyPoint:uint;
      
      public var teacherPoint:int;
      
      public var wulinID:uint;
      
      public var heroTermID:uint;
      
      public var defeatHeros:Array = [];
      
      public var heromeetTwoScore:uint;
      
      public var heromeetThreeScore:uint;
      
      private var _fightTeamId:uint;
      
      public var fightTeamName:String;
      
      public var fightTeamJobName:String;
      
      public var allowOrForbidAddFriend:uint;
      
      public var lastWalkPoint:Point = new Point();
      
      public var serverSpeed:int;
      
      public var turnBackOffLv:int;
      
      public var actionPoint:uint;
      
      public var quality:int;
      
      public var isAdvanced:Boolean = false;
      
      public var isCanChangeCloth:Boolean = false;
      
      public var isSuperAdvc:Boolean = false;
      
      public var isTurnBack:Boolean = false;
      
      protected var _secondTurnBackType:int;
      
      public var inSummonRoom:uint;
      
      public var strength:int;
      
      public var agility:int;
      
      public var bodyQuality:int;
      
      public var stamina:int;
      
      public var atk:int;
      
      public var critRate:int;
      
      public var defRate:int;
      
      public var hitRate:int;
      
      public var dodgeRate:int;
      
      public var isAdult:Boolean;
      
      public var taskTeamFightItemID:int;
      
      private var _fightPower:uint;
      
      public var lvPower:uint;
      
      public var equipPower:uint;
      
      public var fashionPower:uint;
      
      public var summonPower:uint;
      
      public var guardPower:uint;
      
      public var mohunPower:uint;
      
      public var magicPower:int;
      
      public var soulPower:int;
      
      public var godPower:int;
      
      public var otherPower:int;
      
      protected var _gfCoin:uint;
      
      public var isWorldBoss:Boolean;
      
      private var _preFightPower:uint;
      
      private var _fightPobj:Object = {};
      
      public var magicID:uint;
      
      public var magicClothID:int;
      
      public var magicWeaponID:int;
      
      public var magicJewelryID:int;
      
      public var zhengGuTM:uint;
      
      public var zhengGuType:uint;
      
      private var _side:int;
      
      private var _killPoint:int = 0;
      
      private var _isFamousPeople:Boolean;
      
      private var _countryId:int = -1;
      
      private var _countryScore:int = -1;
      
      public var expired:int;
      
      private var _isJoinTuan100:Boolean;
      
      public var lastLoginTime:Number = 0;
      
      public function UserInfo()
      {
         super();
      }
      
      public static function setForPeoleInfo(param1:UserInfo, param2:IDataInput) : void
      {
         var _loc13_:UserSummonInfos = null;
         param1.hasSimpleInfo = true;
         param1.userID = param2.readUnsignedInt();
         param1.createTime = param2.readUnsignedInt();
         param1.roleType = param2.readUnsignedInt();
         param1.quality = param2.readUnsignedInt();
         param1.isAdvanced = param1.quality >= 1;
         param1.isSuperAdvc = param1.quality >= 2;
         var _loc3_:int = int(param2.readUnsignedInt());
         param1.isTurnBack = _loc3_ > 0;
         param1.secondTurnBackType = _loc3_ - 1;
         param1.overHeadState = param2.readUnsignedInt();
         param1.vip_type = param2.readUnsignedInt();
         param1.isYearVip = param1.vip_type == 9;
         param1.vip = param2.readUnsignedInt();
         if(param1.vip_type == 1 || param1.vip_type == 3 || param1.vip_type == 9)
         {
            param1.isVip = true;
            param1.vipLevel = param1.vip > Constant.VIP_TOP_LVL ? Constant.VIP_TOP_LVL : param1.vip;
         }
         param1.titleID = param2.readUnsignedInt();
         var _loc4_:uint = param2.readUnsignedInt();
         param1.isCanChangeCloth = _loc4_ > 0;
         param1.ridedID = param2.readUnsignedInt();
         param1.nick = param2.readUTFBytes(16);
         param1.lv = param2.readUnsignedInt();
         var _loc5_:uint = param2.readUnsignedInt();
         var _loc6_:uint = param2.readUnsignedInt();
         param1.exp = _loc6_ + (_loc5_ << 32);
         param2.readUnsignedInt();
         param1.honor = param2.readUnsignedInt();
         param1.title = getUserTitle(param1);
         param1.pos = new Point(param2.readUnsignedInt(),param2.readUnsignedInt());
         var _loc7_:uint = param2.readUnsignedInt();
         var _loc8_:uint = param2.readUnsignedInt();
         var _loc9_:int = int(param2.readUnsignedInt());
         var _loc10_:int = int(param2.readUnsignedInt());
         param1.fightTeamName = param2.readUTFBytes(16);
         param1.fightTeamJobName = param2.readUTFBytes(16);
         param1.zhengGuTM = _loc7_;
         param1.zhengGuType = _loc8_;
         if(_loc9_ != 0 && param1.fightTeamName == "")
         {
            param1.fightTeamName = "未知公会";
            param1.fightTeamJobName = "未知职务";
         }
         else if(param1.fightTeamJobName == "")
         {
            param1.fightTeamJobName = ModuleLanguageDefine.PALADIN_TEAM_OFFICE[_loc10_];
         }
         param1.fightTeamId = _loc9_;
         param1.monsterID = param2.readUnsignedInt();
         param1.magicID = param2.readUnsignedInt();
         param1.magicWeaponID = param2.readUnsignedInt();
         param1.magicClothID = param2.readUnsignedInt();
         param1.magicJewelryID = param2.readUnsignedInt();
         var _loc11_:uint = param2.readUnsignedInt();
         param1.isJoinTuan100 = _loc11_ >= 1;
         param1.isWorldBoss = _loc11_ >= 2;
         param1.killPoint = param2.readUnsignedInt();
         param1.countryScore = param2.readInt();
         param1.countryId = param2.readInt() - 1;
         param1.isFamousPeople = param2.readUnsignedInt() == 1;
         param1.serverSpeed = param2.readUnsignedInt();
         param1.heroSoulType = param2.readUnsignedInt();
         param2.readUnsignedShort();
         readEquiptInfo(param1,param2,true);
         readFashionEquiptInfo(param1,param2,true);
         var _loc12_:Vector.<SingleEquipInfo> = param1.clothes.concat(param1.fashionClothes);
         param1.equipAddition.updateInfo(_loc12_);
         if(param1.userID != MainManager.actorID)
         {
            _loc13_ = new UserSummonInfos(param1.userID);
         }
         else
         {
            _loc13_ = SummonManager.getActorSummonInfo();
         }
         SummonManager.setupUserSummonInfo(param1.userID,_loc13_);
         _loc13_.readForMapIn(param2);
         updateSelfInfo(param1);
      }
      
      private static function updateSelfInfo(param1:UserInfo) : void
      {
         var _loc2_:ActorInfo = MainManager.actorInfo;
         if(_loc2_.userID == param1.userID && _loc2_.createTime == param1.createTime)
         {
            _loc2_.isFamousPeople = param1.isFamousPeople;
            _loc2_.countryScore = param1.countryScore;
            _loc2_.countryId = param1.countryId;
            _loc2_.vip_type = param1.vip_type;
            _loc2_.heroSoulType = param1.heroSoulType;
         }
      }
      
      public static function updateActorInfo(param1:UserInfo, param2:IDataInput) : void
      {
         param2.readUnsignedInt();
         param1.createTime = param2.readUnsignedInt();
         param1.roleType = param2.readUnsignedInt();
         param1.quality = param2.readUnsignedInt();
         param1.isAdvanced = param1.quality >= 1;
         param1.isSuperAdvc = param1.quality >= 2;
         var _loc3_:int = int(param2.readUnsignedInt());
         param1.isTurnBack = _loc3_ > 0;
         param1.secondTurnBackType = _loc3_ - 1;
         param1.overHeadState = param2.readUnsignedInt();
         param1.vip_type = param2.readUnsignedInt();
         param1.isYearVip = param1.vip_type == 9;
         param1.vip = param2.readUnsignedInt();
         param1.titleID = param2.readUnsignedInt();
         var _loc4_:uint = param2.readUnsignedInt();
         param1.isCanChangeCloth = _loc4_ > 0;
         param1.ridedID = param2.readUnsignedInt();
         param1.nick = param2.readUTFBytes(16);
         param1.lv = param2.readUnsignedInt();
         var _loc5_:uint = param2.readUnsignedInt();
         var _loc6_:uint = param2.readUnsignedInt();
         param1.exp = _loc6_ + (_loc5_ << 32) < param1.exp ? param1.exp : _loc6_ + (_loc5_ << 32);
         param2.readUnsignedInt();
         param1.honor = param2.readUnsignedInt();
         param1.title = getUserTitle(param1);
         param1.pos = new Point(param2.readUnsignedInt(),param2.readUnsignedInt());
         var _loc7_:uint = param2.readUnsignedInt();
         var _loc8_:uint = param2.readUnsignedInt();
         param1.zhengGuTM = _loc7_;
         param1.zhengGuType = _loc8_;
         param1._fightTeamId = param2.readUnsignedInt();
         var _loc9_:int = int(param2.readUnsignedInt());
         param1.fightTeamName = param2.readUTFBytes(16);
         param1.fightTeamJobName = param2.readUTFBytes(16);
         if(param1.fightTeamJobName == "")
         {
            param1.fightTeamJobName = ModuleLanguageDefine.PALADIN_TEAM_OFFICE[_loc9_];
         }
         param1.monsterID = param2.readUnsignedInt();
      }
      
      public static function setForLoginInfo(param1:UserInfo, param2:IDataInput) : void
      {
         var _loc4_:int = 0;
         var _loc5_:KeyInfo = null;
         param1.hasSimpleInfo = true;
         param1.createTime = param2.readUnsignedInt();
         param1.roleType = param2.readUnsignedInt();
         param1.quality = param2.readUnsignedInt();
         param1.isAdvanced = param1.quality >= 1;
         param1.isSuperAdvc = param1.quality >= 2;
         var _loc3_:int = int(param2.readUnsignedInt());
         param1.isTurnBack = _loc3_ > 0;
         param1.secondTurnBackType = _loc3_ - 1;
         param1.ridedID = param2.readUnsignedInt();
         RideManager.callRideID = param1.ridedID;
         param1.nick = param2.readUTFBytes(16);
         param1.lv = param2.readUnsignedInt();
         param1.serverSpeed = param2.readUnsignedInt();
         param1.turnBackOffLv = param2.readUnsignedInt();
         param1.skillPoint = param2.readUnsignedInt();
         param1.coins = param2.readUnsignedInt();
         param1.silverCoin = param2.readUnsignedInt();
         param1.honor = param2.readUnsignedInt();
         param1.title = getUserTitle(param1);
         param1.badge = param2.readUnsignedInt();
         param1.winNum = param2.readUnsignedInt();
         param1.loseNum = param2.readUnsignedInt();
         param1.maxCombo = param2.readUnsignedInt();
         param1.huntAward = param2.readUnsignedInt();
         param1.towerInfo = param2.readUnsignedInt();
         param1.mapID = param2.readUnsignedInt();
         param1.pos = new Point(param2.readUnsignedInt(),param2.readUnsignedInt());
         MainManager.lastLoginTime = param2.readUnsignedInt();
         MainManager.lastLoginTimeUnChange = MainManager.lastLoginTime;
         MainManager.olToday = param2.readUnsignedInt();
         MainManager.olTime = param2.readUnsignedInt();
         MainManager.battleTimeLimit = param2.readUnsignedInt();
         MainManager.doubleExpTimeLeft = param2.readUnsignedInt();
         MainManager.doubleExpTimeTotal = param2.readUnsignedInt();
         param1.secretNewsLV = param2.readUnsignedInt();
         param1.overHeadState = param2.readUnsignedInt();
         param1.achievePoint = param2.readUnsignedInt();
         param1.energyPoint = param2.readUnsignedInt();
         param1.teacherPoint = param2.readUnsignedInt();
         param1.actionPoint = param2.readUnsignedInt();
         param1.titleID = param2.readUnsignedInt();
         param1.allowOrForbidAddFriend = param2.readUnsignedInt();
         param1.ambassadorTaskState = param2.readByte();
         param1.fightTeamId = param2.readUnsignedInt();
         MainManager.onlineAwaedCurrent = param2.readUnsignedShort();
         param1.expired = param2.readUnsignedByte();
         _loc4_ = 0;
         while(_loc4_ < 5)
         {
            _loc5_ = new KeyInfo();
            _loc5_.setItem(param2);
            if(_loc4_ < 4)
            {
               param1.items[_loc4_] = _loc5_;
            }
            _loc4_++;
         }
         TasksManager.initTask(param2);
         var _loc6_:uint = param2.readUnsignedInt();
         param1.skills = new Vector.<KeyInfo>(_loc6_,true);
         _loc4_ = 0;
         while(_loc4_ < _loc6_)
         {
            _loc5_ = new KeyInfo(param2);
            param1.skills[_loc4_] = _loc5_;
            _loc4_++;
         }
         param1.clothes = MainManager.loginInfo.cloths;
         param1.fashionClothes = MainManager.loginInfo.fashionCloths;
         var _loc7_:Vector.<SingleEquipInfo> = param1.clothes.concat(param1.fashionClothes);
         param1.equipAddition.updateInfo(_loc7_);
      }
      
      public static function setupSubCareerInfo(param1:UserInfo, param2:IDataInput) : void
      {
         var _loc5_:SubCareerInfo = null;
         var _loc3_:int = int(param2.readUnsignedInt());
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = new SubCareerInfo(param2);
            param1._subCareerHashMap.add(_loc5_.type,_loc5_);
            _loc4_++;
         }
      }
      
      public static function setForSimpleInfo(param1:UserInfo, param2:IDataInput, param3:Boolean = true) : void
      {
         param1.hasSimpleInfo = true;
         if(param3)
         {
            ByteArray(param2).position = 0;
         }
         param1.userID = param2.readUnsignedInt();
         if(param1.userID == 0)
         {
            return;
         }
         param1.createTime = param2.readUnsignedInt();
         param1.roleType = param2.readUnsignedInt();
         param1.lastLoginTime = param2.readUnsignedInt() * 1000;
         param1.hp = param2.readUnsignedInt();
         param1.mp = param2.readUnsignedInt();
         param1.quality = param2.readUnsignedInt();
         param1.isAdvanced = param1.quality >= 1;
         param1.isSuperAdvc = param1.quality >= 2;
         var _loc4_:int = int(param2.readUnsignedInt());
         param1.isTurnBack = _loc4_ > 0;
         param1.secondTurnBackType = _loc4_ - 1;
         param1.titleID = param2.readUnsignedInt();
         var _loc5_:uint = param2.readUnsignedInt();
         param1.isCanChangeCloth = _loc5_ > 0;
         param1.ridedID = param2.readUnsignedInt();
         param1.lv = param2.readUnsignedInt();
         param1.nick = param2.readUTFBytes(16);
         param1.vip_type = param2.readUnsignedInt();
         param1.isYearVip = param1.vip_type == 9;
         param1.vip = param2.readUnsignedInt();
         if(param1.vip_type == 1 || param1.vip_type == 3 || param1.vip_type == 9)
         {
            param1.isVip = true;
            param1.vipLevel = param1.vip > Constant.VIP_TOP_LVL ? Constant.VIP_TOP_LVL : param1.vip;
         }
         param1.vipExp = param2.readUnsignedInt();
         param1.status = param2.readUnsignedInt();
         param1.mapType = param2.readUnsignedInt();
         param1.mapID = param2.readUnsignedInt();
         param1.lvPower = param2.readUnsignedInt();
         param1.equipPower = param2.readUnsignedInt();
         param1.fashionPower = param2.readUnsignedInt();
         param1.summonPower = param2.readUnsignedInt();
         param1.guardPower = param2.readUnsignedInt();
         param1.mohunPower = param2.readUnsignedInt();
         param1.magicPower = param2.readUnsignedInt();
         param1.otherPower = param2.readUnsignedInt();
         param1.fightPower = param2.readUnsignedInt();
         readEquiptInfo(param1,param2,true,true,true,true,true,true);
         readFashionEquiptInfo(param1,param2,true);
         var _loc6_:Vector.<SingleEquipInfo> = param1.clothes.concat(param1.fashionClothes);
         param1.equipAddition.updateInfo(_loc6_);
      }
      
      public static function setForMoreInfo(param1:UserInfo, param2:IDataInput) : void
      {
         param1.hasMoreInfo = true;
         param1.userID = param2.readUnsignedInt();
         if(param1.userID == 0)
         {
            return;
         }
         param1.lv = param2.readUnsignedInt();
         var _loc3_:uint = param2.readUnsignedInt();
         var _loc4_:uint = param2.readUnsignedInt();
         param1.exp = _loc4_ + (_loc3_ << 32);
         param1.addHp = param2.readUnsignedInt();
         param1.addMp = param2.readUnsignedInt();
         param1.honor = param2.readUnsignedInt();
         param1.title = getUserTitle(param1);
         param1.badge = param2.readUnsignedInt();
         param1.winNum = param2.readUnsignedInt();
         param1.loseNum = param2.readUnsignedInt();
         param1.maxCombo = param2.readUnsignedInt();
         param1.titleID = param2.readUnsignedInt();
         param1.strength = param2.readUnsignedShort();
         param1.agility = param2.readUnsignedShort();
         param1.bodyQuality = param2.readUnsignedShort();
         param1.stamina = param2.readUnsignedShort();
         param1.hp = param2.readUnsignedInt();
         param1.mp = param2.readUnsignedInt();
         param1.maxHp = param1.cityMaxHp = param1.hp;
         param1.maxMp = param1.cityMaxMp = param1.mp;
         param1.atk = param2.readUnsignedInt();
         param1.critRate = param2.readUnsignedInt();
         param1.defRate = param2.readUnsignedInt();
         param1.hitRate = param2.readUnsignedInt();
         param1.dodgeRate = param2.readUnsignedInt();
         if(param1.propChangeBackCallFunc != null)
         {
            param1.propChangeBackCallFunc(param1);
         }
      }
      
      public static function setForStageInfo(param1:UserInfo, param2:IDataInput, param3:Boolean = true) : void
      {
         param1.masterID = param2.readUnsignedInt();
         param1.hasMoreInfo = true;
         param1.userID = param2.readUnsignedInt();
         param1.createTime = param2.readUnsignedInt();
         param1.roleType = param2.readUnsignedInt();
         param1.monsterID = param2.readUnsignedInt();
         param1.quality = param2.readUnsignedInt();
         param1.isAdvanced = param1.quality >= 1;
         param1.isSuperAdvc = param1.quality >= 2;
         var _loc4_:int = int(param2.readUnsignedInt());
         param1.isTurnBack = _loc4_ > 0;
         param1.secondTurnBackType = _loc4_ - 1;
         var _loc5_:uint = param2.readUnsignedInt();
         param1.isCanChangeCloth = _loc5_ > 0;
         param1.ridedID = param2.readUnsignedInt();
         param1.overHeadState = param2.readUnsignedInt();
         param1.vip_type = param2.readUnsignedInt();
         param1.isYearVip = param1.vip_type == 9;
         param1.vip = param2.readUnsignedInt();
         if(param1.vip_type == 1 || param1.vip_type == 3 || param1.vip_type == 9)
         {
            param1.isVip = true;
            param1.vipLevel = param1.vip > Constant.VIP_TOP_LVL ? Constant.VIP_TOP_LVL : param1.vip;
         }
         param1.troop = param2.readUnsignedByte();
         param1.nick = param2.readUTFBytes(16);
         param1.lv = param2.readUnsignedInt();
         param1.maxHp = param2.readUnsignedInt();
         param1.hp = param2.readUnsignedInt();
         param1.maxMp = param2.readUnsignedInt();
         param1.mp = param2.readUnsignedInt();
         param1.fightRage = param2.readUnsignedInt();
         var _loc6_:uint = param2.readUnsignedInt();
         var _loc7_:uint = param2.readUnsignedInt();
         param1.exp = _loc7_ + (_loc6_ << 32);
         param1.honor = param2.readUnsignedInt();
         param1.title = getUserTitle(param1);
         param1.pos = new Point(param2.readUnsignedInt(),param2.readUnsignedInt());
         param1.direction = param2.readUnsignedByte();
         param1.serverSpeed = param2.readUnsignedInt();
         param1.magicID = param2.readUnsignedInt();
         param1.magicWeaponID = param2.readUnsignedInt();
         param1.magicClothID = param2.readUnsignedInt();
         param1.magicJewelryID = param2.readUnsignedInt();
         readEquiptInfo(param1,param2,false,false,false,false);
         if(param3)
         {
            readFashionEquiptInfo(param1,param2,false);
         }
         param1.equipAddition.updateInfo(param1.clothes);
      }
      
      public static function setForCityWarInfo(param1:UserInfo, param2:IDataInput) : void
      {
         param1.userID = param2.readUnsignedInt();
         param1.createTime = param2.readUnsignedInt();
         param1.roleType = param2.readUnsignedInt();
         param1.quality = param2.readUnsignedInt();
         param1.isAdvanced = param1.quality >= 1;
         param1.isSuperAdvc = param1.quality >= 2;
         var _loc3_:int = int(param2.readUnsignedInt());
         param1.isTurnBack = _loc3_ > 0;
         param1.secondTurnBackType = _loc3_ - 1;
         var _loc4_:uint = param2.readUnsignedInt();
         param1.isCanChangeCloth = _loc4_ > 0;
         param1.ridedID = param2.readUnsignedInt();
         param1.overHeadState = param2.readUnsignedInt();
         param1.vip_type = param2.readUnsignedInt();
         param1.isYearVip = param1.vip_type == 9;
         param1.vip = param2.readUnsignedInt();
         if(param1.vip_type == 1 || param1.vip_type == 3 || param1.vip_type == 9)
         {
            param1.isVip = true;
            param1.vipLevel = param1.vip > Constant.VIP_TOP_LVL ? Constant.VIP_TOP_LVL : param1.vip;
         }
         param1.honor = param2.readUnsignedInt();
         param1.title = getUserTitle(param1);
         param1.nick = param2.readUTFBytes(16);
         param1.lv = param2.readUnsignedInt();
         param1.mapID = param2.readUnsignedInt();
         param1.pos = new Point(param2.readUnsignedInt(),param2.readUnsignedInt());
         param1.direction = param2.readUnsignedByte();
      }
      
      private static function getUserTitle(param1:UserInfo) : String
      {
         return HonorXMLInfo.getTitle(param1.honor,param1.lv);
      }
      
      private static function readEquiptInfo(param1:UserInfo, param2:IDataInput, param3:Boolean, param4:Boolean = true, param5:Boolean = true, param6:Boolean = true, param7:Boolean = false, param8:Boolean = false) : void
      {
         var _loc11_:SingleEquipInfo = null;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc9_:uint = param2.readUnsignedInt();
         param1.clothes = new Vector.<SingleEquipInfo>(_loc9_,true);
         var _loc10_:int = 0;
         while(_loc10_ < _loc9_)
         {
            _loc11_ = new SingleEquipInfo();
            if(param8)
            {
               _loc11_.leftTime = param2.readUnsignedInt();
            }
            _loc11_.itemID = param2.readUnsignedInt();
            _loc11_.gotTimeInSecond = param2.readUnsignedInt();
            _loc11_.endTimeInSecond = param2.readUnsignedInt();
            _loc11_.strengthenLV = param2.readUnsignedInt();
            if(param4)
            {
               _loc11_.jewelrys = [];
               _loc12_ = 0;
               while(_loc12_ < 5)
               {
                  _loc13_ = int(param2.readUnsignedInt());
                  _loc11_.jewelrys.push(_loc13_);
                  _loc12_++;
               }
            }
            if(param3)
            {
               _loc11_.legendValue1 = param2.readUnsignedInt();
               _loc11_.legendValue2 = param2.readUnsignedInt();
               _loc11_.legendValue3 = param2.readUnsignedInt();
            }
            if(param5)
            {
               _loc11_.gildSkillID = param2.readUnsignedInt();
            }
            if(param6)
            {
               _loc11_.classType = param2.readUnsignedInt();
               _loc11_.classValue = param2.readUnsignedInt();
               _loc11_.ronglianMode = param2.readUnsignedInt();
               _loc11_.tradeMode = param2.readUnsignedInt();
            }
            if(param7)
            {
               _loc12_ = 0;
               while(_loc12_ < 6)
               {
                  param2.readUnsignedInt();
                  _loc12_++;
               }
               _loc11_.enabledMagicWeaponID = param2.readUnsignedInt();
            }
            param1.clothes[_loc10_] = _loc11_;
            _loc10_++;
         }
      }
      
      private static function readFashionEquiptInfo(param1:UserInfo, param2:IDataInput, param3:Boolean = true) : void
      {
         var _loc6_:SingleEquipInfo = null;
         var _loc4_:uint = param2.readUnsignedInt();
         param1.fashionClothes = new Vector.<SingleEquipInfo>(_loc4_,true);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = new SingleEquipInfo();
            _loc6_.itemID = param2.readUnsignedInt();
            _loc6_.gotTimeInSecond = param2.readUnsignedInt();
            _loc6_.endTimeInSecond = param2.readUnsignedInt();
            _loc6_.strengthenLV = param2.readUnsignedInt();
            if(param3)
            {
               _loc6_.legendValue1 = param2.readUnsignedInt();
               _loc6_.legendValue2 = param2.readUnsignedInt();
               _loc6_.legendValue3 = param2.readUnsignedInt();
            }
            param1.fashionClothes[_loc5_] = _loc6_;
            _loc5_++;
         }
      }
      
      public static function readSimpleEquiptInfo(param1:UserInfo, param2:IDataInput) : void
      {
         var _loc6_:SingleEquipInfo = null;
         var _loc3_:uint = param2.readUnsignedInt();
         var _loc4_:uint = param2.readUnsignedInt();
         param1.clothes = new Vector.<SingleEquipInfo>(_loc3_,true);
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = new SingleEquipInfo();
            _loc6_.itemID = param2.readUnsignedInt();
            param1.clothes[_loc5_] = _loc6_;
            _loc5_++;
         }
         param1.fashionClothes = new Vector.<SingleEquipInfo>(_loc4_,true);
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = new SingleEquipInfo();
            _loc6_.itemID = param2.readUnsignedInt();
            param1.fashionClothes[_loc5_] = _loc6_;
            _loc5_++;
         }
      }
      
      public function set secondTurnBackType(param1:int) : void
      {
         this._secondTurnBackType = param1 >= 0 ? param1 : 0;
      }
      
      public function get secondTurnBackType() : int
      {
         return this._secondTurnBackType;
      }
      
      public function get gfCoin() : int
      {
         return this._gfCoin;
      }
      
      public function set gfCoin(param1:int) : void
      {
         var _loc2_:int = int(this._gfCoin);
         this._gfCoin = param1;
         if(_loc2_ != param1)
         {
            dispatchEvent(new UserEvent(UserEvent.COIN_CHANGE));
         }
      }
      
      public function get killPoint() : int
      {
         return this._killPoint;
      }
      
      public function set killPoint(param1:int) : void
      {
         if(this._killPoint != param1)
         {
            this._killPoint = param1;
            dispatchEvent(new UserEvent(UserEvent.USER_KILL_POINT_CHANGED));
         }
      }
      
      public function get side() : int
      {
         return this._side;
      }
      
      public function set side(param1:int) : void
      {
         this._side = param1;
         dispatchEvent(new UserEvent(UserEvent.USER_SIDE_CHANGED));
      }
      
      public function get nick() : String
      {
         return this._nick;
      }
      
      public function set nick(param1:String) : void
      {
         this._nick = param1;
         dispatchEvent(new UserEvent(UserEvent.NICK_NAME_CHANGED));
      }
      
      public function updateTitleByLv(param1:int) : void
      {
         this.title = HonorXMLInfo.getTitle(this.honor,param1);
      }
      
      public function updateTitleByHonor(param1:int) : void
      {
         this.title = HonorXMLInfo.getTitle(param1,this.lv);
      }
      
      public function addSubCareer(param1:SubCareerInfo) : void
      {
         this._subCareerHashMap.add(param1.type,param1);
      }
      
      public function getSubCareer(param1:int) : SubCareerInfo
      {
         return this._subCareerHashMap.getValue(param1);
      }
      
      public function hasSubCareer() : Boolean
      {
         return this._subCareerHashMap.getValues().length > 0;
      }
      
      public function getEquipClassValue(param1:int) : int
      {
         var _loc3_:SingleEquipInfo = null;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         for each(_loc3_ in this.clothes)
         {
            _loc4_ = ItemXMLInfo.getClassPointById(_loc3_.itemID,param1);
            _loc2_ += _loc4_;
            if(_loc3_.classType == param1)
            {
               _loc2_ += _loc3_.classValue;
            }
         }
         return _loc2_;
      }
      
      public function getSummonClassValue(param1:int) : int
      {
         if(Boolean(SummonManager.getActorSummonInfo().currentSummonInfo) && SummonXMLInfo.getClassID(SummonManager.getActorSummonInfo().currentSummonInfo.roleID) == param1)
         {
            return SummonXMLInfo.getClassValue(SummonManager.getActorSummonInfo().currentSummonInfo.roleID);
         }
         return 0;
      }
      
      public function getTotalClassValue(param1:int) : int
      {
         if(Boolean(SummonManager.getActorSummonInfo().currentSummonInfo) && SummonXMLInfo.getClassID(SummonManager.getActorSummonInfo().currentSummonInfo.roleID) == param1)
         {
            return this.getSummonClassValue(param1) + this.getEquipClassValue(param1);
         }
         return this.getEquipClassValue(param1);
      }
      
      public function get hasSimpleInfo() : Boolean
      {
         return this._hasSimpleInfo;
      }
      
      public function set hasSimpleInfo(param1:Boolean) : void
      {
         this._hasSimpleInfo = param1;
      }
      
      public function equals(param1:UserInfo) : Boolean
      {
         return this.userID == param1.userID && this.createTime == param1.createTime;
      }
      
      public function get priorIndex() : int
      {
         var _loc1_:int = 0;
         if(this.vip)
         {
            _loc1_ += 2;
         }
         if(this.serverID)
         {
            _loc1_ += 3;
         }
         return _loc1_;
      }
      
      public function get serverID() : uint
      {
         return this._serverID;
      }
      
      public function set serverID(param1:uint) : void
      {
         this._serverID = param1;
      }
      
      public function get maxApprenticeNum() : uint
      {
         return 10 + (this.isVip ? this.vipLevel * 5 : 0);
      }
      
      public function get exp() : Number
      {
         return this._exp;
      }
      
      public function set exp(param1:Number) : void
      {
         this._exp = param1;
         if(this.userID == MainManager.actorInfo.userID && this.createTime == MainManager.actorInfo.createTime)
         {
            MainManager.actorModel.dispatchEvent(new UserEvent(UserEvent.GROW_CHANGE,this));
         }
      }
      
      public function get deExp() : uint
      {
         return this._deExp;
      }
      
      public function set deExp(param1:uint) : void
      {
         this._deExp = param1;
      }
      
      public function get silverCoin() : int
      {
         return this._silverCoin;
      }
      
      public function set silverCoin(param1:int) : void
      {
         param1 = param1 > 0 ? param1 : 0;
         this._silverCoin = param1;
      }
      
      public function get coins() : int
      {
         return this._coins;
      }
      
      public function set coins(param1:int) : void
      {
         param1 = param1 > 0 ? param1 : 0;
         this._coins = param1;
         if(this.isMySelfInfo())
         {
            UserInfoManager.ed.dispatchEvent(new UserEvent(UserEvent.GFD_CHANGE,this));
         }
         if(this.isMySelfInfo() && param1 >= 1000000000)
         {
            UserInfoManager.ed.dispatchEvent(new UserEvent(UserEvent.COINS_OVERFLOW,this));
         }
      }
      
      public function get hp() : int
      {
         return this._hp;
      }
      
      public function set hp(param1:int) : void
      {
         this._hp = param1;
      }
      
      public function get addHp() : int
      {
         return this._addHp;
      }
      
      public function set addHp(param1:int) : void
      {
         this._addHp = param1;
      }
      
      public function get addMp() : int
      {
         return this._addMp;
      }
      
      public function set addMp(param1:int) : void
      {
         this._addMp = param1;
      }
      
      public function get maxHp() : uint
      {
         return this._maxHp;
      }
      
      public function set maxHp(param1:uint) : void
      {
         this._maxHp = param1;
      }
      
      public function isMySelfInfo() : Boolean
      {
         return this.userID == MainManager.actorInfo.userID && this.createTime == MainManager.actorInfo.createTime;
      }
      
      public function get badge() : uint
      {
         return this._badge;
      }
      
      public function set badge(param1:uint) : void
      {
         this._badge = Math.min(param1,1000000);
      }
      
      public function get equipPlayerType() : uint
      {
         if(this.isTurnBack || this.roleType == Constant.ROLE_TYPE_HORSE || PlayerOrgeXMLInfo.getPlayerType(this.roleType) == Constant.ROLE_TYPE_HORSE || this.roleType == Constant.ROLE_TYPE_WOLF || PlayerOrgeXMLInfo.getPlayerType(this.roleType) == Constant.ROLE_TYPE_WOLF)
         {
            return PlayerType.TWO_EQUIP_TYPE;
         }
         return PlayerType.DIVIDED_EQUIP_TYPE;
      }
      
      public function get defEquipType() : uint
      {
         if(this.roleType > Constant.MAX_ROLE_TYPE)
         {
            if(PlayerOrgeXMLInfo.getPlayerType(this.roleType) >= Constant.ROLE_TYPE_HORSE)
            {
               if(this.isTurnBack)
               {
                  return 1;
               }
               return 0;
            }
         }
         else if(this.roleType >= Constant.ROLE_TYPE_HORSE)
         {
            if(this.secondTurnBackType == 1)
            {
               return 2;
            }
            if(this.secondTurnBackType == 2)
            {
               return 3;
            }
            if(this.isTurnBack)
            {
               return 1;
            }
            return 0;
         }
         if(this.secondTurnBackType == 1)
         {
            return 5;
         }
         if(this.secondTurnBackType == 2)
         {
            return 6;
         }
         if(this.isTurnBack)
         {
            return 4;
         }
         if(this.isSuperAdvc)
         {
            return 3;
         }
         if(this.isCanChangeCloth)
         {
            return 2;
         }
         if(this.isAdvanced)
         {
            return 1;
         }
         return 0;
      }
      
      public function get isJoinTuan100() : Boolean
      {
         return this._isJoinTuan100;
      }
      
      public function set isJoinTuan100(param1:Boolean) : void
      {
         if(param1 != this._isJoinTuan100)
         {
            this._isJoinTuan100 = param1;
            dispatchEvent(new UserEvent(UserEvent.USER_TUAN100_CHANGED));
         }
      }
      
      public function get isFamousPeople() : Boolean
      {
         return this._isFamousPeople;
      }
      
      public function set isFamousPeople(param1:Boolean) : void
      {
         if(this._isFamousPeople != param1)
         {
            this._isFamousPeople = param1;
            dispatchEvent(new UserEvent(UserEvent.USER_FAMOUSE_PEOPLE_CHANGED));
         }
      }
      
      public function get roleType() : uint
      {
         return this._roleType;
      }
      
      public function set roleType(param1:uint) : void
      {
         this._roleType = param1;
      }
      
      public function get vip_type() : uint
      {
         return this._vip_type;
      }
      
      public function set vip_type(param1:uint) : void
      {
         this._vip_type = param1;
      }
      
      public function get isYearVip() : Boolean
      {
         return this._isYearVip;
      }
      
      public function set isYearVip(param1:Boolean) : void
      {
         this._isYearVip = param1;
      }
      
      public function get countryId() : int
      {
         return this._countryId;
      }
      
      public function set countryId(param1:int) : void
      {
         this._countryId = param1;
         dispatchEvent(new UserEvent(UserEvent.USER_COUNTRY_CHANGED));
      }
      
      public function get countryScore() : int
      {
         return this._countryScore;
      }
      
      public function set countryScore(param1:int) : void
      {
         this._countryScore = param1;
      }
      
      public function get vipExp() : uint
      {
         return this._vipExp;
      }
      
      public function set vipExp(param1:uint) : void
      {
         this._vipExp = param1;
      }
      
      public function get fightPower() : uint
      {
         return this._fightPower;
      }
      
      public function set fightPower(param1:uint) : void
      {
         if(this._preFightPower == 0)
         {
            this._preFightPower = param1;
         }
         this._fightPower = param1;
         if(this.userID == MainManager.actorInfo.userID && this.createTime == MainManager.actorInfo.createTime)
         {
            if(this._fightPower - this._preFightPower > 0)
            {
               this._fightPobj.f = this._fightPower;
               this._fightPobj.preF = this._preFightPower;
               UserManager.dispatchEvent(new UserEvent(UserEvent.FIght_POWER_CHANGE,this._fightPobj));
            }
            this._preFightPower = param1;
         }
      }
      
      public function get fightTeamId() : uint
      {
         return this._fightTeamId;
      }
      
      public function set fightTeamId(param1:uint) : void
      {
         if(param1 != this._fightTeamId)
         {
            this._fightTeamId = param1;
            dispatchEvent(new UserEvent(UserEvent.FIGHT_TEAM_INFO_CHANGE));
         }
      }
      
      public function is2016YearVip() : Boolean
      {
         return ActivityExchangeTimesManager.getTimes(11740) >= 6;
      }
      
      public function replaceEquip(param1:SingleEquipInfo) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.clothes.length)
         {
            if(this.clothes[_loc2_].leftTime == param1.leftTime)
            {
               this.clothes[_loc2_] = param1;
               break;
            }
            _loc2_++;
         }
      }
   }
}

