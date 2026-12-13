package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.action.keyboard.KeySkillProcess;
   import com.gfp.core.config.xml.HeroSoulXMLInfo;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.events.HeroSoulEvent;
   import com.gfp.core.events.SkillEvent;
   import com.gfp.core.events.SummonEvent;
   import com.gfp.core.events.TaskActionEvent;
   import com.gfp.core.info.HeroSoulInfo;
   import com.gfp.core.info.KeyInfo;
   import com.gfp.core.info.SummonSkillInfo;
   import com.gfp.core.info.UserHeroSoulInfos;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.language.AppLanguageDefine;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.model.PeopleModel;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.ui.alert.TextAlert;
   import com.gfp.core.utils.StringConstants;
   import com.gfp.core.utils.SummonStateType;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import org.taomee.ds.HashMap;
   import org.taomee.net.SocketEvent;
   
   public class HeroSoulManager
   {
      
      private static var _actorHeroSoulInfo:UserHeroSoulInfos;
      
      public static var callSoulCount:int;
      
      private static var _ed:EventDispatcher;
      
      private static var _hatchId:int;
      
      private static var _data:Object;
      
      public static const SUMMON_HATCH_EVENT:String = "soul_hatch_event";
      
      public static const SUMMON_EVOLVE_EVENT:String = "soul_evolve_event";
      
      private static var _otherUserMap:HashMap = new HashMap();
      
      private static var _soulModelMap:HashMap = new HashMap();
      
      private static var _map:HashMap = new HashMap();
      
      private static var _mapStage:HashMap = new HashMap();
      
      private static var _skillEnabledMap:HashMap = new HashMap();
      
      private static const MAX_BAG_SOUL:uint = 10;
      
      private static var MAX_STORAGE_SOUL:uint = 500;
      
      public static const CALL_SOUL_SKILL_ID:int = 4021088;
      
      private static var evolveSoulPipe:Object = {};
      
      private static var actorSoulVisible:Boolean = true;
      
      private static var NEED_ITEM_MALL_PAGE:Object = {1410206:1};
      
      private static var _isContinueCatch:Boolean = true;
      
      public function HeroSoulManager()
      {
         super();
      }
      
      public static function destroy() : void
      {
         _map.clear();
      }
      
      public static function setStorageMax(param1:int) : void
      {
         MAX_STORAGE_SOUL = param1;
      }
      
      public static function requestForLogin() : void
      {
         _actorHeroSoulInfo = new UserHeroSoulInfos(MainManager.actorID);
         SocketConnection.addCmdListener(CommandID.SOUL_UPGRADE,responseUpgrade);
         SocketConnection.addCmdListener(CommandID.SOUL_UPGRADE_TO_TOP,responseUpgradeToTop);
         SocketConnection.addCmdListener(CommandID.SOUL_CHANGE_STATE,responseChangeState);
         SocketConnection.addCmdListener(CommandID.SOUL_HATCH,onSoulHatch);
         SocketConnection.addCmdListener(CommandID.SOUL_WASH,responseWashSoul);
         SocketConnection.addCmdListener(CommandID.SOUL_WASH_SAVE,responseSaveWashSoul);
         UserManager.addEventListener(SkillEvent.SKILL_ACTION,onCallSoulSkill);
         requestList();
      }
      
      private static function onCallSoulSkill(param1:SkillEvent) : void
      {
         if(Boolean(param1.skillID == HeroSoulManager.CALL_SOUL_SKILL_ID) && Boolean(param1.model) && param1.model.info.userID == MainManager.actorID)
         {
            ++callSoulCount;
            MainManager.actorModel.hideBattleSoulModel();
         }
      }
      
      public static function requestList() : void
      {
         SocketConnection.addCmdListener(CommandID.SOUL_LIST_INFO,onGetSoulListProp);
         SocketConnection.send(CommandID.SOUL_LIST_INFO);
      }
      
      private static function onGetSoulListProp(param1:SocketEvent) : void
      {
         var _loc5_:HeroSoulInfo = null;
         SocketConnection.removeCmdListener(CommandID.SOUL_LIST_INFO,onGetSoulListProp);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedShort();
         var _loc4_:uint = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = new HeroSoulInfo(_loc2_);
            _loc5_.readFineSoul(_loc2_);
            updateSoulProp(_loc5_);
            _loc4_++;
         }
         _actorHeroSoulInfo.initSelectedSoul();
         dispatchEvent(new HeroSoulEvent(HeroSoulEvent.UPDATE_ALL));
      }
      
      public static function updateSoulProp(param1:HeroSoulInfo) : void
      {
         var _loc5_:HeroSoulInfo = null;
         var _loc2_:Array = _actorHeroSoulInfo.soulList;
         var _loc3_:Boolean = false;
         var _loc4_:uint = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc5_ = _loc2_[_loc4_] as HeroSoulInfo;
            if(_loc5_.uniqueID == param1.uniqueID)
            {
               _loc2_[_loc4_] = param1;
               _loc3_ = true;
               break;
            }
            _loc4_++;
         }
         _loc3_ == false && _loc2_.push(param1);
         _actorHeroSoulInfo.initSelectedSoul();
      }
      
      public static function upgradeSoul(param1:HeroSoulInfo, param2:int = 1) : void
      {
         SocketConnection.send(CommandID.SOUL_UPGRADE,param1.uniqueID,param1.lv,param1.lv + param2);
      }
      
      private static function responseUpgrade(param1:SocketEvent) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:HeroSoulInfo = _actorHeroSoulInfo.getHeroSoulInfoByUniqId(_loc3_);
         if(_loc4_)
         {
            _loc5_ = int(_loc4_.lv);
            _loc4_.lv = _loc2_.readUnsignedInt();
            if(ActivityExchangeTimesManager.getTimes(12725) == 2)
            {
               if(_loc5_ < 100 && _loc4_.lv >= 100)
               {
                  if(ActivityExchangeTimesManager.getTimes(12705) <= 0)
                  {
                     ActivityExchangeCommander.exchange(12705);
                  }
               }
            }
            _loc6_ = int(_loc2_.readUnsignedInt());
            if(_loc6_ > 0)
            {
               ItemManager.removeItem(1,_loc6_);
            }
            _loc7_ = int(_loc2_.readUnsignedInt());
            if(_loc7_ > 0)
            {
               ItemManager.removeItem(1500586,_loc7_);
            }
            _loc8_ = int(_loc2_.readUnsignedInt());
            _loc4_.state = _loc2_.readByte();
            _loc4_.readProperty(_loc2_);
            dispatchEvent(new HeroSoulEvent(HeroSoulEvent.UPGRADE,_loc4_));
         }
      }
      
      public static function upgradeSoulToTop(param1:HeroSoulInfo, param2:int, param3:int) : void
      {
         SocketConnection.send(CommandID.SOUL_UPGRADE_TO_TOP,param1.uniqueID,param2,param3);
      }
      
      private static function responseUpgradeToTop(param1:SocketEvent) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:HeroSoulInfo = _actorHeroSoulInfo.getHeroSoulInfoByUniqId(_loc3_);
         if(_loc4_)
         {
            _loc5_ = int(_loc4_.lv);
            _loc4_.lv = _loc2_.readUnsignedInt();
            if(ActivityExchangeTimesManager.getTimes(12725) == 2)
            {
               if(_loc5_ < 100 && _loc4_.lv >= 100)
               {
                  if(ActivityExchangeTimesManager.getTimes(12705) <= 0)
                  {
                     ActivityExchangeCommander.exchange(12705);
                  }
               }
            }
            _loc6_ = int(_loc2_.readUnsignedInt());
            _loc7_ = int(_loc2_.readUnsignedInt());
            ItemManager.removeItem(_loc6_,_loc7_);
            _loc8_ = int(_loc2_.readUnsignedInt());
            _loc4_.state = _loc2_.readByte();
            _loc4_.readProperty(_loc2_);
            dispatchEvent(new HeroSoulEvent(HeroSoulEvent.UPGRADE,_loc4_));
         }
      }
      
      public static function changeState(param1:HeroSoulInfo, param2:int) : void
      {
         SocketConnection.send(CommandID.SOUL_CHANGE_STATE,param1.uniqueID,param2);
      }
      
      private static function responseChangeState(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:int = int(_loc2_.readUnsignedInt());
         var _loc5_:HeroSoulInfo = _actorHeroSoulInfo.getHeroSoulInfoByUniqId(_loc3_);
         var _loc6_:int = _loc5_.state;
         _loc5_.state = _loc4_;
         if(_loc4_ == 1 || _loc4_ == 3)
         {
            _actorHeroSoulInfo.changeSelected(_loc3_,_loc4_);
            MainManager.actorInfo.heroSoulType = _loc5_.roleID;
         }
         else if(_loc4_ == 0 && (_loc6_ == 1 || _loc6_ == 3))
         {
            _actorHeroSoulInfo.changeSelected(0);
            MainManager.actorInfo.heroSoulType = 0;
         }
         updateSoulView(MainManager.actorID);
         dispatchEvent(new HeroSoulEvent(HeroSoulEvent.UPDATE_ALL,null));
      }
      
      public static function washSoul(param1:HeroSoulInfo, param2:int, param3:Array) : void
      {
         SocketConnection.send(CommandID.SOUL_WASH,param2,param3[0],param3[1],param3[2],param3[3],param3[4],param3[5],param1.uniqueID);
      }
      
      private static function responseWashSoul(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:Array = [];
         var _loc4_:int = 0;
         while(_loc4_ < 6)
         {
            _loc3_.push(_loc2_.readInt());
            _loc4_++;
         }
         var _loc5_:int = int(_loc2_.readUnsignedInt());
         var _loc6_:int = int(_loc2_.readUnsignedInt());
         var _loc7_:int = int(_loc2_.readUnsignedInt());
         if(_loc6_ == 2)
         {
            ItemManager.removeItem(1700124,5);
         }
         else
         {
            ItemManager.removeItem(_loc6_,_loc7_);
         }
         dispatchEvent(new HeroSoulEvent(HeroSoulEvent.WASH,getHeroSoulInfo(_loc5_),_loc3_));
      }
      
      public static function saveWashSoul(param1:HeroSoulInfo, param2:int, param3:Array) : void
      {
         SocketConnection.send(CommandID.SOUL_WASH_SAVE,param2,param3[0],param3[1],param3[2],param3[3],param3[4],param3[5],param1.uniqueID);
      }
      
      private static function responseSaveWashSoul(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:int = int(_loc2_.readUnsignedShort());
         var _loc5_:int = int(_loc2_.readUnsignedInt());
         var _loc6_:int = _loc2_.readByte();
         var _loc7_:HeroSoulInfo = getHeroSoulInfo(_loc3_);
         if(_loc7_)
         {
            _loc7_.readProperty(_loc2_);
            _loc7_.readFineSoul(_loc2_);
            dispatchEvent(new HeroSoulEvent(HeroSoulEvent.WASH_SAVE,_loc7_));
         }
      }
      
      public static function getSoulSkills(param1:uint) : Array
      {
         var _loc4_:HeroSoulInfo = null;
         var _loc2_:Array = _actorHeroSoulInfo.soulList;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc3_] as HeroSoulInfo;
            if(_loc4_.uniqueID == param1)
            {
               return _loc4_.skillList;
            }
            _loc3_++;
         }
         return [];
      }
      
      public static function getSoulSkillLearn(param1:uint) : Array
      {
         var _loc4_:HeroSoulInfo = null;
         var _loc2_:Array = _actorHeroSoulInfo.soulList;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc3_] as HeroSoulInfo;
            if(_loc4_.uniqueID == param1)
            {
               return _loc4_.skillLearn;
            }
            _loc3_++;
         }
         return [];
      }
      
      public static function isLastSkill(param1:uint, param2:uint) : Boolean
      {
         var _loc5_:HeroSoulInfo = null;
         var _loc6_:Array = null;
         var _loc7_:uint = 0;
         var _loc3_:Array = _actorHeroSoulInfo.soulList;
         var _loc4_:uint = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc4_] as HeroSoulInfo;
            if(_loc5_.roleID % 10 >= 5)
            {
               if(_loc5_.uniqueID == param1)
               {
                  _loc6_ = _loc5_.skillList;
                  _loc7_ = SummonSkillInfo(_loc6_[_loc6_.length - 1]).skillID;
                  if(_loc7_ == param2)
                  {
                     return true;
                  }
               }
            }
            _loc4_++;
         }
         return false;
      }
      
      public static function hasSkill(param1:uint, param2:SummonSkillInfo) : uint
      {
         var _loc5_:HeroSoulInfo = null;
         var _loc6_:Array = null;
         var _loc7_:SummonSkillInfo = null;
         var _loc3_:Array = _actorHeroSoulInfo.soulList;
         var _loc4_:uint = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc4_] as HeroSoulInfo;
            if(_loc5_.uniqueID == param1)
            {
               _loc6_ = _loc5_.skillList;
               for each(_loc7_ in _loc6_)
               {
                  if(_loc7_.skillID == param2.skillID)
                  {
                     if(_loc7_.skillLV >= param2.skillLV)
                     {
                        return 1;
                     }
                     return 2;
                  }
               }
            }
            _loc4_++;
         }
         return 0;
      }
      
      public static function addSkillEnabled(param1:uint, param2:uint, param3:Boolean) : void
      {
         var _loc4_:String = param1 + "_" + param2;
         _skillEnabledMap.add(_loc4_,param3);
      }
      
      public static function getSkillEnabled(param1:uint, param2:uint) : Boolean
      {
         var _loc3_:Boolean = true;
         var _loc4_:String = param1 + "_" + param2;
         if(_skillEnabledMap.containsKey(_loc4_))
         {
            _loc3_ = _skillEnabledMap.getValue(_loc4_);
         }
         return _loc3_;
      }
      
      public static function clearSkillEnabled() : void
      {
         _skillEnabledMap.clear();
      }
      
      public static function getHeroSoulInfo(param1:uint) : HeroSoulInfo
      {
         var _loc4_:HeroSoulInfo = null;
         var _loc2_:Array = _actorHeroSoulInfo.soulList;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc3_] as HeroSoulInfo;
            if(_loc4_.uniqueID == param1)
            {
               return _loc4_;
            }
            _loc3_++;
         }
         return new HeroSoulInfo();
      }
      
      public static function getSoulListByRoleType(param1:int) : Array
      {
         var _loc4_:HeroSoulInfo = null;
         var _loc2_:Array = _actorHeroSoulInfo.soulList;
         var _loc3_:Array = [];
         for each(_loc4_ in _loc2_)
         {
            if(_loc4_.soulType == param1)
            {
               _loc3_.push(_loc4_);
            }
         }
         return _loc3_;
      }
      
      public static function getSoulListByType(param1:int) : Array
      {
         var _loc4_:HeroSoulInfo = null;
         var _loc2_:Array = _actorHeroSoulInfo.soulList;
         var _loc3_:Array = [];
         for each(_loc4_ in _loc2_)
         {
            if(_loc4_.soulType / 10 == param1 / 10)
            {
               _loc3_.push(_loc4_);
            }
         }
         return _loc3_;
      }
      
      public static function getActorHeroSoulInfo() : UserHeroSoulInfos
      {
         return _actorHeroSoulInfo;
      }
      
      public static function getActorHeroSoulInfoPreID(param1:int) : Array
      {
         var _loc5_:HeroSoulInfo = null;
         var _loc2_:Array = [];
         var _loc3_:Array = _actorHeroSoulInfo.soulList;
         var _loc4_:uint = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc4_] as HeroSoulInfo;
            if(HeroSoulXMLInfo.getSoulType(_loc5_.roleID) == param1)
            {
               _loc2_.push(_loc5_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public static function setupUserHeroSoulInfo(param1:uint, param2:UserHeroSoulInfos) : void
      {
         _otherUserMap.add(param1,param2);
      }
      
      public static function getUserHeroSoulInfo(param1:uint) : UserHeroSoulInfos
      {
         return _otherUserMap.getValue(param1);
      }
      
      public static function updateSoulView(param1:uint) : void
      {
         var _loc2_:PeopleModel = null;
         if(param1 == MainManager.actorID)
         {
            _loc2_ = MainManager.actorModel;
         }
         else
         {
            _loc2_ = UserManager.getModel(param1) as PeopleModel;
         }
         if(Boolean(_loc2_) && Boolean(_loc2_.parent) && !MapManager.isFightMap)
         {
            _loc2_.changeHeroSoul();
         }
      }
      
      public static function getSoulUserInfoByHeroSoulInfo(param1:HeroSoulInfo) : UserInfo
      {
         var _loc2_:UserInfo = new UserInfo();
         _loc2_.roleType = param1.roleID;
         _loc2_.nick = param1.nick;
         _loc2_.lv = param1.lv;
         _loc2_.createTime = param1.uniqueID;
         _loc2_.userID = param1.stageID;
         _loc2_.mp = param1.mp;
         _loc2_.hp = param1.hp;
         _loc2_.maxHp = param1.hpMax;
         _loc2_.mp = param1.mp;
         _loc2_.maxMp = param1.mpMax;
         _loc2_.serverSpeed = param1.serverSpeed;
         if(param1.pos)
         {
            _loc2_.pos = param1.pos;
         }
         return _loc2_;
      }
      
      public static function removePeople(param1:uint) : void
      {
         _otherUserMap.remove(param1);
      }
      
      public static function eachSoulModel(param1:Function) : void
      {
         _soulModelMap.eachValue(param1);
      }
      
      public static function setupForStage(param1:uint, param2:HeroSoulInfo) : void
      {
         if(param1 == MainManager.actorID)
         {
            _mapStage.add(param2.stageID,param1);
         }
         else
         {
            _mapStage.add(param2.stageID,param1);
         }
      }
      
      public static function clearFightInfo() : void
      {
         _mapStage.clear();
      }
      
      public static function soulEvolveUpdate(param1:uint, param2:uint, param3:Array) : void
      {
         var _loc4_:UserHeroSoulInfos = _actorHeroSoulInfo;
         _loc4_.updateForEvolve(param1,param2,param3);
      }
      
      public static function removeSoulByUniqueID(param1:uint) : void
      {
         var _loc2_:UserHeroSoulInfos = _actorHeroSoulInfo;
         _loc2_.removeSoulByUniqueID(param1);
      }
      
      public static function updateFollowInfo(param1:uint, param2:Boolean) : void
      {
         var _loc3_:UserHeroSoulInfos = null;
         if(param1 == MainManager.actorID)
         {
            _loc3_ = _actorHeroSoulInfo;
         }
         else
         {
            _loc3_ = _otherUserMap.getValue(param1);
         }
         if(_loc3_)
         {
            _loc3_.setFollowInfo(param2);
         }
      }
      
      public static function setSoulFollow(param1:Boolean) : void
      {
         var _loc2_:uint = 2;
         if(param1)
         {
            _loc2_ = 1;
         }
         var _loc3_:ByteArray = new ByteArray();
         _loc3_.writeByte(_loc2_);
         SocketConnection.send(CommandID.SUMMON_CALL,_loc3_);
      }
      
      public static function changeSelected(param1:uint) : void
      {
         SocketConnection.addCmdListener(CommandID.SUMMON_USE,onSoulChangeSelected);
         SocketConnection.send(CommandID.SUMMON_USE,param1);
      }
      
      public static function onSoulChangeSelected(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.SUMMON_USE,onSoulChangeSelected);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         _actorHeroSoulInfo.changeSelected(_loc3_);
         updateSoulView(MainManager.actorID);
      }
      
      public static function changeHomeState(param1:Boolean, param2:int) : void
      {
         var _loc3_:int = param1 ? SummonStateType.STATE_HOOME : SummonStateType.STATE_BAG;
         SocketConnection.addCmdListener(CommandID.SUMMON_HOME_STATE,onSoulHoneStateChange);
         SocketConnection.send(CommandID.SUMMON_HOME_STATE,param2,_loc3_);
      }
      
      public static function removeAiresSoulPrpsChange() : void
      {
      }
      
      private static function onSoulHoneStateChange(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.SUMMON_HOME_STATE,onSoulHoneStateChange);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:uint = _loc2_.readUnsignedInt();
         changeUserSoulState(MainManager.actorInfo.userID,_loc3_,_loc4_);
      }
      
      public static function changeUserSoulState(param1:uint, param2:uint, param3:uint) : void
      {
         var _loc4_:UserHeroSoulInfos = null;
         var _loc5_:Object = null;
         if(param1 == MainManager.actorInfo.userID)
         {
            _loc4_ = _actorHeroSoulInfo;
         }
         else
         {
            _loc4_ = HeroSoulManager.getUserHeroSoulInfo(param1);
         }
         if(_loc4_)
         {
            _loc4_.changeHomeStage(param2,param3);
            _loc5_ = new Object();
            _loc5_["uniqueID"] = param2;
            _loc5_["state"] = param3;
            dispatchEvent(new SummonEvent(SummonEvent.SUMMON_HOME_STATE_CHANGE,_loc5_));
         }
      }
      
      public static function clear() : void
      {
         _map.clear();
      }
      
      public static function getIDs() : Array
      {
         return _map.getKeys();
      }
      
      public static function getModels() : Array
      {
         return _map.getValues();
      }
      
      public static function forEach(param1:Function) : void
      {
         _map.forEach(param1);
      }
      
      public static function addSoulForBorn(param1:HeroSoulInfo) : void
      {
         _actorHeroSoulInfo.addBornInfo(param1);
         TasksManager.dispatchActionEvent(TaskActionEvent.TASK_COLLECT,param1.soulType.toString());
      }
      
      public static function getActorSoulVisible() : Boolean
      {
         return actorSoulVisible;
      }
      
      private static function getED() : EventDispatcher
      {
         if(_ed == null)
         {
            _ed = new EventDispatcher();
         }
         return _ed;
      }
      
      public static function addUserListener(param1:String, param2:uint, param3:Function) : void
      {
         getED().addEventListener(param1 + StringConstants.SIGN + param2.toString(),param3);
      }
      
      public static function removeUserListener(param1:String, param2:uint, param3:Function) : void
      {
         getED().removeEventListener(param1 + StringConstants.SIGN + param2.toString(),param3);
      }
      
      public static function dispatchUser(param1:String, param2:uint, param3:* = null) : void
      {
         if(getED().hasEventListener(param1 + StringConstants.SIGN + param2.toString()))
         {
            getED().dispatchEvent(new SummonEvent(param1 + StringConstants.SIGN + param2.toString(),param3));
         }
      }
      
      public static function hasUserListener(param1:String, param2:uint) : Boolean
      {
         return getED().hasEventListener(param1 + StringConstants.SIGN + param2.toString());
      }
      
      public static function addEventListener(param1:String, param2:Function) : void
      {
         getED().addEventListener(param1,param2);
      }
      
      public static function removeEventListener(param1:String, param2:Function) : void
      {
         getED().removeEventListener(param1,param2);
      }
      
      public static function dispatchEvent(param1:Event) : void
      {
         if(getED().hasEventListener(param1.type))
         {
            getED().dispatchEvent(param1);
         }
      }
      
      public static function hatchSoul(param1:int) : void
      {
         var _loc2_:int = int(HeroSoulXMLInfo.getHatchLv(param1));
         if(_loc2_ > MainManager.actorInfo.lv)
         {
            AlertManager.showSimpleAlarm("小侠士，该物品需要" + _loc2_ + "级才能孵化哦。");
            return;
         }
         _hatchId = param1;
         SocketConnection.send(CommandID.SOUL_HATCH,_hatchId);
      }
      
      private static function getHatchSoulID(param1:uint) : uint
      {
         if(ItemXMLInfo.getSummonHatchLv(param1) >= 40)
         {
            return ItemXMLInfo.getSummonID(param1);
         }
         return 0;
      }
      
      public static function onSoulHatch(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:HeroSoulInfo = new HeroSoulInfo();
         _loc3_.readForBorn(_loc2_);
         _loc3_.readFineSoul(_loc2_);
         var _loc4_:String = HeroSoulXMLInfo.getName(_loc3_.roleID);
         if(_loc3_.succFlg == true)
         {
            if(isSoulBagMax())
            {
               if(!isSoulStorageMax())
               {
                  TextAlert.show("小侠士你的英魂栏已满，孵化英魂已被放入英魂仓库！");
               }
            }
            addSoulForBorn(_loc3_);
            if(_loc3_.deleteID != 0)
            {
               if(HeroSoulManager.getActorHeroSoulInfo().currentHeroSoulInfo == null)
               {
                  HeroSoulManager.getActorHeroSoulInfo().changeSelected(_loc3_.uniqueID);
               }
               else if(HeroSoulManager.getActorHeroSoulInfo().currentHeroSoulInfo.uniqueID == _loc3_.deleteID)
               {
                  HeroSoulManager.getActorHeroSoulInfo().changeSelected(_loc3_.uniqueID);
               }
               HeroSoulManager.removeSoulByUniqueID(_loc3_.deleteID);
            }
            updateSoulView(MainManager.actorID);
            ItemManager.removeItem(_hatchId,1);
            dispatchEvent(new SummonEvent(SummonEvent.SUMMON_HATCH,_loc3_));
            AlertManager.showSimpleAlarm("恭喜你！孵化出了" + HeroSoulXMLInfo.getName(_loc3_.roleID));
            if(_actorHeroSoulInfo.soulList.length == 1)
            {
               changeState(_loc3_,3);
            }
         }
         else
         {
            AlertManager.showSimpleAlarm(AppLanguageDefine.NPC_DIALOG_MAP23[6] + _loc4_ + AppLanguageDefine.NPC_DIALOG_MAP23[7]);
            ItemManager.removeItem(_hatchId,1);
         }
      }
      
      public static function getCanHatchID() : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Boolean = false;
         var _loc1_:Array = HeroSoulXMLInfo.getHatchItems();
         _loc1_.sort(Array.NUMERIC);
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = int(HeroSoulXMLInfo.getHatchLv(_loc2_));
            _loc4_ = int(MainManager.actorInfo.lv);
            _loc5_ = int(ItemManager.getItemCount(_loc2_));
            _loc6_ = int(HeroSoulXMLInfo.getHatchSoul(_loc2_));
            _loc7_ = HeroSoulManager.getActorHeroSoulInfo().isHaveSoulByType(_loc6_);
            if(_loc5_ > 0 && _loc4_ >= _loc3_ && !_loc7_)
            {
               return _loc2_;
            }
         }
         return 0;
      }
      
      public static function getCanHatchItem(param1:int) : int
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:Array = HeroSoulXMLInfo.getHatchItemArr(param1);
         if(_loc2_ == null || _loc2_.length == 0)
         {
            return 0;
         }
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = int(_loc2_[_loc4_]);
            _loc6_ = int(HeroSoulXMLInfo.getHatchLv(_loc5_));
            _loc7_ = int(MainManager.actorInfo.lv);
            _loc8_ = int(ItemManager.getItemCount(_loc5_));
            if(_loc8_ > 0 && _loc7_ >= _loc6_)
            {
               return _loc5_;
            }
            _loc4_++;
         }
         return 0;
      }
      
      public static function checkHasHatched(param1:uint) : Boolean
      {
         var _loc5_:HeroSoulInfo = null;
         var _loc2_:uint = HeroSoulXMLInfo.getHatchSoul(param1);
         var _loc3_:Array = _actorHeroSoulInfo.soulList;
         var _loc4_:uint = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc4_] as HeroSoulInfo;
            if(uint(_loc5_.roleID / 10) == uint(_loc2_ / 10))
            {
               return true;
            }
            _loc4_++;
         }
         return false;
      }
      
      public static function getBornHeroSoulInfo() : void
      {
         HeroSoulManager.addEventListener(SummonEvent.SUMMON_BORN,onSoulBorn);
      }
      
      public static function onSoulBorn(param1:SummonEvent) : void
      {
         HeroSoulManager.removeEventListener(SummonEvent.SUMMON_BORN,onSoulBorn);
         _isContinueCatch = true;
         HeroSoulManager.addEventListener(SummonEvent.SUMMON_CANNOT_CATCH,cannotCatch);
         _data = param1.data;
      }
      
      public static function cannotCatch(param1:SummonEvent) : void
      {
         _isContinueCatch = false;
         HeroSoulManager.removeEventListener(SummonEvent.SUMMON_CANNOT_CATCH,cannotCatch);
      }
      
      public static function checkHasSoul(param1:uint) : Boolean
      {
         var _loc4_:HeroSoulInfo = null;
         var _loc2_:Array = _actorHeroSoulInfo.soulList;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc3_] as HeroSoulInfo;
            if(uint(_loc4_.roleID / 10) == uint(param1 / 10))
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public static function isSuperSoul(param1:int) : Boolean
      {
         return param1 % 10 >= 5;
      }
      
      public static function hasFollowSoul() : Boolean
      {
         return getActorHeroSoulInfo().currentHeroSoulInfo != null;
      }
      
      public static function getQualityNick(param1:String, param2:uint = 0) : String
      {
         var _loc3_:String = "#" + getQualityColorUint(param2).toString(16);
         return "<font color=\'" + _loc3_ + "\'>" + param1 + "</font>";
      }
      
      public static function getQualityColorUint(param1:uint) : uint
      {
         var _loc2_:uint = 0;
         switch(param1)
         {
            case 1:
               _loc2_ = 16777215;
               break;
            case 2:
               _loc2_ = 4383365;
               break;
            case 3:
               _loc2_ = 3394815;
               break;
            case 4:
               _loc2_ = 13801727;
               break;
            case 5:
               _loc2_ = 16753499;
               break;
            default:
               _loc2_ = 16777215;
         }
         return _loc2_;
      }
      
      public static function getQualityName(param1:int) : String
      {
         var _loc2_:String = "";
         switch(param1)
         {
            case 1:
               _loc2_ = "普通";
               break;
            case 2:
               _loc2_ = "优秀";
               break;
            case 3:
               _loc2_ = "杰出";
               break;
            case 4:
               _loc2_ = "完美";
               break;
            case 5:
               _loc2_ = "史诗";
               break;
            default:
               _loc2_ = "";
         }
         return getQualityNick(_loc2_,param1);
      }
      
      public static function getQualitySoul(param1:int, param2:int) : HeroSoulInfo
      {
         var _loc4_:HeroSoulInfo = null;
         var _loc3_:Array = getActorHeroSoulInfo().soulList;
         for each(_loc4_ in _loc3_)
         {
            if(_loc4_.roleID == param1 && _loc4_.quality == param2)
            {
               return _loc4_;
            }
         }
         return null;
      }
      
      public static function freeSoul(param1:uint, param2:int = 0) : void
      {
         SocketConnection.removeCmdListener(CommandID.SUMMON_FREE,onSoulFreed);
         SocketConnection.addCmdListener(CommandID.SUMMON_FREE,onSoulFreed);
         SocketConnection.send(CommandID.SUMMON_FREE,param1,param2);
      }
      
      private static function onSoulFreed(param1:SocketEvent) : void
      {
         var _loc6_:HeroSoulInfo = null;
         var _loc8_:HeroSoulInfo = null;
         SocketConnection.removeCmdListener(CommandID.SUMMON_FREE,onSoulFreed);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:uint = uint(_loc2_.readInt());
         var _loc5_:Array = getActorHeroSoulInfo().soulList;
         var _loc7_:int = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc8_ = _loc5_[_loc7_] as HeroSoulInfo;
            if(_loc8_.uniqueID == _loc3_)
            {
               _loc6_ = _loc5_.splice(_loc7_,1)[0];
               if(_loc4_ != 1)
               {
                  AlertManager.showSimpleAlarm("小侠士，你的 " + _loc6_.nick + " 已被成功放生！");
               }
               break;
            }
            _loc7_++;
         }
         dispatchEvent(new SummonEvent(SummonEvent.SUMMON_FREE,_loc6_));
      }
      
      public static function soulStorage(param1:uint, param2:uint) : void
      {
         if(checkMax(param2))
         {
            SocketConnection.removeCmdListener(CommandID.SUMMON_STORAGE,onSoulStorage);
            SocketConnection.addCmdListener(CommandID.SUMMON_STORAGE,onSoulStorage);
            SocketConnection.send(CommandID.SUMMON_STORAGE,param1,param2);
         }
      }
      
      private static function checkMax(param1:uint) : Boolean
      {
         if(param1 == 1)
         {
            if(isSoulStorageMax())
            {
               AlertManager.showSimpleAlarm("小侠士，你的仓库不能再放入更多的英魂了！");
               return false;
            }
         }
         else if(isSoulBagMax())
         {
            AlertManager.showSimpleAlarm("小侠士，你的英魂背包不能再放入更多的英魂了！");
            return false;
         }
         return true;
      }
      
      private static function onSoulStorage(param1:SocketEvent) : void
      {
         var _loc5_:HeroSoulInfo = null;
         SocketConnection.removeCmdListener(CommandID.SUMMON_STORAGE,onSoulStorage);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:uint = _loc2_.readUnsignedInt();
         for each(_loc5_ in _actorHeroSoulInfo.soulList)
         {
            if(_loc5_.uniqueID == _loc3_)
            {
               _loc5_.state = _loc4_;
               if(_loc4_ == SummonStateType.STATE_BAG)
               {
                  TextAlert.show("一只英魂已经放入英魂栏！");
               }
               else if(_loc4_ == SummonStateType.STATE_STORAGE)
               {
                  TextAlert.show("一只英魂已经放入仓库！");
               }
               dispatchEvent(new SummonEvent(SummonEvent.SUMMON_STORAGE,_loc5_));
               break;
            }
         }
      }
      
      public static function isSoulBagMax() : Boolean
      {
         return _actorHeroSoulInfo.soulBagList.length >= MAX_BAG_SOUL;
      }
      
      public static function isSoulStorageMax() : Boolean
      {
         return _actorHeroSoulInfo.soulStorageList.length >= MAX_STORAGE_SOUL;
      }
      
      public static function hasSoulType(param1:int) : Boolean
      {
         var _loc6_:int = 0;
         var _loc2_:int = int(HeroSoulXMLInfo.getSoulType(param1));
         var _loc3_:Array = getActorHeroSoulInfo().soulList;
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = int(HeroSoulXMLInfo.getSoulType(_loc3_[_loc5_].roleID));
            if(_loc6_ == _loc2_)
            {
               return true;
            }
            _loc5_++;
         }
         return false;
      }
      
      public static function isSummCanChange(param1:HeroSoulInfo) : Boolean
      {
         var _loc2_:HeroSoulInfo = HeroSoulManager.getActorHeroSoulInfo().currentHeroSoulInfo;
         if(_loc2_ != null && param1.uniqueID == _loc2_.uniqueID)
         {
            AlertManager.showSimpleAlarm("小侠士，该" + HeroSoulXMLInfo.getName(param1.roleID) + "正在出战中，不能选择哦！");
            param1 = null;
            return false;
         }
         _loc2_ = HeroSoulManager.getActorHeroSoulInfo().selectedHeroSoulInfo;
         if(_loc2_ != null && param1.uniqueID == _loc2_.uniqueID)
         {
            AlertManager.showSimpleAlarm("小侠士，该" + HeroSoulXMLInfo.getName(param1.roleID) + "在待出战状态，不能选择哦！");
            param1 = null;
            return false;
         }
         if(Boolean(param1) && param1.state == SummonStateType.STATE_ON_HOOK)
         {
            AlertManager.showSimpleAlarm("小侠士，该" + HeroSoulXMLInfo.getName(param1.roleID) + "正在修炼中，不能选择哦！");
            param1 = null;
            return false;
         }
         return true;
      }
      
      public static function getAllHeroSoulInfos() : Array
      {
         var _loc5_:int = 0;
         var _loc6_:HeroSoulInfo = null;
         var _loc1_:Array = HeroSoulXMLInfo.getAllSoulTypeArr();
         var _loc2_:int = int(_loc1_.length);
         var _loc3_:Array = [];
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = int(_loc1_[_loc4_]);
            if(getActorHeroSoulInfo().isHaveSoulByType(_loc5_))
            {
               _loc6_ = getActorHeroSoulInfo().getHeroSoulInfoBySoulType(_loc5_);
               if((Boolean(_loc6_)) && (_loc6_.roleID < 8000 || _loc6_.roleID > 8500))
               {
                  _loc3_.push(_loc6_);
               }
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public static function callSoulForPVE() : void
      {
         var _loc1_:KeyInfo = null;
         if(MainManager.actorInfo.heroSoulType > 0 && callSoulCount == 0)
         {
            if(HeroSoulManager.getActorHeroSoulInfo().currentHeroSoulInfo.state != 3)
            {
               _loc1_ = new KeyInfo();
               _loc1_.dataID = HeroSoulManager.CALL_SOUL_SKILL_ID;
               _loc1_.lv = 1;
               KeySkillProcess.exec(MainManager.actorModel,_loc1_);
            }
         }
      }
   }
}

