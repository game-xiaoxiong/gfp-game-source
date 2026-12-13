package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.Constant;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.action.keyboard.KeySkillProcess;
   import com.gfp.core.config.xml.ActionXMLInfo;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.config.xml.SummonXMLInfo;
   import com.gfp.core.events.SkillEvent;
   import com.gfp.core.events.SummonEvent;
   import com.gfp.core.events.TaskActionEvent;
   import com.gfp.core.events.UserEvent;
   import com.gfp.core.info.KeyInfo;
   import com.gfp.core.info.SummonInfo;
   import com.gfp.core.info.SummonPropInfo;
   import com.gfp.core.info.SummonSkillInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.info.UserSummonInfos;
   import com.gfp.core.info.item.ItemNorInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.info.mall.MallProductInfo;
   import com.gfp.core.info.mall.MallXmlInfo;
   import com.gfp.core.language.AppLanguageDefine;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.model.PeopleModel;
   import com.gfp.core.model.SummonModel;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.ui.alert.TextAlert;
   import com.gfp.core.utils.StringConstants;
   import com.gfp.core.utils.SummonStateType;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   import flash.utils.ByteArray;
   import flash.utils.IDataInput;
   import org.taomee.ds.HashMap;
   import org.taomee.net.SocketEvent;
   import org.taomee.utils.DisplayUtil;
   
   public class SummonManager
   {
      
      private static var _actorSummonInfo:UserSummonInfos;
      
      public static var AI_State:uint;
      
      public static var currentPanelEquipSummonId:int;
      
      private static var _autoCallFight:Boolean;
      
      public static var callSummonCount:int;
      
      private static var isSendEvolve:Boolean;
      
      private static var _ed:EventDispatcher;
      
      private static var _hatchId:int;
      
      private static var _catchID:uint;
      
      private static var _catchtable:Boolean;
      
      private static var _data:Object;
      
      public static const SUMMON_HATCH_EVENT:String = "summon_hatch_event";
      
      public static const SUMMON_EVOLVE_EVENT:String = "summon_evolve_event";
      
      private static var _otherUserMap:HashMap = new HashMap();
      
      private static var _summonModelMap:HashMap = new HashMap();
      
      private static var _map:HashMap = new HashMap();
      
      private static var _mapStage:HashMap = new HashMap();
      
      private static var _skillEnabledMap:HashMap = new HashMap();
      
      public static var SHOW_EXP_ALERT:Boolean = true;
      
      public static const EXPAND_BAG_EXCHANGE_ID:int = 2575;
      
      public static const CLOSETY_STEP_ARR:Array = [[0,10,50,120,220,350,510,700],[700,750,850,1000,1200,1450,1750,2100]];
      
      private static const MAX_BAG_SUMMON:uint = 6;
      
      public static const TURN_BACK_FACTOR:Array = [1.2,1.2,1.4,1.6,1.6,1.3,1.3,1.5,1.7,1.7];
      
      private static var MAX_STORAGE_SUMMON:uint = 400;
      
      private static const ATK_DEF_MAX_GROW:Array = [1048,1568,2138,4136];
      
      private static const ATK_DEF_MIN_GROW:Array = [650,1050,1570,2140];
      
      private static const MIDDLE_MAX_GROW:Array = [998,1498,1998,4136];
      
      private static const MIDDLE_MIN_GROW:Array = [600,1000,1500,2000];
      
      private static const EAT_SUMMON_GROW:Array = [3,4,5,8,15];
      
      public static var AriesLastEnterSec:int = 0;
      
      public static const CALL_SUMMON_SKILL_ID:int = 4021375;
      
      private static var evolveSummonPipe:Object = {};
      
      public static var LVL_CHANGE_ALERT:Boolean = true;
      
      private static var actorSummonVisible:Boolean = true;
      
      private static var NEED_ITEM_MALL_PAGE:Object = {1410206:1};
      
      private static var _isContinueCatch:Boolean = true;
      
      public function SummonManager()
      {
         super();
      }
      
      public static function get autoCallFight() : Boolean
      {
         return _autoCallFight;
      }
      
      public static function destroy() : void
      {
         _map.eachValue(function(param1:SummonModel):void
         {
            param1.destroy();
            param1 = null;
         });
         _map.clear();
      }
      
      public static function setStorageMax(param1:int) : void
      {
      }
      
      public static function readActorSummonForLogin(param1:IDataInput) : UserSummonInfos
      {
         _actorSummonInfo = new UserSummonInfos(MainManager.actorID);
         _actorSummonInfo.readForActorLogin(param1);
         requestList();
         airesSummonPrpsChange();
         addSummonBreakListener();
         SocketConnection.addCmdListener(CommandID.SUMMON_UPGRDE_SKILL,responseUpgradeSkill);
         SocketConnection.addCmdListener(CommandID.SUMMON_HATCH,onSummonHatch);
         SocketConnection.addCmdListener(CommandID.SUMMON_CALL,onSummonCall);
         UserManager.addEventListener(SkillEvent.SKILL_ACTION,onCallSummonSkill);
         return _actorSummonInfo;
      }
      
      public static function requestList() : void
      {
         SocketConnection.addCmdListener(CommandID.SUMMON_LIST,onGetSummonList);
         SocketConnection.send(CommandID.SUMMON_LIST);
      }
      
      private static function onGetSummonList(param1:SocketEvent) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:SummonInfo = null;
         SocketConnection.removeCmdListener(CommandID.SUMMON_LIST,onGetSummonList);
         var _loc2_:ByteArray = param1.data as ByteArray;
         if(_actorSummonInfo)
         {
            _actorSummonInfo.readForActorList(_loc2_);
            _loc3_ = _actorSummonInfo.summonList;
            _autoCallFight = false;
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc5_ = _loc3_[_loc4_];
               if(_loc5_.state == SummonStateType.STATE_BATTLE_FOLLOW)
               {
                  _autoCallFight = true;
                  break;
               }
               _loc4_++;
            }
         }
         requestListProp();
      }
      
      public static function requestListProp() : void
      {
         SocketConnection.addCmdListener(CommandID.SUMMON_LIST_PROP,onGetSummonListProp);
         SocketConnection.send(CommandID.SUMMON_LIST_PROP);
      }
      
      private static function onGetSummonListProp(param1:SocketEvent) : void
      {
         var _loc5_:SummonPropInfo = null;
         SocketConnection.removeCmdListener(CommandID.SUMMON_LIST_PROP,onGetSummonListProp);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedShort();
         var _loc4_:uint = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = new SummonPropInfo(_loc2_,true);
            updateSummonProp(_loc5_);
            _loc4_++;
         }
         dispatchEvent(new SummonEvent(SummonEvent.SUMMON_PRO_UPDATE,null));
      }
      
      public static function updateSummonProp(param1:SummonPropInfo) : void
      {
         var _loc4_:SummonInfo = null;
         var _loc2_:Array = _actorSummonInfo.summonList;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc3_] as SummonInfo;
            if(_loc4_.uniqueID == param1.userID)
            {
               _loc4_.props = param1;
               _loc4_.lv = _loc4_.props.lv;
               _loc2_[_loc3_] = _loc4_;
               if(param1.equips)
               {
                  _loc4_.equips = param1.equips;
                  param1.equips = null;
               }
               if(SummonEvolveManager.isSummonEvolveAble(_loc4_))
               {
                  if(!isSendEvolve)
                  {
                     evolveSummon(_loc4_,true);
                  }
                  else
                  {
                     evolveSummonPipe[_loc4_.uniqueID] = _loc4_;
                  }
               }
               break;
            }
            _loc3_++;
         }
         _actorSummonInfo.initSelectedSummon();
      }
      
      private static function doEvolve() : void
      {
         var _loc1_:SummonInfo = null;
         if(isSendEvolve)
         {
            return;
         }
         var _loc2_:int = 0;
         var _loc3_:* = evolveSummonPipe;
         for each(_loc1_ in _loc3_)
         {
            delete evolveSummonPipe[_loc1_.uniqueID];
            evolveSummon(_loc1_,true);
         }
      }
      
      public static function updateSummonSkill(param1:uint, param2:uint, param3:SummonSkillInfo) : void
      {
         var _loc6_:SummonInfo = null;
         var _loc4_:Array = _actorSummonInfo.summonList;
         var _loc5_:uint = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc6_ = _loc4_[_loc5_] as SummonInfo;
            if(_loc6_.uniqueID == param1)
            {
               _loc6_.updateSkill(param2,param3);
               _loc4_[_loc5_] = _loc6_;
               break;
            }
            _loc5_++;
         }
      }
      
      public static function getSummonSkills(param1:uint) : Array
      {
         var _loc4_:SummonInfo = null;
         var _loc2_:Array = _actorSummonInfo.summonList;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc3_] as SummonInfo;
            if(_loc4_.uniqueID == param1)
            {
               return _loc4_.skillList;
            }
            _loc3_++;
         }
         return [];
      }
      
      public static function getSummonSkillLearn(param1:uint) : Array
      {
         var _loc4_:SummonInfo = null;
         var _loc2_:Array = _actorSummonInfo.summonList;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc3_] as SummonInfo;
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
         var _loc5_:SummonInfo = null;
         var _loc6_:Array = null;
         var _loc7_:uint = 0;
         var _loc3_:Array = _actorSummonInfo.summonList;
         var _loc4_:uint = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc4_] as SummonInfo;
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
         var _loc5_:SummonInfo = null;
         var _loc6_:Array = null;
         var _loc7_:SummonSkillInfo = null;
         var _loc3_:Array = _actorSummonInfo.summonList;
         var _loc4_:uint = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc4_] as SummonInfo;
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
      
      public static function getSummonInfo(param1:uint) : SummonInfo
      {
         var _loc4_:SummonInfo = null;
         var _loc2_:Array = _actorSummonInfo.summonList;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc3_] as SummonInfo;
            if(_loc4_.uniqueID == param1)
            {
               return _loc4_;
            }
            _loc3_++;
         }
         return new SummonInfo();
      }
      
      public static function getSummonListByRoleType(param1:int) : Array
      {
         var _loc4_:SummonInfo = null;
         var _loc2_:Array = _actorSummonInfo.summonList;
         var _loc3_:Array = [];
         for each(_loc4_ in _loc2_)
         {
            if(_loc4_.summonType == param1)
            {
               _loc3_.push(_loc4_);
            }
         }
         return _loc3_;
      }
      
      public static function getSummonListByType(param1:int) : Array
      {
         var _loc4_:SummonInfo = null;
         var _loc2_:Array = _actorSummonInfo.summonList;
         var _loc3_:Array = [];
         for each(_loc4_ in _loc2_)
         {
            if(_loc4_.summonType / 10 == param1 / 10)
            {
               _loc3_.push(_loc4_);
            }
         }
         return _loc3_;
      }
      
      public static function getSummonListByFuncType(param1:int) : Array
      {
         var _loc4_:SummonInfo = null;
         var _loc2_:Array = _actorSummonInfo.summonList;
         var _loc3_:Array = [];
         for each(_loc4_ in _loc2_)
         {
            if(_loc4_.summonFuncType == param1)
            {
               _loc3_.push(_loc4_);
            }
         }
         return _loc3_;
      }
      
      public static function getSummonListByRoleId(param1:int) : SummonInfo
      {
         var _loc3_:SummonInfo = null;
         var _loc2_:Array = _actorSummonInfo.summonList;
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_.roleID == param1)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      public static function getActorSummonInfo() : UserSummonInfos
      {
         return _actorSummonInfo;
      }
      
      public static function getActorSummonInfoPreID(param1:int) : Array
      {
         var _loc5_:SummonInfo = null;
         var _loc2_:Array = [];
         var _loc3_:Array = _actorSummonInfo.summonList;
         var _loc4_:uint = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc4_] as SummonInfo;
            if(SummonXMLInfo.getSummonType(_loc5_.roleID) == param1)
            {
               _loc2_.push(_loc5_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public static function setupUserSummonInfo(param1:uint, param2:UserSummonInfos) : void
      {
         _otherUserMap.add(param1,param2);
      }
      
      public static function getUserSummonInfo(param1:uint) : UserSummonInfos
      {
         return _otherUserMap.getValue(param1) || (param1 == MainManager.actorID ? _actorSummonInfo : null);
      }
      
      public static function updateSummonView(param1:uint) : void
      {
         var _loc3_:UserSummonInfos = null;
         var _loc4_:SummonInfo = null;
         var _loc5_:PeopleModel = null;
         var _loc6_:SummonModel = null;
         var _loc7_:DisplayObjectContainer = null;
         var _loc2_:SummonModel = _summonModelMap.remove(param1);
         if(_loc2_)
         {
            DisplayUtil.removeForParent(_loc2_);
            _loc2_.destroy();
         }
         _loc3_ = getUserSummonInfo(param1);
         if(Boolean(_loc3_) && Boolean(MapManager.currentMap) && Boolean(MapManager.currentMap.info))
         {
            if(MapManager.currentMap.info.mapType == MapType.PVE || MapManager.currentMap.info.mapType == MapType.PVP)
            {
               _loc4_ = _loc3_.fightSummonInfo;
            }
            else if(MapManager.currentMap.info.mapType == MapType.STAND || MapManager.currentMap.info.mapType == MapType.TRADE || MapManager.currentMap.info.mapType == MapType.MINI_ROOM)
            {
               _loc4_ = _loc3_.currentSummonInfo;
            }
         }
         if(Boolean(_loc3_) && Boolean(_loc4_))
         {
            if(param1 == MainManager.actorID)
            {
               _loc5_ = MainManager.actorModel;
            }
            else
            {
               _loc5_ = UserManager.getModel(param1) as PeopleModel;
            }
            if(Boolean(_loc5_) && Boolean(_loc5_.parent) && !MapManager.isFightMap)
            {
               _loc4_.troop = _loc5_.info.troop;
               _loc4_.stageID = _loc4_.uniqueID;
               _loc6_ = new SummonModel(_loc4_,_loc5_);
               _loc7_ = _loc5_.parent;
               _loc7_.addChild(_loc6_);
               _summonModelMap.add(param1,_loc6_);
               if(param1 == MainManager.actorID)
               {
                  updateActorSummonVisible();
               }
            }
         }
         dispatchUser(SummonEvent.SUMMON_UPDATE,param1);
      }
      
      public static function getSummonUserInfoBySummonInfo(param1:SummonInfo) : UserInfo
      {
         var _loc2_:UserInfo = new UserInfo();
         _loc2_.roleType = param1.roleID;
         _loc2_.nick = param1.nick;
         _loc2_.lv = param1.lv;
         _loc2_.createTime = param1.uniqueID;
         _loc2_.userID = param1.stageID;
         _loc2_.exp = param1.exp;
         _loc2_.mp = param1.mp;
         _loc2_.troop = param1.troop;
         _loc2_.hp = param1.hp;
         _loc2_.maxHp = param1.hpMax;
         _loc2_.mp = param1.mp;
         _loc2_.maxMp = param1.mpMax;
         _loc2_.serverSpeed = param1.serverSpeed;
         _loc2_.isTurnBack = param1.isTurnBack;
         if(param1.pos)
         {
            _loc2_.pos = param1.pos;
         }
         return _loc2_;
      }
      
      public static function removePeople(param1:uint) : void
      {
         var _loc2_:SummonModel = _summonModelMap.remove(param1);
         if(_loc2_)
         {
            DisplayUtil.removeForParent(_loc2_);
            _loc2_.destroy();
         }
         _otherUserMap.remove(param1);
      }
      
      public static function getUserSummonModel(param1:uint) : SummonModel
      {
         return _summonModelMap.getValue(param1);
      }
      
      public static function getMasterID(param1:uint) : uint
      {
         var masterID:uint = 0;
         var summonID:uint = param1;
         _summonModelMap.forEach(function(param1:uint, param2:SummonModel):void
         {
            if(param2.info.userID == summonID)
            {
               masterID = param1;
            }
         });
         return masterID;
      }
      
      public static function eachSummonModel(param1:Function) : void
      {
         _summonModelMap.eachValue(param1);
      }
      
      public static function setupForStage(param1:uint, param2:SummonInfo) : void
      {
         if(param1 == MainManager.actorID)
         {
            _actorSummonInfo.updateForFight(param2);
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
         _actorSummonInfo.clearFightInfo();
         if(MainManager.actorModel.fightSummonModel)
         {
            MainManager.actorModel.fightSummonModel.destroyAIwords();
            MainManager.actorModel.fightSummonModel = null;
         }
         SummonManager.AI_State = 0;
      }
      
      public static function getModelForStage(param1:uint) : SummonModel
      {
         return UserManager.getModel(param1) as SummonModel;
      }
      
      public static function summonEvolveUpdate(param1:uint, param2:uint, param3:Array) : void
      {
         var _loc4_:UserSummonInfos = _actorSummonInfo;
         _loc4_.updateForEvolve(param1,param2,param3);
      }
      
      public static function removeSummonByUniqueID(param1:uint) : void
      {
         var _loc2_:UserSummonInfos = _actorSummonInfo;
         _loc2_.removeSummonByUniqueID(param1);
      }
      
      public static function updateFollowInfo(param1:uint, param2:Boolean) : void
      {
         var _loc3_:UserSummonInfos = null;
         if(param1 == MainManager.actorID)
         {
            _loc3_ = _actorSummonInfo;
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
      
      public static function setSummonFollow(param1:Boolean, param2:Boolean = true, param3:Boolean = true) : void
      {
         var _loc4_:uint = 2;
         if(param1)
         {
            _loc4_ = param2 ? (_autoCallFight ? uint(SummonStateType.STATE_BATTLE_FOLLOW) : uint(SummonStateType.STATE_BATTLE_FOLLOW_NEED_CALL)) : (param3 ? uint(SummonStateType.STATE_BATTLE_FOLLOW) : uint(SummonStateType.STATE_BATTLE_FOLLOW_NEED_CALL));
         }
         var _loc5_:ByteArray = new ByteArray();
         _loc5_.writeByte(_loc4_);
         SocketConnection.send(CommandID.SUMMON_CALL,_loc5_);
      }
      
      public static function changeSelected(param1:uint, param2:Boolean = true, param3:Boolean = true) : void
      {
         var _loc4_:int = param2 ? (_autoCallFight ? SummonStateType.STATE_BATTLE_FOLLOW : SummonStateType.STATE_BATTLE_FOLLOW_NEED_CALL) : (param3 ? SummonStateType.STATE_BATTLE_FOLLOW : SummonStateType.STATE_BATTLE_FOLLOW_NEED_CALL);
         SocketConnection.addCmdListener(CommandID.SUMMON_USE,onSummonChangeSelected);
         SocketConnection.send(CommandID.SUMMON_USE,param1,_loc4_);
      }
      
      public static function onSummonChangeSelected(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.SUMMON_USE,onSummonChangeSelected);
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:uint = _loc2_.readUnsignedInt();
         _autoCallFight = _loc4_ == SummonStateType.STATE_BATTLE_FOLLOW;
         _actorSummonInfo.changeSelected(_loc3_);
         updateSummonView(MainManager.actorID);
      }
      
      public static function changeHomeState(param1:Boolean, param2:int) : void
      {
         var _loc3_:int = param1 ? SummonStateType.STATE_HOOME : SummonStateType.STATE_BAG;
         SocketConnection.addCmdListener(CommandID.SUMMON_HOME_STATE,onSummonHoneStateChange);
         SocketConnection.send(CommandID.SUMMON_HOME_STATE,param2,_loc3_);
      }
      
      public static function feedSummon(param1:int, param2:int, param3:uint, param4:Array) : void
      {
         SocketConnection.addCmdListener(CommandID.SUMMON_FEED,onFeedSummon);
         var _loc5_:ByteArray = new ByteArray();
         _loc5_.writeUnsignedInt(param1);
         _loc5_.writeUnsignedInt(param2);
         _loc5_.writeUnsignedInt(param3);
         var _loc6_:uint = param4.length;
         _loc5_.writeUnsignedInt(_loc6_);
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_)
         {
            _loc5_.writeUnsignedInt(param4[_loc7_]);
            _loc7_++;
         }
         SocketConnection.send(CommandID.SUMMON_FEED,_loc5_);
      }
      
      private static function onFeedSummon(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.SUMMON_FEED,onFeedSummon);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:uint = _loc2_.readUnsignedInt();
         var _loc5_:uint = _loc2_.readUnsignedInt();
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            removeSummonByUniqueID(_loc2_.readUnsignedInt());
            _loc6_++;
         }
         var _loc7_:SummonInfo = new SummonInfo();
         _loc7_.readForSimple(_loc2_);
         updateForFeed(_loc7_);
         updateSummonView(MainManager.actorID);
         if(_loc4_ > 0)
         {
            ItemManager.removeItem(_loc3_,_loc4_);
         }
         dispatchEvent(new SummonEvent(SummonEvent.SUMMON_FEED,_loc7_));
      }
      
      public static function updateForFeed(param1:SummonInfo) : void
      {
         var _loc2_:SummonInfo = null;
         _loc2_ = getSummonInfo(param1.uniqueID);
         _loc2_.props.copySimpleInfo(param1.props);
         _loc2_.isTurnBack = param1.isTurnBack;
         _loc2_.quality = param1.quality;
         _loc2_.genesAtk = param1.genesAtk;
         _loc2_.genesHp = param1.genesHp;
         _loc2_.lv = param1.lv;
         _loc2_.exp = param1.exp;
      }
      
      public static function turnBackSummon(param1:uint) : void
      {
         SocketConnection.addCmdListener(CommandID.SUMMON_TURN_BACK,onTurnBack);
         SocketConnection.send(CommandID.SUMMON_TURN_BACK,param1);
      }
      
      public static function airesSummonPrpsChange() : void
      {
         SocketConnection.addCmdListener(CommandID.SUMMON_ARIES_SERVER_TIPS,onAriesChange);
      }
      
      public static function removeAiresSummonPrpsChange() : void
      {
      }
      
      private static function onTurnBack(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:SummonInfo = new SummonInfo();
         _loc3_.readForSimple(_loc2_);
         var _loc4_:SummonInfo = new SummonInfo();
         _loc4_.props = new SummonPropInfo();
         _loc4_.props.copySimpleInfo(getSummonInfo(_loc3_.uniqueID).props);
         dispatchEvent(new SummonEvent(SummonEvent.SUMMON_TURN_BACK,{
            "newInfo":_loc3_,
            "oldInfo":_loc4_
         }));
         updateForFeed(_loc3_);
         updateSummonView(MainManager.actorID);
      }
      
      public static function onAriesChange(param1:SocketEvent) : void
      {
         var lvOff:int;
         var czOff:int;
         var summonInfo:SummonInfo = null;
         var oldInfo:SummonInfo = null;
         var actor:UserSummonInfos = null;
         var model:SummonModel = null;
         var evt:SocketEvent = param1;
         var data:ByteArray = evt.data as ByteArray;
         data.position = 0;
         summonInfo = new SummonInfo();
         summonInfo.readForSimple(data);
         oldInfo = getSummonInfo(summonInfo.uniqueID);
         if(SHOW_EXP_ALERT && summonInfo.exp - oldInfo.exp > 0)
         {
            TextAlert.show("仙兽经验+" + (summonInfo.exp - oldInfo.exp));
         }
         lvOff = summonInfo.lv - oldInfo.lv;
         czOff = SummonManager.getSummonBornGrow(summonInfo) - SummonManager.getSummonBornGrow(oldInfo);
         if(lvOff != 0 && LVL_CHANGE_ALERT)
         {
            if(SummonXMLInfo.getSummonType(summonInfo.roleID) != 1001)
            {
               AlertManager.showSimpleAlarm("恭喜小侠士，" + SummonXMLInfo.getName(oldInfo.roleID) + "经过此次锻炼，等级提升" + lvOff.toString() + "级，已经" + summonInfo.lv.toString() + "级喽。",function():void
               {
                  dispatchEvent(new SummonEvent(SummonEvent.SUMMON_ARIES_PRPS_CHANG_COMPLETE,{
                     "newInfo":summonInfo,
                     "oldInfo":oldInfo
                  }));
               });
            }
            actor = getActorSummonInfo();
            if(Boolean(actor) && Boolean(actor.currentSummonInfo) && actor.currentSummonInfo.uniqueID == summonInfo.uniqueID)
            {
               model = UserManager.getModelByRoleType(actor.currentSummonInfo.roleID) as SummonModel;
               if(model)
               {
                  model.info.lv = summonInfo.lv;
                  model.upDateNickText();
                  model.dispatchEvent(new UserEvent(UserEvent.SUMMONE_INFO,model.info));
               }
            }
         }
         else if(czOff != 0 && LVL_CHANGE_ALERT)
         {
            AlertManager.showSimpleAlarm("恭喜小侠士，" + SummonXMLInfo.getName(oldInfo.roleID) + "经过此次锻炼，成长值+" + czOff + "，已经" + SummonManager.getSummonBornGrow(summonInfo).toString() + "成长值喽。");
         }
         LVL_CHANGE_ALERT = true;
         AriesLastEnterSec = 0;
         dispatchEvent(new SummonEvent(SummonEvent.SUMMON_ARIES_PRPS_CHANG,{
            "newInfo":summonInfo,
            "oldInfo":oldInfo
         }));
         updateForFeed(summonInfo);
         updateSummonView(MainManager.actorID);
      }
      
      private static function onSummonHoneStateChange(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.SUMMON_HOME_STATE,onSummonHoneStateChange);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:uint = _loc2_.readUnsignedInt();
         changeUserSummonState(MainManager.actorInfo.userID,_loc3_,_loc4_);
      }
      
      public static function changeUserSummonState(param1:uint, param2:uint, param3:uint) : void
      {
         var _loc4_:UserSummonInfos = null;
         var _loc5_:Object = null;
         if(param1 == MainManager.actorInfo.userID)
         {
            _loc4_ = _actorSummonInfo;
         }
         else
         {
            _loc4_ = SummonManager.getUserSummonInfo(param1);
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
      
      public static function summonBreak(param1:SummonInfo) : void
      {
         var summonInfo:SummonInfo = param1;
         var itemID:uint = ItemXMLInfo.getSummonBreakItem(summonInfo.quality);
         if(ItemManager.getItemCount(itemID) == 0)
         {
            AlertManager.showSimpleAlarm("小侠士，你没有物品：" + ItemXMLInfo.getName(itemID) + "!");
            return;
         }
         AlertManager.showSimpleAlert("将" + summonInfo.nick + "仙兽由" + getQualityName(summonInfo.quality) + "觉醒成" + getQualityName(summonInfo.quality + 1) + "需要消耗一个" + ItemXMLInfo.getName(itemID) + "，确定使用吗？",function():void
         {
            addSummonBreakListener();
            SocketConnection.send(CommandID.SUMMON_BREAK,summonInfo.uniqueID);
         });
      }
      
      public static function addSummonBreakListener() : void
      {
         SocketConnection.addCmdListener(CommandID.SUMMON_BREAK,onSummonBreak);
      }
      
      public static function removeSummonBreakListener() : void
      {
      }
      
      private static function onSummonBreak(param1:SocketEvent) : void
      {
         removeSummonBreakListener();
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:int = int(_loc2_.readUnsignedInt());
         if(_loc3_ != 0 && _loc4_ != 0)
         {
            ItemManager.removeItem(_loc3_,_loc4_);
         }
         var _loc5_:SummonInfo = new SummonInfo();
         _loc5_.readForSimple(_loc2_);
         updateForFeed(_loc5_);
         updateSummonView(MainManager.actorID);
         dispatchEvent(new SummonEvent(SummonEvent.SUMMON_BREAK,_loc5_));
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
      
      public static function contains(param1:uint) : Boolean
      {
         return _map.containsKey(param1);
      }
      
      public static function eachModel(param1:Function) : void
      {
         _map.eachValue(param1);
      }
      
      public static function forEach(param1:Function) : void
      {
         _map.forEach(param1);
      }
      
      public static function execAttack(param1:uint, param2:Point, param3:String, param4:uint, param5:uint, param6:uint = 1000) : void
      {
         var _loc7_:SummonModel = getModelForStage(param1);
         if(_loc7_)
         {
            _loc7_.attackActionActivate(param2,param3,param4,param5,SummonModel.MODE_ATTACK,param6);
         }
      }
      
      public static function execPickItem(param1:uint, param2:Point, param3:String, param4:uint, param5:uint, param6:int, param7:uint = 1000) : void
      {
         var _loc8_:SummonModel = getSummonModelByStageId(param1);
         if(_loc8_)
         {
            _loc8_.pickItemActionActivate(param2,param3,param4,param5,param6,param7);
         }
      }
      
      public static function addSummonForBorn(param1:SummonInfo) : void
      {
         if(_actorSummonInfo.selectedSummonInfo == null)
         {
            _autoCallFight = true;
         }
         _actorSummonInfo.addBornInfo(param1);
         TasksManager.dispatchActionEvent(TaskActionEvent.TASK_COLLECT,param1.summonType.toString());
      }
      
      public static function setActorSummonVisible(param1:Boolean) : void
      {
         actorSummonVisible = param1;
         MainManager.actorModel.setSummonVisible(actorSummonVisible);
      }
      
      public static function getActorSummonVisible() : Boolean
      {
         return actorSummonVisible;
      }
      
      public static function updateActorSummonVisible() : void
      {
         MainManager.actorModel.setSummonVisible(actorSummonVisible);
      }
      
      public static function learnFixSkill(param1:int, param2:int) : void
      {
         var _loc3_:SummonInfo = getSummonInfo(param1);
         var _loc4_:Array = SummonXMLInfo.getSummonConfigInfoBySummonType(_loc3_.roleID).acquiredSkills;
         SocketConnection.addCmdListener(CommandID.SUMMON_LEARN_SKILL,onSkillLearn);
         SocketConnection.send(CommandID.SUMMON_LEARN_SKILL,param1,param2,_loc4_.indexOf(param2) == -1 ? 1 : 0);
      }
      
      private static function onSkillLearn(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.SUMMON_LEARN_SKILL,onSkillLearn);
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:int = int(_loc2_.readUnsignedInt());
         var _loc5_:int = int(_loc2_.readUnsignedInt());
         if(_loc4_ > 0 && _loc5_ > 0)
         {
            ItemManager.removeItem(_loc4_,_loc5_);
         }
         var _loc6_:int = int(_loc2_.readUnsignedInt());
         var _loc7_:int = int(_loc2_.readUnsignedInt());
         var _loc8_:SummonSkillInfo = new SummonSkillInfo();
         _loc8_.skillID = _loc6_;
         _loc8_.skillLV = _loc7_;
         var _loc9_:SummonInfo = getSummonInfo(_loc3_);
         var _loc10_:Array = SummonXMLInfo.getSummonConfigInfoBySummonType(_loc9_.roleID).acquiredSkills;
         if(_loc10_.indexOf(_loc6_) == -1)
         {
            _loc9_.skillLearn.push(_loc8_);
            dispatchEvent(new SummonEvent(SummonEvent.SUMMON_FIX_SKILL_LEARN,_loc9_));
         }
         else
         {
            _loc9_.skillList = [_loc8_];
            dispatchEvent(new SummonEvent(SummonEvent.SUMMON_LEARN_ACQUIRED_SKILL,_loc9_));
         }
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
      
      public static function getSummonModelByStageId(param1:uint) : SummonModel
      {
         var _loc2_:SummonModel = null;
         if(MainManager.actorModel.fightSummonModel)
         {
            if(MainManager.actorModel.fightSummonModel.summonInfo.stageID == param1)
            {
               _loc2_ = MainManager.actorModel.fightSummonModel;
            }
         }
         else
         {
            _loc2_ = UserManager.getModel(param1) as SummonModel;
         }
         return _loc2_;
      }
      
      public static function hatchSummon(param1:int) : void
      {
         var _loc2_:int = int(SummonXMLInfo.getHatchLv(param1));
         if(_loc2_ > MainManager.actorInfo.lv)
         {
            AlertManager.showSimpleAlarm("小侠士，该物品需要" + _loc2_ + "级才能孵化哦。");
            return;
         }
         _hatchId = param1;
         var _loc3_:uint = getHatchSummonID(param1);
         if(_loc3_ != 0)
         {
            if(ItemXMLInfo.getSummonHatchLv(param1) > MainManager.actorInfo.lv)
            {
               AlertManager.showSimpleAlarm("孵化的等级不能大于玩家等级哦！");
               return;
            }
            SocketConnection.addCmdListener(CommandID.TRY_MONSTER,onSummonTryHatch);
            SocketConnection.send(CommandID.TRY_MONSTER,_loc3_,param1);
         }
         else
         {
            SocketConnection.addCmdListener(CommandID.SUMMON_HATCH,onSummonHatch);
            SocketConnection.send(CommandID.SUMMON_HATCH,_hatchId);
         }
      }
      
      private static function getHatchSummonID(param1:uint) : uint
      {
         if(ItemXMLInfo.getSummonHatchLv(param1) >= 40)
         {
            return ItemXMLInfo.getSummonID(param1);
         }
         return 0;
      }
      
      public static function onSummonTryHatch(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.TRY_MONSTER,onSummonTryHatch);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:SummonInfo = new SummonInfo();
         _loc3_.readForBorn(_loc2_);
         var _loc4_:String = SummonXMLInfo.getName(_loc3_.roleID);
         if(_loc3_.succFlg == true)
         {
            SummonManager.addSummonForBorn(_loc3_);
            ItemManager.removeItem(_hatchId,1);
            dispatchEvent(new SummonEvent(SummonEvent.SUMMON_HATCH,_loc3_));
            SearchGodManager.ed.dispatchEvent(new Event(SearchGodManager.CHANGE_EVENT));
         }
         else
         {
            AlertManager.showSimpleAlarm(_loc4_ + "孵化失败");
         }
      }
      
      private static function onSummonCall(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = _loc2_.readByte();
         var _loc4_:Boolean = _loc3_ == SummonStateType.STATE_BATTLE_FOLLOW || _loc3_ == SummonStateType.STATE_BATTLE_FOLLOW_NEED_CALL;
         if(_loc4_)
         {
            _autoCallFight = _loc3_ == SummonStateType.STATE_BATTLE_FOLLOW;
         }
         SummonManager.updateFollowInfo(param1.headInfo.userID,_loc4_);
         if(!DeffEquiptManager.isHideAllPlayer || param1.headInfo.userID == MainManager.actorID)
         {
            SummonManager.updateSummonView(param1.headInfo.userID);
         }
         SummonManager.dispatchUser(SummonEvent.SUMMON_FOLLOW,param1.headInfo.userID,_loc4_);
      }
      
      public static function onSummonHatch(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:SummonInfo = new SummonInfo();
         _loc3_.readForBorn(_loc2_);
         var _loc4_:String = SummonXMLInfo.getName(_loc3_.roleID);
         if(_loc3_.succFlg == true)
         {
            if(isSummonBagMax())
            {
               if(!isSummonStorageMax())
               {
                  TextAlert.show("小侠士你的仙兽栏已满，孵化仙兽已被放入仙兽仓库！");
               }
            }
            addSummonForBorn(_loc3_);
            if(_loc3_.deleteID != 0)
            {
               if(SummonManager.getActorSummonInfo().currentSummonInfo == null)
               {
                  SummonManager.getActorSummonInfo().changeSelected(_loc3_.uniqueID);
               }
               else if(SummonManager.getActorSummonInfo().currentSummonInfo.uniqueID == _loc3_.deleteID)
               {
                  SummonManager.getActorSummonInfo().changeSelected(_loc3_.uniqueID);
               }
               SummonManager.removeSummonByUniqueID(_loc3_.deleteID);
            }
            MainManager.actorModel.updateSummonView();
            ItemManager.removeItem(_hatchId,1);
            dispatchEvent(new SummonEvent(SummonEvent.SUMMON_HATCH,_loc3_));
         }
         else
         {
            AlertManager.showSimpleAlarm(AppLanguageDefine.NPC_DIALOG_MAP23[6] + _loc4_ + AppLanguageDefine.NPC_DIALOG_MAP23[7]);
            ItemManager.removeItem(_hatchId,1);
         }
      }
      
      public static function evolveSummon(param1:SummonInfo = null, param2:Boolean = false) : void
      {
         var itemCount:int;
         var itemId:int = 0;
         var product:MallProductInfo = null;
         var summonInfo:SummonInfo = param1;
         var isAuto:Boolean = param2;
         if(summonInfo == null)
         {
            return;
         }
         itemId = SummonXMLInfo.getNeedItem(summonInfo.roleID + 1);
         itemCount = SummonXMLInfo.getNeedItemCount(summonInfo.roleID + 1);
         if(isAuto && itemId > 0)
         {
            return;
         }
         if(ItemManager.getItemCount(itemId) < itemCount && !isAuto)
         {
            product = MallXmlInfo.getItemByID(itemId);
            if(Boolean(product) && NEED_ITEM_MALL_PAGE[itemId] != null)
            {
               AlertManager.showSimpleAlert("小侠士你的物品不足，你需要<font color=\'#ff0000\'>" + ItemXMLInfo.getName(itemId) + " * " + itemCount + "</font>才能进化，是否去商城购买？",function():void
               {
                  ModuleManager.turnAppModule("Mall","正在加载...",{
                     "firstPage":NEED_ITEM_MALL_PAGE[itemId],
                     "targetHintIconID":itemId
                  });
               });
            }
            else
            {
               AlertManager.showSimpleAlarm("小侠士你的物品不足，你需要<font color=\'#ff0000\'>" + ItemXMLInfo.getName(itemId) + " * " + itemCount + "</font>才能进化。");
            }
            return;
         }
         isSendEvolve = true;
         SocketConnection.addCmdListener(CommandID.SUMMON_EVOLVE,onSummonEvolve);
         SocketConnection.addEventListener(SocketEvent.SOCKET_ERROR,onSocketError);
         SocketConnection.send(CommandID.SUMMON_EVOLVE,summonInfo.uniqueID);
      }
      
      private static function onSocketError(param1:SocketEvent) : void
      {
         SocketConnection.removeEventListener(SocketEvent.SOCKET_ERROR,onSocketError);
         isSendEvolve = false;
      }
      
      private static function onSummonEvolve(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.SUMMON_EVOLVE,onSummonEvolve);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:uint = _loc2_.readUnsignedInt();
         var _loc5_:Array = [];
         var _loc6_:uint = _loc2_.readUnsignedInt();
         var _loc7_:uint = 0;
         while(_loc7_ < _loc6_)
         {
            _loc5_.push(new SummonSkillInfo(_loc2_));
            _loc7_++;
         }
         costLevelUpItem(_loc4_);
         SummonManager.summonEvolveUpdate(_loc3_,_loc4_,_loc5_);
         var _loc8_:SummonModel = SummonManager.getUserSummonModel(MainManager.actorID);
         if((Boolean(_loc8_)) && _loc8_.summonInfo.uniqueID == _loc3_)
         {
            SummonManager.updateSummonView(MainManager.actorID);
         }
         isSendEvolve = false;
         dispatchEvent(new SummonEvent(SummonEvent.SUMMON_EVOLVE,_loc3_));
         doEvolve();
      }
      
      private static function costLevelUpItem(param1:int) : void
      {
         var _loc2_:int = SummonXMLInfo.getNeedItem(param1);
         var _loc3_:int = SummonXMLInfo.getNeedItemCount(param1);
         if(_loc2_ != 0 && _loc3_ != 0)
         {
            ItemManager.removeItem(_loc2_,_loc3_);
         }
      }
      
      public static function enchantSummon(param1:int, param2:int = 0) : void
      {
         SocketConnection.addCmdListener(CommandID.SUMMON_ENCHANT,onSummonEnchanted);
         SocketConnection.send(CommandID.SUMMON_ENCHANT,param1,param2);
      }
      
      private static function onSummonEnchanted(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:* = int(_loc2_.readUnsignedInt());
         while(_loc3_ > 0)
         {
            _loc3_--;
            ItemManager.removeItem(_loc2_.readUnsignedInt(),_loc2_.readUnsignedInt());
         }
         var _loc4_:int = int(_loc2_.readUnsignedInt());
         var _loc5_:SummonInfo = new SummonInfo();
         _loc5_.readForBorn(_loc2_);
         if(isSummonBagMax())
         {
            if(!isSummonStorageMax())
            {
               TextAlert.show("小侠士你的仙兽栏已满，孵化仙兽已被放入仙兽仓库！");
            }
         }
         addSummonForBorn(_loc5_);
         if(_loc5_.deleteID != 0 || _loc4_ != 0)
         {
            _loc4_ = _loc4_ > 0 ? _loc4_ : int(_loc5_.deleteID);
            removeSummonByUniqueID(_loc4_);
         }
         MainManager.actorModel.updateSummonView();
         dispatchEvent(new SummonEvent(SummonEvent.SUMMON_ENCHANTED,_loc5_));
      }
      
      public static function getCanHatchID() : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Boolean = false;
         var _loc1_:Array = SummonXMLInfo.getHatchItems();
         _loc1_.sort(Array.NUMERIC);
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = int(SummonXMLInfo.getHatchLv(_loc2_));
            _loc4_ = int(MainManager.actorInfo.lv);
            _loc5_ = int(ItemManager.getItemCount(_loc2_));
            _loc6_ = int(SummonXMLInfo.getHatchSummon(_loc2_));
            _loc7_ = SummonManager.getActorSummonInfo().isHaveSummonByType(_loc6_);
            if(_loc5_ > 0 && _loc4_ >= _loc3_ && checkNeedMonster(_loc2_) && !_loc7_)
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
         var _loc2_:Array = SummonXMLInfo.getHatchItemArr(param1);
         if(_loc2_ == null || _loc2_.length == 0)
         {
            return 0;
         }
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = int(_loc2_[_loc4_]);
            _loc6_ = int(SummonXMLInfo.getHatchLv(_loc5_));
            _loc7_ = int(ItemManager.getItemCount(_loc5_));
            if(_loc7_ > 0 && checkNeedMonster(_loc5_))
            {
               return _loc5_;
            }
            _loc4_++;
         }
         return 0;
      }
      
      private static function checkNeedMonster(param1:uint) : Boolean
      {
         var _loc2_:int = SummonXMLInfo.getHatchNeedMonster(param1);
         if(_loc2_ <= 0)
         {
            return true;
         }
         return SummonManager.getActorSummonInfo().isHaveSummonByType(_loc2_);
      }
      
      public static function checkHasHatched(param1:uint) : Boolean
      {
         var _loc5_:SummonInfo = null;
         var _loc2_:uint = SummonXMLInfo.getHatchSummon(param1);
         var _loc3_:Array = _actorSummonInfo.summonList;
         var _loc4_:uint = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc4_] as SummonInfo;
            if(uint(_loc5_.roleID / 10) == uint(_loc2_ / 10))
            {
               return true;
            }
            _loc4_++;
         }
         return false;
      }
      
      public static function getBornSummonInfo() : void
      {
         SummonManager.addEventListener(SummonEvent.SUMMON_BORN,onSummonBorn);
      }
      
      public static function onSummonBorn(param1:SummonEvent) : void
      {
         SummonManager.removeEventListener(SummonEvent.SUMMON_BORN,onSummonBorn);
         _isContinueCatch = true;
         SummonManager.addEventListener(SummonEvent.SUMMON_CANNOT_CATCH,cannotCatch);
         _data = param1.data;
      }
      
      public static function cannotCatch(param1:SummonEvent) : void
      {
         _isContinueCatch = false;
         SummonManager.removeEventListener(SummonEvent.SUMMON_CANNOT_CATCH,cannotCatch);
      }
      
      public static function catchSummmon(param1:uint) : void
      {
         if(!_isContinueCatch)
         {
            TextAlert.show("太可惜了，仙兽已经跑掉啦！小侠士再接再厉！");
            _catchtable = false;
            return;
         }
         _catchID = param1;
         SocketConnection.addCmdListener(CommandID.SUMMON_BORNINFO,onSummonCatchUse);
         SocketConnection.send(CommandID.SUMMON_BORNINFO,param1,_data.one,_data.two);
      }
      
      public static function onSummonCatchUse(param1:SocketEvent) : void
      {
         var _loc6_:int = 0;
         SocketConnection.removeCmdListener(CommandID.SUMMON_BORNINFO,onSummonCatchUse);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:SummonInfo = new SummonInfo();
         _loc3_.readForBorn(_loc2_);
         var _loc4_:String = SummonXMLInfo.getName(_loc3_.roleID);
         var _loc5_:uint = MainManager.roleType;
         if(_loc5_ > 4)
         {
            _loc6_ = int(String(_loc5_ + 5) + "0101");
         }
         else
         {
            _loc6_ = int(String(MainManager.roleType + 4) + "0101");
         }
         MainManager.actorModel.execAction(new BaseAction(ActionXMLInfo.getInfo(_loc6_),false));
         if(_loc3_.succFlg == true)
         {
            addSummonForBorn(_loc3_);
            if(_loc3_.deleteID != 0)
            {
               if(SummonManager.getActorSummonInfo().currentSummonInfo == null)
               {
                  SummonManager.getActorSummonInfo().changeSelected(_loc3_.uniqueID);
               }
               else if(SummonManager.getActorSummonInfo().currentSummonInfo.uniqueID == _loc3_.deleteID)
               {
                  SummonManager.getActorSummonInfo().changeSelected(_loc3_.uniqueID);
               }
               SummonManager.removeSummonByUniqueID(_loc3_.deleteID);
            }
            MainManager.actorModel.updateSummonView();
            TextAlert.show("恭喜你，" + _loc4_ + "捕获成功。");
            ItemManager.removeItem(_catchID,1);
            catchtable = false;
            dispatchEvent(new SummonEvent(SummonEvent.SUMMON_CATCH_COMPLETE,_loc3_));
            return;
         }
         dispatchEvent(new SummonEvent(SummonEvent.SUMMON_CATCH_FAILED,null));
         TextAlert.show(AppLanguageDefine.NPC_DIALOG_MAP23[6] + _loc4_ + AppLanguageDefine.NPC_DIALOG_MAP23[8]);
         ItemManager.removeItem(_catchID,1);
      }
      
      public static function get catchtable() : Boolean
      {
         return _catchtable;
      }
      
      public static function set catchtable(param1:Boolean) : void
      {
         _catchtable = param1;
      }
      
      public static function checkHasSummon(param1:uint) : Boolean
      {
         var _loc4_:SummonInfo = null;
         var _loc2_:Array = _actorSummonInfo.summonList;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc3_] as SummonInfo;
            if(uint(_loc4_.roleID / 10) == uint(param1 / 10))
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public static function isSuperSummon(param1:int) : Boolean
      {
         return param1 % 10 >= 5;
      }
      
      public static function hasFollowSummon() : Boolean
      {
         return getActorSummonInfo().currentSummonInfo != null;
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
      
      public static function getQualitySummon(param1:int, param2:int) : SummonInfo
      {
         var _loc4_:SummonInfo = null;
         var _loc3_:Array = getActorSummonInfo().summonList;
         for each(_loc4_ in _loc3_)
         {
            if(_loc4_.roleID == param1 && _loc4_.quality == param2)
            {
               return _loc4_;
            }
         }
         return null;
      }
      
      public static function freeSummon(param1:uint, param2:int = 0) : void
      {
         SocketConnection.removeCmdListener(CommandID.SUMMON_FREE,onSummonFreed);
         SocketConnection.addCmdListener(CommandID.SUMMON_FREE,onSummonFreed);
         SocketConnection.send(CommandID.SUMMON_FREE,param1,param2);
      }
      
      private static function onSummonFreed(param1:SocketEvent) : void
      {
         var _loc6_:SummonInfo = null;
         var _loc8_:SummonInfo = null;
         SocketConnection.removeCmdListener(CommandID.SUMMON_FREE,onSummonFreed);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:uint = uint(_loc2_.readInt());
         var _loc5_:Array = getActorSummonInfo().summonList;
         var _loc7_:int = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc8_ = _loc5_[_loc7_] as SummonInfo;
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
      
      public static function summonStorage(param1:uint, param2:uint) : void
      {
         if(checkMax(param2))
         {
            SocketConnection.removeCmdListener(CommandID.SUMMON_STORAGE,onSummonStorage);
            SocketConnection.addCmdListener(CommandID.SUMMON_STORAGE,onSummonStorage);
            SocketConnection.send(CommandID.SUMMON_STORAGE,param1,param2);
         }
      }
      
      private static function checkMax(param1:uint) : Boolean
      {
         if(param1 == 1)
         {
            if(isSummonStorageMax())
            {
               AlertManager.showSimpleAlarm("小侠士，你的仓库不能再放入更多的仙兽了！");
               return false;
            }
         }
         else if(isSummonBagMax())
         {
            AlertManager.showSimpleAlarm("小侠士，你的仙兽背包不能再放入更多的仙兽了！");
            return false;
         }
         return true;
      }
      
      private static function onSummonStorage(param1:SocketEvent) : void
      {
         var _loc5_:SummonInfo = null;
         SocketConnection.removeCmdListener(CommandID.SUMMON_STORAGE,onSummonStorage);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:uint = _loc2_.readUnsignedInt();
         for each(_loc5_ in _actorSummonInfo.summonList)
         {
            if(_loc5_.uniqueID == _loc3_)
            {
               _loc5_.state = _loc4_;
               if(_loc4_ == SummonStateType.STATE_BAG)
               {
                  TextAlert.show("一只仙兽已经放入仙兽栏！");
               }
               else if(_loc4_ == SummonStateType.STATE_STORAGE)
               {
                  TextAlert.show("一只仙兽已经放入仓库！");
               }
               dispatchEvent(new SummonEvent(SummonEvent.SUMMON_STORAGE,_loc5_));
               break;
            }
         }
      }
      
      public static function getSummonBornGrow(param1:SummonInfo) : int
      {
         return param1.genesAtk + param1.genesHp;
      }
      
      public static function getBaseGrow(param1:SummonInfo) : int
      {
         var _loc3_:uint = 0;
         var _loc4_:Number = NaN;
         var _loc2_:uint = SummonXMLInfo.getBaseGrow(param1.roleID);
         if(param1.isTurnBack)
         {
            _loc3_ = SummonXMLInfo.getGradation(param1.roleID);
            if(SummonXMLInfo.isEnchantedSummon(param1.roleID))
            {
               _loc3_ += 5;
            }
            _loc4_ = Number(TURN_BACK_FACTOR[_loc3_ - 1]);
            _loc2_ *= _loc4_;
         }
         return _loc2_;
      }
      
      public static function getAllGrow(param1:SummonInfo) : int
      {
         return getSummonBornGrow(param1);
      }
      
      public static function get expandPage() : int
      {
         return ActivityExchangeTimesManager.getTimes(EXPAND_BAG_EXCHANGE_ID) + ActivityExchangeTimesManager.getTimes(2975) + (MainManager.actorInfo.isTurnBack ? 1 : 0);
      }
      
      public static function isSummonBagMax() : Boolean
      {
         return _actorSummonInfo.summonBagList.length >= (1 + expandPage) * MAX_BAG_SUMMON;
      }
      
      public static function isSummonStorageMax() : Boolean
      {
         return _actorSummonInfo.summonStorageList.length >= MAX_STORAGE_SUMMON;
      }
      
      public static function hasSummonType(param1:int) : Boolean
      {
         var _loc6_:int = 0;
         var _loc2_:int = int(SummonXMLInfo.getSummonType(param1));
         var _loc3_:Array = getActorSummonInfo().summonList;
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = int(SummonXMLInfo.getSummonType(_loc3_[_loc5_].roleID));
            if(_loc6_ == _loc2_)
            {
               return true;
            }
            _loc5_++;
         }
         return false;
      }
      
      public static function getClosetyFlagCount(param1:SummonInfo) : uint
      {
         var _loc4_:Array = null;
         if(!param1.isTurnBack)
         {
            _loc4_ = CLOSETY_STEP_ARR[0];
         }
         else
         {
            _loc4_ = CLOSETY_STEP_ARR[1];
         }
         var _loc2_:uint = _loc4_.length;
         var _loc3_:* = int(_loc2_ - 1);
         while(_loc3_ >= 0)
         {
            if(_loc4_[_loc3_] <= param1.closety)
            {
               return _loc3_;
            }
            _loc3_--;
         }
         return 0;
      }
      
      public static function getMaxGrowth(param1:SummonInfo) : uint
      {
         if(SummonXMLInfo.getAttrType(param1.roleID) <= 1)
         {
            return MIDDLE_MAX_GROW[param1.quality - 1];
         }
         return ATK_DEF_MAX_GROW[param1.quality - 1];
      }
      
      public static function isFullGrow(param1:SummonInfo) : Boolean
      {
         if(getMaxGrowth(param1) == getSummonBornGrow(param1) && param1.quality == 4)
         {
            return true;
         }
         return false;
      }
      
      public static function isFullLv(param1:SummonInfo) : Boolean
      {
         if(param1.isTurnBack)
         {
            if(param1.lv < Constant.TURN_BACK_MAX_LEVEL)
            {
               return false;
            }
            return true;
         }
         if(param1.lv < Constant.ROLE_MAX_LEVEL)
         {
            return false;
         }
         return true;
      }
      
      public static function getMinGrowth(param1:SummonInfo) : uint
      {
         if(SummonXMLInfo.getAttrType(param1.roleID) <= 1)
         {
            return MIDDLE_MIN_GROW[param1.quality - 1];
         }
         return ATK_DEF_MIN_GROW[param1.quality - 1];
      }
      
      public static function getEatSummonGrow(param1:SummonInfo, param2:SummonInfo) : uint
      {
         var _loc3_:uint = uint(EAT_SUMMON_GROW[param2.gradation - 1]);
         if(SummonXMLInfo.getClassID(param1.roleID) == SummonXMLInfo.getClassID(param2.roleID))
         {
            return _loc3_ * 2;
         }
         return _loc3_;
      }
      
      public static function isCanBreak(param1:SummonInfo) : Boolean
      {
         var _loc2_:uint = uint(getAllGrow(param1));
         var _loc3_:uint = getMaxGrowth(param1);
         if(_loc2_ != 0 && _loc2_ >= _loc3_ && param1.quality < SummonStateType.PERFECT_QUALITY)
         {
            return true;
         }
         return false;
      }
      
      public static function isSummCanChange(param1:SummonInfo) : Boolean
      {
         var _loc2_:SummonInfo = SummonManager.getActorSummonInfo().currentSummonInfo;
         if(_loc2_ != null && param1.uniqueID == _loc2_.uniqueID)
         {
            AlertManager.showSimpleAlarm("小侠士，该" + SummonXMLInfo.getName(param1.roleID) + "正在出战中，不能选择哦！");
            param1 = null;
            return false;
         }
         _loc2_ = SummonManager.getActorSummonInfo().selectedSummonInfo;
         if(_loc2_ != null && param1.uniqueID == _loc2_.uniqueID)
         {
            AlertManager.showSimpleAlarm("小侠士，该" + SummonXMLInfo.getName(param1.roleID) + "在待出战状态，不能选择哦！");
            param1 = null;
            return false;
         }
         if(Boolean(param1) && param1.state == SummonStateType.STATE_ON_HOOK)
         {
            AlertManager.showSimpleAlarm("小侠士，该" + SummonXMLInfo.getName(param1.roleID) + "正在修炼中，不能选择哦！");
            param1 = null;
            return false;
         }
         return true;
      }
      
      public static function getAllSummonInfos() : Array
      {
         var _loc5_:int = 0;
         var _loc6_:SummonInfo = null;
         var _loc1_:Array = SummonXMLInfo.getAllSummonTypeArr();
         var _loc2_:int = int(_loc1_.length);
         var _loc3_:Array = [];
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = int(_loc1_[_loc4_]);
            if(getActorSummonInfo().isHaveSummonByType(_loc5_))
            {
               _loc6_ = getActorSummonInfo().getSummonInfoBySummonType(_loc5_);
               if((Boolean(_loc6_)) && (_loc6_.roleID < 8000 || _loc6_.roleID > 8500))
               {
                  _loc3_.push(_loc6_);
               }
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public static function getEquipSummonInfos(param1:Boolean) : Array
      {
         var _loc4_:SummonInfo = null;
         var _loc2_:Array = [];
         var _loc3_:Array = getActorSummonInfo().summonList;
         for each(_loc4_ in _loc3_)
         {
            if(SummonXMLInfo.isEquipSummon(_loc4_.roleID))
            {
               if(param1)
               {
                  _loc2_.push(_loc4_);
               }
               else if(_loc4_.state != SummonStateType.STATE_STORAGE && _loc4_.state != SummonStateType.STATE_HELP)
               {
                  _loc2_.push(_loc4_);
               }
            }
         }
         return _loc2_;
      }
      
      public static function upgradeSkill(param1:SummonInfo, param2:int, param3:int) : void
      {
         SocketConnection.send(CommandID.SUMMON_UPGRDE_SKILL,param3,param1.uniqueID,param2);
      }
      
      private static function responseUpgradeSkill(param1:SocketEvent) : void
      {
         var _loc14_:Array = null;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc17_:SummonSkillInfo = null;
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:int = int(_loc2_.readUnsignedInt());
         var _loc5_:int = int(_loc2_.readUnsignedInt());
         var _loc6_:int = int(_loc2_.readUnsignedInt());
         var _loc7_:int = int(_loc2_.readUnsignedInt());
         if(_loc6_ > 0 && _loc7_ > 0)
         {
            ItemManager.addItem(_loc6_,_loc7_);
            AlertManager.showSimpleAlarm("仙兽后天技能大改版，老技能下架，小侠士当前可获得" + ItemXMLInfo.getName(_loc6_) + "*" + _loc7_ + " 用于学习全新技能~！");
         }
         var _loc8_:int = int(_loc2_.readUnsignedInt());
         var _loc9_:int = int(_loc2_.readUnsignedInt());
         var _loc10_:int = int(_loc2_.readUnsignedInt());
         ItemManager.removeItem(1,_loc10_);
         var _loc11_:int = int(_loc2_.readUnsignedInt());
         var _loc12_:int = int(_loc2_.readUnsignedInt());
         if(_loc11_ > 0 && _loc12_ > 0)
         {
            ItemManager.removeItem(_loc11_,_loc12_);
         }
         var _loc13_:SummonInfo = getActorSummonInfo().getSummonInfoByUniqId(_loc4_);
         if(_loc13_)
         {
            _loc14_ = _loc13_.skillList;
            _loc15_ = 0;
            while(_loc15_ < _loc14_.length)
            {
               _loc17_ = _loc14_[_loc15_];
               if(_loc17_.skillID == _loc5_)
               {
                  if(_loc3_ == 0)
                  {
                     _loc14_.splice(_loc15_,1);
                  }
                  else
                  {
                     _loc17_.skillLV = _loc9_;
                  }
                  break;
               }
               _loc15_++;
            }
            _loc16_ = _loc8_ == 0 ? -1 : (_loc8_ == 1 ? 0 : 1);
            dispatchEvent(new SummonEvent(SummonEvent.SUMMON_UPGRADE_SKILL,{
               "isDelete":_loc3_ == 0,
               "upgradeLevel":_loc16_
            }));
         }
      }
      
      public static function getSummonAttInfo(param1:Vector.<SingleEquipInfo>) : Object
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:SingleEquipInfo = null;
         var _loc11_:ItemNorInfo = null;
         var _loc12_:Object = null;
         var _loc13_:String = null;
         var _loc14_:Array = null;
         var _loc2_:Object = {
            "hp":0,
            "atk":0,
            "mp":0,
            "def":0,
            "hit":0,
            "dodge":0,
            "crit":0
         };
         if(param1 == null || param1.length == 0)
         {
            return _loc2_;
         }
         for each(_loc10_ in param1)
         {
            _loc11_ = ItemXMLInfo.getItemInfo(_loc10_.itemID);
            if(_loc10_)
            {
               _loc12_ = ItemManager.getJewelrysProp(_loc10_);
               _loc3_ = _loc3_ + int(_loc11_.hpAdtion) + _loc12_.hp;
               _loc5_ = _loc5_ + int(_loc11_.mpAdtion) + _loc12_.mp;
               _loc6_ = _loc6_ + int(_loc11_.def) + _loc12_.def;
               _loc7_ = _loc7_ + int(_loc11_.hit) + _loc12_.hit;
               _loc8_ = _loc8_ + int(_loc11_.dodge) + _loc12_.dodge;
               _loc9_ = _loc9_ + int(_loc11_.crit) + _loc12_.crit;
               _loc13_ = _loc11_.atk;
               if((Boolean(_loc13_)) && _loc13_ != "0 0")
               {
                  _loc14_ = _loc13_.split(" ");
                  _loc4_ = _loc4_ + uint(_loc14_[1]) + _loc12_.atk;
               }
            }
         }
         _loc2_.hp = _loc3_;
         _loc2_.atk = _loc4_;
         _loc2_.def = _loc6_;
         _loc2_.mp = _loc5_;
         _loc2_.hit = _loc7_;
         _loc2_.dodge = _loc8_;
         _loc2_.crit = _loc9_;
         return _loc2_;
      }
      
      public static function callSummonFight() : void
      {
         var _loc1_:KeyInfo = null;
         if(getActorSummonInfo().currentSummonInfo)
         {
            if(autoCallFight == false && callSummonCount == 0)
            {
               _loc1_ = new KeyInfo();
               _loc1_.dataID = CALL_SUMMON_SKILL_ID;
               _loc1_.lv = 1;
               KeySkillProcess.exec(MainManager.actorModel,_loc1_);
            }
         }
      }
      
      private static function onCallSummonSkill(param1:SkillEvent) : void
      {
         if(Boolean(param1.skillID == CALL_SUMMON_SKILL_ID) && Boolean(param1.model) && param1.model.info.userID == MainManager.actorID)
         {
            ++callSummonCount;
         }
      }
   }
}

