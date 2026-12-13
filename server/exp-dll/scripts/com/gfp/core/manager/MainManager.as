package com.gfp.core.manager
{
   import com.gfp.core.Constant;
   import com.gfp.core.controller.FocusKeyController;
   import com.gfp.core.controller.KeyController;
   import com.gfp.core.controller.MouseController;
   import com.gfp.core.controller.ToolBarQuickKey;
   import com.gfp.core.info.ActivityInfo;
   import com.gfp.core.info.ActorInfo;
   import com.gfp.core.info.LoginInfo;
   import com.gfp.core.info.StageRecordInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.info.VipInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.model.ActorModel;
   import com.gfp.core.ui.alert.TextAlert;
   import com.gfp.core.utils.Logger;
   import com.gfp.core.utils.TextFormatUtil;
   import com.gfp.core.utils.TimeUtil;
   import com.gfp.core.utils.UserAttributeUtil;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import flash.utils.IDataInput;
   import flash.utils.getTimer;
   
   public class MainManager
   {
      
      private static var _isMember:Boolean;
      
      private static var _actorInfo:ActorInfo;
      
      private static var _actorModel:ActorModel;
      
      private static var _stageRecordInfo:StageRecordInfo;
      
      private static var _towerLog:uint;
      
      public static var actorID:uint;
      
      public static var actorPass:String;
      
      public static var actorSpeed:Number;
      
      public static var serverID:uint;
      
      public static var loginInfo:LoginInfo;
      
      private static var _lastLoginTime:uint;
      
      private static var _lastLoginTimeUnChange:uint;
      
      public static var mimiCreateTime:uint;
      
      private static var _olToday:uint;
      
      private static var _olTime:uint;
      
      private static var _prevSyncTime:int;
      
      public static var rechargeType:uint;
      
      public static var battleTimeLimit:uint;
      
      public static var thisLoginOLTime:int;
      
      public static var doubleExpTimeLeft:int;
      
      public static var doubleExpTimeTotal:int;
      
      public static var doubleExpTimeTakenFlag:Boolean;
      
      public static var loginTimeInSecond:uint;
      
      public static var leaderID:uint;
      
      public static var onLineAwardMax:uint;
      
      public static var onlineAwaedCurrent:uint;
      
      public static var lastSendHornTime:uint;
      
      public static var lastSendNoticeTime:uint;
      
      public static var clientType:int;
      
      private static var _preMapId:int;
      
      public static var netDely:int;
      
      private static var _lastProperty:Object;
      
      private static var _dispatch:EventDispatcher;
      
      public static const CHANNEL:uint = 0;
      
      public static const timeRate:int = 33;
      
      public static const frameRate:Number = 30;
      
      public static const frameRateMax:Number = 60;
      
      public static const DefSpeed:Number = 100;
      
      public static var collectingMaterialID:int = -1;
      
      public static var isDragonFirstLogin:Boolean = false;
      
      public static var isFirstLogin:Boolean = false;
      
      public static var isCloseOprate:Boolean = false;
      
      public static var targetNpcId:int = 0;
      
      public static var targetTollgateId:int = 0;
      
      private static var _pveTollgateId:int = 0;
      
      private static var _preMapIdVect:Vector.<int> = new Vector.<int>();
      
      public function MainManager()
      {
         super();
      }
      
      public static function get olToday() : int
      {
         return _olToday + (getTimer() - _prevSyncTime) * 0.001;
      }
      
      public static function set olToday(param1:int) : void
      {
         _olToday = param1;
         _prevSyncTime = getTimer();
      }
      
      public static function get preMapId() : int
      {
         if(_preMapIdVect.length > 2)
         {
            return _preMapIdVect[_preMapIdVect.length - 2];
         }
         return 0;
      }
      
      public static function set preMapId(param1:int) : void
      {
         if(_preMapIdVect.length > 10)
         {
            _preMapIdVect.pop();
         }
         _preMapIdVect.push(param1);
      }
      
      public static function setup(param1:uint, param2:Object) : void
      {
         actorID = param1;
         _dispatch = new EventDispatcher();
         loginTimeInSecond = (param2 as ByteArray).readUnsignedInt();
         TimeUtil.setup(loginTimeInSecond);
         TimeIntervalManager.init(loginTimeInSecond);
         var _loc3_:Date = new Date();
         _loc3_.setTime(TimeIntervalManager.calculateServer() * 1000);
         Logger.debug(null,_loc3_.toLocaleString());
         _actorInfo = UserInfoManager.creatInfo(param1,true) as ActorInfo;
         UserInfo.setForLoginInfo(_actorInfo,param2 as IDataInput);
         if(TasksManager.isCompleted(1333))
         {
            _actorInfo.isCanChangeCloth = true;
         }
         _stageRecordInfo = new StageRecordInfo(param2 as IDataInput);
         SummonManager.readActorSummonForLogin(param2 as IDataInput);
         HeroSoulManager.requestForLogin();
         if(MainManager.loginInfo.vipInfo)
         {
            VipInfo.updateForUserInfo(_actorInfo,MainManager.loginInfo.vipInfo);
         }
         UserInfo.setupSubCareerInfo(_actorInfo,param2 as IDataInput);
         MailManager.loadMailList();
         MaxGetItem.loadItemList();
         CardManager.instance.requestCardData();
         if(_actorInfo.isMySelfInfo())
         {
            _actorInfo.propChangeBackCallFunc = propChageHandler;
         }
      }
      
      private static function propChageHandler(... rest) : void
      {
         var _loc5_:Array = null;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:Number = NaN;
         var _loc2_:UserInfo = rest[0] as UserInfo;
         var _loc3_:Object = {};
         _loc3_.hp = String(_loc2_.hp);
         _loc3_.atk = UserAttributeUtil.getAtk(_loc2_);
         _loc3_.def = UserAttributeUtil.getDef(_loc2_);
         _loc3_.satk = UserAttributeUtil.getSuperAtk(_loc2_);
         var _loc4_:Array = [["hp","生命"],["atk","攻击"],["def","防御"],["satk","致命一击"]];
         if(!_lastProperty)
         {
            _lastProperty = _loc3_;
            return;
         }
         for each(_loc5_ in _loc4_)
         {
            _loc7_ = _loc5_[0];
            _loc6_ = _loc5_[1];
            _loc9_ = _loc3_[_loc7_] - _lastProperty[_loc7_];
            if(_loc9_ != 0)
            {
               if(_loc9_ > 0)
               {
                  _loc8_ = TextFormatUtil.getColorText("+" + _loc9_,65280);
               }
               else if(_loc9_ < 0)
               {
                  _loc8_ = TextFormatUtil.getColorText("" + _loc9_,16711680);
               }
               TextAlert.show(_loc6_ + " " + _lastProperty[_loc7_] + " " + _loc8_);
            }
         }
         _lastProperty = _loc3_;
      }
      
      public static function creatActor() : void
      {
         _actorModel = new ActorModel(_actorInfo);
      }
      
      public static function deleteActor() : void
      {
         _actorModel.destroy();
      }
      
      public static function get isMember() : Boolean
      {
         return _isMember;
      }
      
      public static function get vipLevel() : uint
      {
         return _actorInfo.vipLevel;
      }
      
      public static function get vipExp() : uint
      {
         return _actorInfo.vipExp;
      }
      
      public static function get actorInfo() : ActorInfo
      {
         return _actorInfo;
      }
      
      public static function get actorActivityInfo() : ActivityInfo
      {
         return ActivityInfo.instance;
      }
      
      public static function get roleType() : uint
      {
         return _actorInfo.roleType;
      }
      
      public static function get actorModel() : ActorModel
      {
         return _actorModel;
      }
      
      public static function set actorModel(param1:ActorModel) : void
      {
         _actorModel = param1;
      }
      
      public static function get stageRecordInfo() : StageRecordInfo
      {
         return _stageRecordInfo;
      }
      
      public static function get towerInfo() : uint
      {
         return _actorInfo.towerInfo;
      }
      
      public static function get isLeader() : Boolean
      {
         return actorID == leaderID;
      }
      
      public static function openOperate() : void
      {
         isCloseOprate = false;
         LayerManager.openMouseEvent();
         FocusManager.setDefaultFocus();
         if(!MapManager.isFightMap)
         {
            MouseController.instance.init();
         }
         KeyController.instance.init();
         FocusKeyController.instance.init();
         ToolBarQuickKey.setup();
         _dispatch.dispatchEvent(new Event(Event.OPEN));
      }
      
      public static function closeOperate(param1:Boolean = false, param2:Boolean = true, param3:Boolean = true) : void
      {
         isCloseOprate = true;
         LayerManager.closeMouseEvent(param1,param2);
         MouseController.instance.clear();
         if(param3)
         {
            KeyController.instance.clear();
            FocusKeyController.instance.clear();
         }
         ToolBarQuickKey.unsetup();
         _dispatch.dispatchEvent(new Event(Event.CLOSE));
      }
      
      public static function addEventListener(param1:String, param2:Function) : void
      {
         _dispatch.addEventListener(param1,param2);
      }
      
      public static function removeEventListener(param1:String, param2:Function) : void
      {
         _dispatch.removeEventListener(param1,param2);
      }
      
      public static function setLoginInfo(param1:Object) : void
      {
         serverID = param1["serverID"];
         var _loc2_:String = param1["account"];
         var _loc3_:String = param1["ip"];
         var _loc4_:int = int(param1["port"]);
         var _loc5_:int = int(param1["userId"]);
         var _loc6_:String = param1["pwd"];
         var _loc7_:ByteArray = param1["session"];
         var _loc8_:Array = param1["friendsArr"];
         var _loc9_:Array = param1["blackArr"];
         var _loc10_:uint = uint(param1["creatTime"]);
         var _loc11_:Vector.<SingleEquipInfo> = getClothVec(param1["clothsArr"]);
         var _loc12_:Vector.<SingleEquipInfo> = getClothVec(param1["fashionArr"]);
         var _loc13_:Boolean = Boolean(param1["isSaveAccountInfo"]);
         var _loc14_:Object = param1["vipInfo"];
         var _loc15_:int = int(param1["lineType"]);
         var _loc16_:int = int(param1["maxOnlineID"]);
         var _loc17_:int = int(param1["fromGameId"]);
         var _loc18_:String = param1["tad"];
         _loc18_ = _loc18_ == null ? "" : _loc18_;
         loginInfo = new LoginInfo(_loc3_,_loc4_,_loc5_,_loc6_,_loc7_,_loc8_,_loc9_,_loc10_,_loc11_,_loc12_,_loc13_,_loc14_,_loc15_,_loc16_,_loc17_,_loc18_,_loc2_);
         loginInfo.setForUnusuallyLoginInfo(param1);
      }
      
      private static function getClothVec(param1:Array) : Vector.<SingleEquipInfo>
      {
         var _loc4_:Object = null;
         var _loc5_:SingleEquipInfo = null;
         var _loc2_:Array = new Array();
         var _loc3_:Vector.<SingleEquipInfo> = new Vector.<SingleEquipInfo>();
         for each(_loc4_ in param1)
         {
            _loc5_ = new SingleEquipInfo();
            _loc5_.itemID = _loc4_["itemID"];
            _loc5_.leftTime = _loc4_["leftTime"];
            _loc5_.type = _loc4_["type"];
            _loc5_.gotTimeInSecond = _loc4_["gotTimeInSecond"];
            _loc5_.endTimeInSecond = _loc4_["endTimeInSecond"];
            _loc5_.isEquiped = _loc4_["isEquiped"];
            _loc5_.duration = _loc4_["duration"];
            _loc5_.strengthenLV = _loc4_["strengthenLV"];
            _loc5_.level = _loc4_["level"];
            _loc5_.qualityLevel = _loc4_["qualityLevel"];
            _loc5_.part = _loc4_["part"];
            _loc3_.push(_loc5_);
         }
         return _loc3_;
      }
      
      public static function get pveTollgateId() : int
      {
         if(MapManager.currentMap.info.mapType == MapType.PVE)
         {
            return _pveTollgateId;
         }
         return 0;
      }
      
      public static function get tollgateId() : int
      {
         return _pveTollgateId;
      }
      
      public static function set pveTollgateId(param1:int) : void
      {
         _pveTollgateId = param1;
      }
      
      public static function isLvFull() : Boolean
      {
         return actorInfo.lv >= activedMaxLevel();
      }
      
      public static function activedMaxLevel() : int
      {
         var _loc1_:int = int(ActivityExchangeTimesManager.getTimes(9991));
         _loc1_ = int(ActivityExchangeTimesManager.getTimes(5220));
         if(_loc1_ > Constant.TURN_BACK_MAX_LEVEL)
         {
            return _loc1_;
         }
         return actorInfo.isTurnBack ? int(Constant.TURN_BACK_MAX_LEVEL) : int(Constant.ROLE_MAX_LEVEL);
      }
      
      public static function openedMaxLevel(param1:Boolean = true, param2:Boolean = false) : int
      {
         if(param1)
         {
            return actorInfo.isTurnBack ? 120 : int(Constant.ROLE_MAX_LEVEL);
         }
         return param2 ? 120 : int(Constant.ROLE_MAX_LEVEL);
      }
      
      public static function setOperateDisable(param1:Boolean) : void
      {
         FunctionManager.disabledActivityPanel = param1;
         FunctionManager.disabledDemonreCorded = param1;
         FunctionManager.disabledFightTeam = param1;
         FunctionManager.disabledMap = param1;
         FunctionManager.disabledMiniHome = param1;
         FunctionManager.disabledMsg = param1;
         FunctionManager.disabledNewspaper = param1;
         FunctionManager.disabledPickItem = param1;
         FunctionManager.disabledTask = param1;
         FunctionManager.disabledTransfiguration = param1;
         FunctionManager.disabledStorehouse = param1;
         FunctionManager.disabledPvp = param1;
         FunctionManager.disabledTradeHouse = param1;
         FunctionManager.disabledPointTran = param1;
         FunctionManager.disabledChange = param1;
         FunctionManager.disabledRide = param1;
         FunctionManager.disabledMail = param1;
         FunctionManager.disabledGuaranteeTrade = param1;
         FunctionManager.disableWulingFengYun = param1;
         FunctionManager.disableNewNo1InTheWorld = param1;
      }
      
      public static function get lastLoginTime() : uint
      {
         return _lastLoginTime;
      }
      
      public static function set lastLoginTime(param1:uint) : void
      {
         _lastLoginTime = param1;
      }
      
      public static function get lastLoginTimeUnChange() : uint
      {
         return _lastLoginTimeUnChange;
      }
      
      public static function set lastLoginTimeUnChange(param1:uint) : void
      {
         _lastLoginTimeUnChange = param1;
      }
      
      public static function isNewUser() : Boolean
      {
         if(actorInfo.lv < 45 && !actorInfo.isTurnBack)
         {
            return true;
         }
         return false;
      }
      
      public static function get olTime() : uint
      {
         return _olTime;
      }
      
      public static function set olTime(param1:uint) : void
      {
         _olTime = param1;
      }
   }
}

