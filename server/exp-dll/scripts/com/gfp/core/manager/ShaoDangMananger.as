package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.info.ShaoDangAwardInfo;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.utils.TimeUtil;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.TimerEvent;
   import flash.net.SharedObject;
   import flash.net.registerClassAlias;
   import flash.system.ApplicationDomain;
   import flash.utils.ByteArray;
   import flash.utils.Timer;
   import org.taomee.net.SocketEvent;
   import org.taomee.utils.Utils;
   
   public class ShaoDangMananger extends EventDispatcher
   {
      
      private static var _instance:ShaoDangMananger;
      
      public static var shaoDangBeginTime:Number;
      
      public static var shaoDangID:int;
      
      public static var shaoDangDiff:int;
      
      public static var shaoDangTime:int;
      
      public static var shaoDangEndTime:Number;
      
      public static var shaoDangCurrentTimes:uint;
      
      public static var shaoDangMaxTimes:uint;
      
      public static var isShaoDang:Boolean;
      
      public static var shaoDangState:int;
      
      public static var EXP_DREAM_STAGE:int = 1027;
      
      private var _isSend:Boolean;
      
      private const ACTIVITY_ID0:int = 28;
      
      private const ACTIVITY_ID1:int = 29;
      
      public const EVERY_TIME:uint = 12;
      
      public const SD_TYPE:int = 1;
      
      public const SPEED_TYPE:int = 2;
      
      public const EXIT_TYPE:int = 3;
      
      public const AWARD_TYPE:int = 4;
      
      private var exp:uint;
      
      private var skill:uint;
      
      private var money:uint;
      
      private var _isFirstGetShaoDangInfo:Boolean = true;
      
      private var _isAwardGet:Boolean;
      
      private var stateID:int;
      
      private var _timer:Timer;
      
      private var mAwards:Object;
      
      private var oldExp:uint;
      
      private var oldSkill:uint;
      
      private var oldMoney:uint;
      
      private var awardItem:Object;
      
      private var oldAwardItem:Object;
      
      private var _lastAwardTimer:int = 0;
      
      private var _diff:int;
      
      public function ShaoDangMananger()
      {
         super();
         this._timer = new Timer(1000);
         this._timer.addEventListener(TimerEvent.TIMER,this.onTimer);
         registerClassAlias("ShaoDangAwardInfo",ShaoDangAwardInfo);
         registerClassAlias("ShaoDangAwardModel",ShaoDangAwardModel);
         shaoDangState = 0;
         this.mAwards = {};
         this.getAward();
      }
      
      public static function get instance() : ShaoDangMananger
      {
         return _instance = _instance || new ShaoDangMananger();
      }
      
      private function saveAward() : void
      {
         var _loc1_:SharedObject = SOManager.getActorSO("SD_Award_COOKIE2");
         if(this.mAwards[shaoDangID] == null)
         {
            _loc1_.data[shaoDangID] = null;
         }
         else
         {
            this.mAwards[shaoDangID].stageId = shaoDangID;
            _loc1_.data[shaoDangID] = this.mAwards[shaoDangID].writeToByte(new ByteArray());
         }
         _loc1_.flush();
      }
      
      private function getAward() : void
      {
         var _loc2_:Object = null;
         var _loc1_:SharedObject = SOManager.getActorSO("SD_Award_COOKIE2");
         if(Boolean(_loc1_) && Boolean(_loc1_.data))
         {
            for(_loc2_ in _loc1_.data)
            {
               if(_loc1_.data[_loc2_] != null)
               {
                  this.mAwards[_loc2_] = new ShaoDangAwardModel().readFromByte(_loc1_.data[_loc2_] as ByteArray);
               }
            }
         }
      }
      
      private function generateAward() : ShaoDangAwardModel
      {
         var _loc5_:int = 0;
         var _loc6_:ShaoDangAwardInfo = null;
         var _loc1_:ShaoDangAwardModel = new ShaoDangAwardModel();
         var _loc2_:Vector.<ShaoDangRoom> = ShaoDangXMLInfo.getRooms(shaoDangID,this._diff);
         var _loc3_:Array = [];
         var _loc4_:int = 0;
         while(_loc4_ < shaoDangTime)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc2_.length)
            {
               _loc6_ = new ShaoDangAwardInfo();
               _loc6_.currentTimes = _loc4_;
               _loc6_.currentLevel = _loc5_;
               _loc3_.push(_loc6_);
               _loc5_++;
            }
            _loc4_++;
         }
         _loc1_.setAward(_loc3_);
         return _loc1_;
      }
      
      protected function onTimer(param1:TimerEvent) : void
      {
         dispatchEvent(param1);
         this.checkAwardEnabled();
      }
      
      public function requestShaoDang(param1:int, param2:int, param3:int, param4:int) : void
      {
         if(this._isSend)
         {
            return;
         }
         this._isSend = true;
         this._diff = param2;
         SocketConnection.send(CommandID.PUZZLE_FOR_DATI,this.ACTIVITY_ID0,param4,param1,param2,param3);
         SocketConnection.addCmdListener(CommandID.PUZZLE_FOR_DATI,this.onShaoDangAction);
      }
      
      private function onShaoDangAction(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         if(_loc2_.readUnsignedInt() != this.ACTIVITY_ID0)
         {
            return;
         }
         SocketConnection.removeCmdListener(CommandID.PUZZLE_FOR_DATI,this.onShaoDangAction);
         this._isSend = false;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:int = int(_loc2_.readUnsignedInt());
         switch(_loc3_)
         {
            case this.SD_TYPE:
               if(_loc4_ == 0)
               {
                  this.oldExp = this.oldMoney = this.oldSkill = 0;
                  this.oldAwardItem = {};
                  if(shaoDangID != EXP_DREAM_STAGE)
                  {
                     this.mAwards[shaoDangID] = null;
                     this.saveAward();
                  }
                  this.getShaoDangInfo();
               }
               else
               {
                  AlertManager.showSimpleAlarm("扫荡失败");
               }
               break;
            case this.SPEED_TYPE:
               if(_loc4_ == 0)
               {
                  this.requestShaoDang(shaoDangID,shaoDangDiff,shaoDangTime,this.AWARD_TYPE);
               }
               else
               {
                  AlertManager.showSimpleAlarm("加速扫荡失败");
               }
               break;
            case this.EXIT_TYPE:
               this._isAwardGet = true;
               this.getShaoDangInfo();
               break;
            case this.AWARD_TYPE:
               if(_loc4_ == 1)
               {
                  AlertManager.showSimpleAlarm("领取奖励扫荡失败!");
               }
               this._isAwardGet = true;
               this.getShaoDangInfo();
         }
      }
      
      public function getShaoDangInfo() : void
      {
         SocketConnection.send(CommandID.PUZZLE_INFO,this.ACTIVITY_ID0);
         SocketConnection.send(CommandID.PUZZLE_INFO,this.ACTIVITY_ID1);
         SocketConnection.addCmdListener(CommandID.PUZZLE_INFO,this.onShaoDangInfo);
      }
      
      private function onShaoDangInfo(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         if(_loc3_ == 0)
         {
            this.sendBuffer();
            return;
         }
         if(_loc3_ == this.ACTIVITY_ID0)
         {
            this.onCommonInfo(_loc2_);
         }
         else if(_loc3_ == this.ACTIVITY_ID1)
         {
            this.onAwardInfo(_loc2_);
            SocketConnection.removeCmdListener(CommandID.PUZZLE_INFO,this.onShaoDangInfo);
         }
      }
      
      private function onAwardInfo(param1:ByteArray) : void
      {
         if(shaoDangID == EXP_DREAM_STAGE)
         {
            this.onMenJinAward(param1);
         }
         else
         {
            this.onCommonAward(param1);
         }
         if(isShaoDang)
         {
            shaoDangState = 1;
            if(this._timer.running == false)
            {
               this._timer.start();
            }
         }
         else
         {
            shaoDangState = 0;
            if(this._timer.running)
            {
               this._timer.stop();
            }
         }
         if(this._isAwardGet)
         {
            this._isAwardGet = false;
            if(isShaoDang == false)
            {
               shaoDangState = 2;
            }
         }
         if(isShaoDang)
         {
            this.checkAwardEnabled();
         }
         this.saveAward();
         MainManager.setOperateDisable(isShaoDang);
         FunctionManager.disabledYiaBiao = isShaoDang;
         FunctionManager.disableActivity = isShaoDang;
         FunctionManager.disableEveryDayTask = isShaoDang;
         FunctionManager.disabledDemonreCorded = false;
         if(isShaoDang)
         {
            FunctionManager.evtDispatch.addEventListener(FunctionManager.FUNCTION_DISABLED,this.onFuncDis);
         }
         else
         {
            FunctionManager.evtDispatch.removeEventListener(FunctionManager.FUNCTION_DISABLED,this.onFuncDis);
         }
         this.dispatchEvent(new Event(Event.CHANGE));
      }
      
      private function onMenJinAward(param1:ByteArray) : void
      {
         var _loc8_:String = null;
         var _loc9_:ShaoDangAwardInfo = null;
         var _loc10_:int = 0;
         if(this.oldExp == this.exp && this.oldSkill == this.skill && this.oldMoney == this.money)
         {
            return;
         }
         this.awardItem = {};
         var _loc2_:int = 10;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc10_ = int(param1.readUnsignedInt());
            if(_loc10_ != 0)
            {
               this.awardItem[int(_loc10_ / 100)] = _loc10_ % 100;
            }
            _loc3_++;
         }
         if(this.exp == 0 && this.skill == 0 && this.money == 0)
         {
            return;
         }
         var _loc4_:int = this.exp - this.oldExp;
         var _loc5_:int = this.skill - this.oldSkill;
         var _loc6_:int = this.money - this.oldMoney;
         if(this.oldAwardItem == null)
         {
            this.oldAwardItem = {};
         }
         var _loc7_:Object = {};
         for(_loc8_ in this.awardItem)
         {
            _loc10_ = int(this.awardItem[_loc8_]) - int(this.oldAwardItem[_loc8_]);
            if(_loc10_ > 0)
            {
               _loc7_[_loc8_] = _loc10_;
            }
         }
         this.oldExp = this.exp;
         this.oldMoney = this.money;
         this.oldSkill = this.skill;
         Utils.copyObjectValue(this.awardItem,this.oldAwardItem);
         _loc9_ = new ShaoDangAwardInfo();
         _loc9_.exp = _loc4_;
         _loc9_.skill = _loc5_;
         _loc9_.money = _loc6_;
         _loc9_.items = _loc7_;
         _loc9_.currentLevel = this.mAwards[shaoDangID].awardLength;
         _loc9_.currentTimes = 1;
         (this.mAwards[shaoDangID] as ShaoDangAwardModel).awards[ActivityExchangeTimesManager.getTimes(5145) + shaoDangCurrentTimes - 1] = _loc9_;
         this.mAwards[shaoDangID].exp = this.exp + this.mAwards[shaoDangID].totalExp;
         this.mAwards[shaoDangID].skill = this.skill + this.mAwards[shaoDangID].totalSkill;
         this.mAwards[shaoDangID].money = this.money + this.mAwards[shaoDangID].totalMoney;
         this.mAwards[shaoDangID].items = this.combine(this.awardItem,this.mAwards[shaoDangID].totalItems);
      }
      
      private function combine(param1:Object, param2:Object) : void
      {
         var _loc3_:String = null;
         for(_loc3_ in param2)
         {
            param1[_loc3_] = int(param1[_loc3_]) + int(param2[_loc3_]);
         }
      }
      
      private function onCommonAward(param1:ByteArray) : void
      {
         var _loc10_:String = null;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:Vector.<ShaoDangRoom> = null;
         var _loc15_:int = 0;
         var _loc16_:ShaoDangAwardInfo = null;
         var _loc2_:Object = {};
         var _loc3_:int = 10;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc15_ = int(param1.readUnsignedInt());
            if(_loc15_ != 0)
            {
               _loc2_[int(_loc15_ / 100)] = _loc15_ % 100;
            }
            _loc4_++;
         }
         var _loc5_:int = shaoDangCurrentTimes - this.mAwards[shaoDangID].awardLength;
         var _loc6_:int = this.exp - this.mAwards[shaoDangID].exp;
         var _loc7_:int = this.skill - this.mAwards[shaoDangID].skill;
         var _loc8_:int = this.money - this.mAwards[shaoDangID].money;
         var _loc9_:Object = {};
         for(_loc10_ in _loc2_)
         {
            _loc15_ = int(_loc2_[_loc10_]) - int(this.mAwards[shaoDangID].items[_loc10_]);
            if(_loc15_ > 0)
            {
               _loc9_[_loc10_] = _loc15_;
            }
         }
         _loc11_ = _loc6_;
         _loc12_ = _loc7_;
         _loc13_ = _loc8_;
         _loc14_ = ShaoDangXMLInfo.getRooms(shaoDangID,this._diff);
         while(this.mAwards[shaoDangID].awardLength < shaoDangCurrentTimes)
         {
            _loc16_ = new ShaoDangAwardInfo();
            _loc16_.exp = _loc6_ / _loc5_;
            _loc16_.skill = _loc7_ / _loc5_;
            _loc16_.money = _loc8_ / _loc5_;
            for(_loc10_ in _loc9_)
            {
               _loc15_ = int(_loc9_[_loc10_] / (shaoDangCurrentTimes - this.mAwards[shaoDangID].awardLength));
               if(_loc15_ > 0)
               {
                  _loc16_.items[_loc10_] = _loc15_;
                  _loc9_[_loc10_] -= _loc15_;
               }
            }
            _loc11_ -= _loc16_.exp;
            _loc13_ -= _loc16_.money;
            _loc12_ -= _loc16_.skill;
            _loc16_.currentLevel = this.mAwards[shaoDangID].awardLength % _loc14_.length;
            _loc16_.currentTimes = this.mAwards[shaoDangID].awardLength / _loc14_.length;
            this.mAwards[shaoDangID].addAward(_loc16_);
         }
         if(_loc16_)
         {
            _loc16_.exp += _loc11_;
            _loc16_.money += _loc13_;
            _loc16_.skill += _loc12_;
         }
         this.mAwards[shaoDangID].exp = this.exp;
         this.mAwards[shaoDangID].skill = this.skill;
         this.mAwards[shaoDangID].money = this.money;
         this.mAwards[shaoDangID].items = _loc2_;
      }
      
      public function onFuncDis(param1:Event = null) : void
      {
         var event:Event = param1;
         if(isShaoDang)
         {
            AlertManager.showSimpleAlert("小侠士，你正在扫荡中，不能进行该操作，是否要打开扫荡界面？",function():void
            {
               if(shaoDangID == EXP_DREAM_STAGE)
               {
                  ModuleManager.turnAppModule("MengJingShaoDangPanel");
               }
            });
         }
      }
      
      private function onCommonInfo(param1:ByteArray) : void
      {
         var _loc3_:Object = null;
         this.stateID = param1.readUnsignedInt();
         if(this.stateID == 0)
         {
            isShaoDang = false;
         }
         else
         {
            isShaoDang = true;
         }
         shaoDangID = param1.readUnsignedInt();
         shaoDangDiff = param1.readUnsignedInt();
         shaoDangTime = param1.readUnsignedInt();
         shaoDangBeginTime = param1.readUnsignedInt();
         shaoDangCurrentTimes = param1.readUnsignedInt();
         if(shaoDangID == EXP_DREAM_STAGE)
         {
            shaoDangCurrentTimes -= ActivityExchangeTimesManager.getTimes(5145);
         }
         this.exp = param1.readUnsignedInt();
         this.skill = param1.readUnsignedInt();
         this.money = param1.readUnsignedInt();
         var _loc2_:int = int(param1.readUnsignedInt());
         if(_loc2_ != 0)
         {
            this.skill = _loc2_;
         }
         shaoDangMaxTimes = ShaoDangXMLInfo.getRooms(shaoDangID,this._diff).length * shaoDangTime;
         shaoDangEndTime = shaoDangBeginTime + this.EVERY_TIME * shaoDangMaxTimes;
         if(shaoDangID == EXP_DREAM_STAGE)
         {
            try
            {
               _loc3_ = ApplicationDomain.currentDomain.getDefinition("com.gfp.app.manager.MengJinManager");
               ShaoDangMananger.shaoDangEndTime = ShaoDangMananger.shaoDangBeginTime + (_loc3_.instance.getMaxLayer() - _loc3_.instance.getPrevLayer()) * ShaoDangMananger.instance.EVERY_TIME;
            }
            catch(error:Error)
            {
            }
         }
         if(shaoDangID == EXP_DREAM_STAGE && ActivityExchangeTimesManager.getTimes(5145) == 0 && shaoDangCurrentTimes == 0)
         {
            this.oldExp = this.oldSkill = this.oldMoney = 0;
            this.oldAwardItem = {};
            this.mAwards[shaoDangID] = null;
         }
         if(this.mAwards[shaoDangID] == null)
         {
            this.mAwards[shaoDangID] = this.generateAward();
            this.saveAward();
         }
      }
      
      public function checkAwardEnabled() : void
      {
         var _loc2_:Boolean = false;
         if(isShaoDang == false)
         {
            return;
         }
         var _loc1_:int = int(TimeUtil.getServerSecond());
         if(this._lastAwardTimer == 0)
         {
            _loc2_ = true;
         }
         else
         {
            _loc2_ = _loc1_ - this._lastAwardTimer >= 12;
         }
         var _loc3_:int = (_loc1_ - shaoDangBeginTime) / this.EVERY_TIME;
         if(shaoDangCurrentTimes < _loc3_ && _loc2_)
         {
            this.requestShaoDang(shaoDangID,shaoDangDiff,shaoDangTime,this.AWARD_TYPE);
            this._lastAwardTimer = _loc1_;
         }
         if(this._isFirstGetShaoDangInfo)
         {
            this._isFirstGetShaoDangInfo = false;
         }
      }
      
      private function sendBuffer() : void
      {
         SocketConnection.send(CommandID.INDIANAJONES_BUFF);
         SocketConnection.addCmdListener(CommandID.INDIANAJONES_BUFF,this.onBuffer);
      }
      
      private function onBuffer(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.INDIANAJONES_BUFF,this.onBuffer);
         this.getShaoDangInfo();
      }
      
      public function getAwardInfo() : Array
      {
         return this.mAwards[shaoDangID].awards;
      }
      
      public function getAwardByStageID(param1:int) : Array
      {
         return this.mAwards[param1] ? this.mAwards[param1].awards : [];
      }
      
      public function initAward(param1:int) : void
      {
         var _loc2_:SharedObject = null;
         this.mAwards[param1] = null;
         _loc2_ = SOManager.getActorSO("SD_Award_COOKIE2");
         _loc2_.data[param1] = null;
         _loc2_.flush();
      }
      
      public function get diff() : int
      {
         return this._diff;
      }
   }
}

