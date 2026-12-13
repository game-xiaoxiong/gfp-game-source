package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.config.xml.GodGuardXMLInfo;
   import com.gfp.core.config.xml.SummonXMLInfo;
   import com.gfp.core.events.CommEvent;
   import com.gfp.core.events.UserEvent;
   import com.gfp.core.info.GodInstanceInfo;
   import com.gfp.core.info.GodSummonGuardInfo;
   import com.gfp.core.info.SummonGroupEffectInfo;
   import com.gfp.core.info.SummonGroupInfo;
   import com.gfp.core.info.SummonInfo;
   import com.gfp.core.net.SocketConnection;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import org.taomee.net.SocketEvent;
   
   public class GodGuardManager
   {
      
      private static var _instance:GodGuardManager;
      
      public static var GOD_GUARD_GET_BACK:String = "GOD_GUARD_GET_BACK";
      
      public static var GOD_GUARD_UPGRAD:String = "GOD_GUARD_UPGRAD";
      
      public static var GOD_GUARD_EXCHANGE:String = "GOD_GUARD_EXCHANGE";
      
      public static var GOD_GUARD_PRE_CHANGE:String = "GOD_GUARD_PRE_CHANGE";
      
      public static var GOD_GUARD_CAN_UPGRADE:String = "GOD_GUARD_CAN_UPGRADE";
      
      public static var GOD_GUARD_CAN_ADD:String = "GOD_GUARD_CAN_ADD";
      
      public static var GOD_GUARD_TIP_RESET:String = "GOD_GUARD_TIP_RESET";
      
      public static var SAVE:String = "save";
      
      private static var NEED_LV:Array = [20,40,60,80];
      
      private static var NEED_COIN:Array = [0,0,0,0];
      
      private static var LV_SUMMON_COUNT:Array = [0,1,3,5,8,15];
      
      private static var LV_GOD_COUNT:Array = [0,0,0,1,2,5];
      
      private var _ed:EventDispatcher;
      
      public var godGuardLv:uint = 1;
      
      public var godGuardCount:uint = 0;
      
      public var godMatrixArr:Array;
      
      public var matrixPower:uint;
      
      public var matrixHp:uint;
      
      public var matrixMp:uint;
      
      public var matrixAddHp:uint;
      
      public var matrixAddMp:uint;
      
      public var matrixAtk:uint;
      
      public var matrixDef:uint;
      
      public var matrixHit:uint;
      
      public var matrixDodge:uint;
      
      public var matrixCrit:uint;
      
      public var baseMatrixHp:uint;
      
      public var baseMatrixMp:uint;
      
      public var baseMatrixAddHp:uint;
      
      public var baseMatrixAddMp:uint;
      
      public var baseMatrixAtk:uint;
      
      public var baseMatrixDef:uint;
      
      public var baseMatrixHit:uint;
      
      public var baseMatrixDodge:uint;
      
      public var baseMatrixCrit:uint;
      
      public var isGetInfo:Boolean;
      
      private var _summonArr:Array;
      
      public var _currentGuardValue:Array = new Array();
      
      private var NUM_GOD:Array = [16,19,23,28,33,40,48,58,69,83,100,110,120];
      
      public function GodGuardManager()
      {
         super();
         this.godMatrixArr = [0,0,0,0,0,0,0,0,0];
         this._summonArr = [];
      }
      
      public static function get instance() : GodGuardManager
      {
         if(!_instance)
         {
            _instance = new GodGuardManager();
         }
         return _instance;
      }
      
      public function get ed() : EventDispatcher
      {
         if(!this._ed)
         {
            this._ed = new EventDispatcher();
         }
         return this._ed;
      }
      
      private function onSummonLvChanged(param1:UserEvent) : void
      {
         var _loc4_:uint = 0;
         var _loc5_:int = 0;
         var _loc6_:SummonInfo = null;
         var _loc2_:SummonInfo = param1.data as SummonInfo;
         var _loc3_:uint = SummonXMLInfo.getSummonType(_loc2_.roleID);
         if(this._summonArr.indexOf(_loc3_) != -1)
         {
            _loc4_ = this.godMatrixArr.length;
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               if(this.godMatrixArr[_loc5_] != 0)
               {
                  _loc6_ = SummonManager.getActorSummonInfo().getSummonInfoByUniqId(this.godMatrixArr[_loc5_]);
                  if(SummonXMLInfo.getSummonType(_loc6_.roleID) == _loc3_)
                  {
                     break;
                  }
               }
               _loc5_++;
            }
            this.saveMatrix();
         }
      }
      
      public function getGodGuardInfo() : void
      {
         SocketConnection.addCmdListener(CommandID.GOD_GUARD_GET,this.getGodGuardBack);
         SocketConnection.send(CommandID.GOD_GUARD_GET);
      }
      
      private function getGodGuardBack(param1:SocketEvent) : void
      {
         var _loc4_:SummonInfo = null;
         this.isGetInfo = true;
         SocketConnection.removeCmdListener(CommandID.GOD_GUARD_GET,this.getGodGuardBack);
         this._summonArr = [];
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = 0;
         while(_loc3_ < 9)
         {
            this.godMatrixArr[_loc3_] = _loc2_.readUnsignedInt();
            if(this.godMatrixArr[_loc3_] != 0 && _loc3_ != 7 && _loc3_ != 8)
            {
               _loc4_ = SummonManager.getActorSummonInfo().getSummonInfoByUniqId(this.godMatrixArr[_loc3_]);
               if(_loc4_)
               {
                  if(this._summonArr.indexOf(this.godMatrixArr[_loc3_]) == -1)
                  {
                     this._summonArr.push(this.godMatrixArr[_loc3_]);
                  }
               }
               else
               {
                  this.removeItemFormMatrix(_loc3_);
               }
            }
            _loc3_++;
         }
         this.matrixHp = _loc2_.readUnsignedInt();
         this.matrixMp = _loc2_.readUnsignedInt();
         this.matrixAtk = _loc2_.readUnsignedInt();
         this.matrixDef = _loc2_.readUnsignedInt();
         this.matrixHit = _loc2_.readUnsignedInt();
         this.matrixDodge = _loc2_.readUnsignedInt();
         this.matrixCrit = _loc2_.readUnsignedInt();
         this.baseMatrixHp = this.matrixHp;
         this.baseMatrixMp = this.matrixMp;
         this.baseMatrixAddHp = this.matrixAddHp;
         this.baseMatrixAddMp = this.matrixAddMp;
         this.baseMatrixAtk = this.matrixAtk;
         this.baseMatrixDef = this.matrixDef;
         this.baseMatrixHit = this.matrixHit;
         this.baseMatrixDodge = this.matrixDodge;
         this.baseMatrixCrit = this.matrixCrit;
         this.operationAttribute();
         this.ed.dispatchEvent(new Event(GOD_GUARD_GET_BACK));
         this.ed.dispatchEvent(new Event(GOD_GUARD_EXCHANGE));
         this.checkGodSummInMatixTips();
         this.saveMatrix();
      }
      
      public function checkGodSummInMatixTips() : void
      {
      }
      
      public function saveMatrix() : void
      {
         var _loc2_:uint = 0;
         var _loc1_:ByteArray = new ByteArray();
         for each(_loc2_ in this.godMatrixArr)
         {
            _loc1_.writeUnsignedInt(_loc2_);
         }
         this.ed.dispatchEvent(new CommEvent(GOD_GUARD_TIP_RESET));
         SocketConnection.addCmdListener(CommandID.GOD_GUARD_SET,this.setMatrixBack);
         SocketConnection.send(CommandID.GOD_GUARD_SET,_loc1_);
      }
      
      private function setMatrixBack(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.GOD_GUARD_SET,this.setMatrixBack);
         var _loc2_:ByteArray = param1.data as ByteArray;
         this.matrixHp = _loc2_.readUnsignedInt();
         this.matrixMp = _loc2_.readUnsignedInt();
         this.matrixAtk = _loc2_.readUnsignedInt();
         this.matrixDef = _loc2_.readUnsignedInt();
         this.matrixHit = _loc2_.readUnsignedInt();
         this.matrixDodge = _loc2_.readUnsignedInt();
         this.matrixCrit = _loc2_.readUnsignedInt();
         UserInfoManager.upDateMoreInfo(MainManager.actorInfo);
         this.checkGodSummInMatixTips();
         this.ed.dispatchEvent(new Event(SAVE));
      }
      
      public function upgradeMatrixLv() : void
      {
         this.ed.dispatchEvent(new CommEvent(GOD_GUARD_TIP_RESET));
         SocketConnection.addCmdListener(CommandID.GOD_GUARD_UPGRADE,this.upgradeMatrixBack);
         SocketConnection.send(CommandID.GOD_GUARD_UPGRADE);
      }
      
      private function upgradeMatrixBack(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.GOD_GUARD_UPGRADE,this.upgradeMatrixBack);
         var _loc2_:ByteArray = param1.data as ByteArray;
         this.godGuardLv = _loc2_.readUnsignedInt();
         var _loc3_:uint = _loc2_.readUnsignedInt();
         MainManager.actorInfo.coins -= _loc3_;
         this.ed.dispatchEvent(new Event(GOD_GUARD_UPGRAD));
         this.checkGodSummInMatixTips();
      }
      
      public function hasSummonType(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:SummonInfo = null;
         for each(_loc2_ in this._summonArr)
         {
            _loc3_ = SummonManager.getActorSummonInfo().getSummonInfoByUniqId(_loc2_);
            if(_loc3_)
            {
               if(_loc3_.summonType == param1)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function addItemToMatrix(param1:int, param2:*) : void
      {
         var _loc3_:uint = 0;
         if(this.godMatrixArr[param1] != 0)
         {
            this.removeItemFormMatrix(param1);
         }
         if(param2 is SummonInfo)
         {
            _loc3_ = SummonInfo(param2).uniqueID;
            this._summonArr.push(_loc3_);
         }
         else
         {
            _loc3_ = uint(param2.roleType);
         }
         this.godMatrixArr[param1] = _loc3_;
         this.operationAttribute();
         this.saveMatrix();
      }
      
      public function removeItemFormMatrix(param1:int) : void
      {
         var _loc2_:SummonInfo = null;
         var _loc3_:int = 0;
         if(param1 != 7 || param1 != 8)
         {
            _loc2_ = SummonManager.getActorSummonInfo().getSummonInfoByUniqId(this.godMatrixArr[param1]);
            if(_loc2_)
            {
               _loc3_ = this._summonArr.indexOf(_loc2_.uniqueID);
               if(_loc3_ != -1)
               {
                  this._summonArr.splice(_loc3_,1);
               }
            }
         }
         this.godMatrixArr[param1] = 0;
         this.operationAttribute();
         this.saveMatrix();
      }
      
      public function swapItemFroMatrix(param1:int, param2:int) : void
      {
         var _loc3_:* = this.godMatrixArr[param1];
         this.godMatrixArr[param1] = this.godMatrixArr[param2];
         this.godMatrixArr[param2] = _loc3_;
         this.operationAttribute();
         this.saveMatrix();
      }
      
      public function getMatrixIndex(param1:int) : int
      {
         return this.godMatrixArr.indexOf(param1);
      }
      
      public function getSummonInfo(param1:int) : SummonInfo
      {
         var _loc4_:SummonInfo = null;
         var _loc2_:uint = uint(this.godMatrixArr[param1]);
         var _loc3_:Array = SummonManager.getActorSummonInfo().summonList;
         for each(_loc4_ in _loc3_)
         {
            if(_loc4_.uniqueID == _loc2_)
            {
               return _loc4_;
            }
         }
         return null;
      }
      
      public function getSummonIds() : Array
      {
         var _loc4_:SummonInfo = null;
         var _loc1_:Array = [];
         var _loc2_:int = int(this.godMatrixArr.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this.getSummonInfo(_loc3_);
            if(_loc4_)
            {
               _loc1_.push(_loc4_.roleID);
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function getGodInfo(param1:int) : GodInstanceInfo
      {
         var _loc3_:GodInstanceInfo = null;
         var _loc2_:uint = uint(this.godMatrixArr[param1]);
         for each(_loc3_ in GodManager.instance.godArr)
         {
            if(_loc3_.roleType == _loc2_)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      private function operationAttribute() : void
      {
         var _loc8_:GodSummonGuardInfo = null;
         var _loc12_:SummonInfo = null;
         this.matrixPower = 0;
         this.matrixHp = 0;
         this.matrixMp = 0;
         this.matrixAtk = 0;
         this.matrixDef = 0;
         this.matrixHit = 0;
         this.matrixDodge = 0;
         this.matrixCrit = 0;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         while(_loc9_ < this.godMatrixArr.length)
         {
            if(this.godMatrixArr[_loc9_] != 0)
            {
               if(_loc9_ == 7 || _loc9_ == 8)
               {
                  _loc8_ = GodGuardXMLInfo.getGodGuardInfo(this.godMatrixArr[_loc9_],GodSummonGuardInfo.GOD_TYPE);
               }
               else
               {
                  _loc8_ = this.getGodSummonInfo(this.godMatrixArr[_loc9_]);
                  _loc12_ = SummonManager.getActorSummonInfo().getSummonInfoByUniqId(this.godMatrixArr[_loc9_]);
                  if(_loc9_ == 0)
                  {
                     this.matrixHp += this.operaterSummonAttributeValue(_loc12_,_loc9_ + 1);
                  }
                  else if(_loc9_ == 1)
                  {
                     this.matrixMp += this.operaterSummonAttributeValue(_loc12_,_loc9_ + 1);
                  }
                  else if(_loc9_ == 2)
                  {
                     this.matrixAtk += this.operaterSummonAttributeValue(_loc12_,_loc9_ + 1);
                  }
                  else if(_loc9_ == 3)
                  {
                     this.matrixDef += this.operaterSummonAttributeValue(_loc12_,_loc9_ + 1);
                  }
                  else if(_loc9_ == 4)
                  {
                     this.matrixHit += this.operaterSummonAttributeValue(_loc12_,_loc9_ + 1);
                  }
                  else if(_loc9_ == 5)
                  {
                     this.matrixDodge += this.operaterSummonAttributeValue(_loc12_,_loc9_ + 1);
                  }
                  else if(_loc9_ == 6)
                  {
                     this.matrixCrit += this.operaterSummonAttributeValue(_loc12_,_loc9_ + 1);
                  }
               }
               if(_loc8_.featureType == 1)
               {
                  _loc1_ += _loc8_.featureValue;
               }
               else if(_loc8_.featureType == 2)
               {
                  _loc2_ += _loc8_.featureValue;
               }
               else if(_loc8_.featureType == 3)
               {
                  _loc3_ += _loc8_.featureValue;
               }
               else if(_loc8_.featureType == 4)
               {
                  _loc4_ += _loc8_.featureValue;
               }
               else if(_loc8_.featureType == 5)
               {
                  _loc5_ += _loc8_.featureValue;
               }
               else if(_loc8_.featureType == 6)
               {
                  _loc6_ += _loc8_.featureValue;
               }
               else if(_loc8_.featureType == 7)
               {
                  _loc7_ += _loc8_.featureValue;
               }
            }
            _loc9_++;
         }
         var _loc10_:Number = 1;
         if(this.godMatrixArr[7] != 0)
         {
            _loc8_ = GodGuardXMLInfo.getGodGuardInfo(this.godMatrixArr[7],GodSummonGuardInfo.GOD_TYPE);
            this.matrixHp *= 1 + _loc8_.hp * 0.01;
            this.matrixMp *= 1 + _loc8_.mp * 0.01;
            this.matrixAtk *= 1 + _loc8_.atk * 0.01;
            this.matrixDef *= 1 + _loc8_.def * 0.01;
            this.matrixHit *= 1 + _loc8_.hit * 0.01;
            this.matrixDodge *= 1 + _loc8_.dodge * 0.01;
            this.matrixCrit *= 1 + _loc8_.crit * 0.01;
         }
         if(this.godMatrixArr[8] != 0)
         {
            _loc8_ = GodGuardXMLInfo.getGodGuardInfo(this.godMatrixArr[8],GodSummonGuardInfo.GOD_TYPE);
            this.matrixHp *= 1 + _loc8_.hp * 0.01;
            this.matrixMp *= 1 + _loc8_.mp * 0.01;
            this.matrixAtk *= 1 + _loc8_.atk * 0.01;
            this.matrixDef *= 1 + _loc8_.def * 0.01;
            this.matrixHit *= 1 + _loc8_.hit * 0.01;
            this.matrixDodge *= 1 + _loc8_.dodge * 0.01;
            this.matrixCrit *= 1 + _loc8_.crit * 0.01;
         }
         this.matrixHp += _loc1_;
         this.matrixMp += _loc2_;
         this.matrixAtk += _loc3_;
         this.matrixDef += _loc4_;
         this.matrixHit += _loc5_;
         this.matrixDodge += _loc6_;
         this.matrixCrit += _loc7_;
         this.matrixPower = this.matrixAtk + this.matrixDef * 0.25 + this.matrixCrit * 0.5 + this.matrixDodge * 0.5 + this.matrixHit * 0.5 + this.matrixHp / 14 + this.matrixMp * 0.25;
         var _loc11_:int = this.getSummonGroupFightPower(this.getSummonIds());
         this.matrixPower += _loc11_;
         this.ed.dispatchEvent(new Event(GOD_GUARD_PRE_CHANGE));
      }
      
      public function getCurrentGuardValue() : Array
      {
         var _loc1_:SummonInfo = null;
         var _loc3_:GodInstanceInfo = null;
         var _loc4_:GodInstanceInfo = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         this._currentGuardValue.length = 0;
         var _loc2_:int = 0;
         while(_loc2_ < 7)
         {
            _loc1_ = GodGuardManager.instance.getSummonInfo(_loc2_);
            if(_loc1_)
            {
               _loc3_ = GodGuardManager.instance.getGodInfo(7);
               _loc4_ = GodGuardManager.instance.getGodInfo(8);
               _loc5_ = GodGuardManager.instance.operaterSummonAttributeValue(_loc1_ as SummonInfo,_loc2_ + 1);
               _loc6_ = this.calcRate(_loc3_,_loc2_) + this.calcRate(_loc4_,_loc2_);
               _loc5_ *= 1 + _loc6_ / 100;
            }
            else
            {
               _loc5_ = 0;
            }
            this._currentGuardValue.push(_loc5_);
            _loc2_++;
         }
         return this._currentGuardValue;
      }
      
      private function calcRate(param1:GodInstanceInfo, param2:int) : int
      {
         var _loc3_:int = 0;
         var _loc4_:GodSummonGuardInfo = null;
         if(param1)
         {
            _loc4_ = GodGuardXMLInfo.getGodGuardInfo(param1.roleType,GodSummonGuardInfo.GOD_TYPE);
            if(_loc4_)
            {
               if(_loc4_.hp > 0 && param2 == 0)
               {
                  _loc3_ = _loc4_.hp;
               }
               else if(_loc4_.mp > 0 && param2 == 1)
               {
                  _loc3_ = _loc4_.mp;
               }
               else if(_loc4_.atk > 0 && param2 == 2)
               {
                  _loc3_ = _loc4_.atk;
               }
               else if(_loc4_.def > 0 && param2 == 3)
               {
                  _loc3_ = _loc4_.def;
               }
               else if(_loc4_.hit > 0 && param2 == 4)
               {
                  _loc3_ = _loc4_.hit;
               }
               else if(_loc4_.dodge > 0 && param2 == 5)
               {
                  _loc3_ = _loc4_.dodge;
               }
               else if(_loc4_.crit > 0 && param2 == 6)
               {
                  _loc3_ = _loc4_.crit;
               }
            }
         }
         return _loc3_;
      }
      
      private function getGodSummonInfo(param1:uint) : GodSummonGuardInfo
      {
         var _loc2_:SummonInfo = SummonManager.getActorSummonInfo().getSummonInfoByUniqId(param1);
         var _loc3_:uint = SummonXMLInfo.getSummonType(_loc2_.roleID);
         return GodGuardXMLInfo.getGodGuardInfo(_loc3_,GodSummonGuardInfo.SUMMON_TYPE);
      }
      
      public function operaterSummonAttributeValue(param1:SummonInfo, param2:int) : int
      {
         return this._operaterSummonMatrixValue(param1.summonType,param1.lv,SummonManager.getSummonBornGrow(param1),param2);
      }
      
      public function operaterSummonMaxMatrixValue(param1:int, param2:int) : int
      {
         var _loc3_:SummonInfo = new SummonInfo();
         _loc3_.roleID = param1 + 5;
         _loc3_.quality = 4;
         var _loc4_:int = int(SummonManager.getMaxGrowth(_loc3_));
         return this._operaterSummonMatrixValue(param1,110,_loc4_,param2);
      }
      
      private function _operaterSummonMatrixValue(param1:int, param2:int, param3:int, param4:int) : int
      {
         var _loc7_:int = 0;
         var _loc5_:GodSummonGuardInfo = GodGuardXMLInfo.getGodGuardInfo(param1,GodSummonGuardInfo.SUMMON_TYPE);
         var _loc6_:int = param2;
         if(param4 == 1)
         {
            _loc7_ = _loc5_.hp;
         }
         else if(param4 == 2)
         {
            _loc7_ = _loc5_.mp;
         }
         else if(param4 == 3)
         {
            _loc7_ = _loc5_.atk;
         }
         else if(param4 == 4)
         {
            _loc7_ = _loc5_.def;
         }
         else if(param4 == 5)
         {
            _loc7_ = _loc5_.hit;
         }
         else if(param4 == 6)
         {
            _loc7_ = _loc5_.dodge;
         }
         else if(param4 == 7)
         {
            _loc7_ = _loc5_.crit;
         }
         param2 /= 10;
         param2 += 1;
         return int(_loc7_ * (this.NUM_GOD[param2 - 1] + (this.NUM_GOD[param2] - this.NUM_GOD[param2 - 1]) * (_loc6_ % 10) / 10) * param3 / 20000);
      }
      
      private function operaterAffixAtt(param1:Array) : void
      {
      }
      
      private function addAttrByArr(param1:Array) : void
      {
         var _loc2_:Array = ["matrixHp","matrixMp","matrixAtk","matrixDef","matrixHit","matrixDodge","matrixCrit","matrixAddHp","matrixAddMp"];
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            this[_loc2_[_loc3_]] += param1[_loc3_];
            _loc3_++;
         }
      }
      
      private function operaterPow() : void
      {
         this.matrixPower = this.matrixHp * 0.2 + this.matrixMp * 0.3 + this.matrixAtk * 10 + this.matrixDef * 5 + this.matrixHit * 5 + this.matrixDodge * 5 + this.matrixCrit * 5 + this.matrixAddHp * 5 + this.matrixAddMp * 5;
      }
      
      public function getSummonGroupEffect(param1:Array) : Vector.<SummonGroupEffectInfo>
      {
         var _loc4_:SummonGroupInfo = null;
         var _loc5_:SummonGroupEffectInfo = null;
         var _loc2_:Vector.<SummonGroupEffectInfo> = new Vector.<SummonGroupEffectInfo>();
         var _loc3_:Array = GodGuardXMLInfo.getSummonGroupInfos();
         for each(_loc4_ in _loc3_)
         {
            _loc5_ = _loc4_.getMatchEffect(param1);
            if(_loc5_)
            {
               _loc2_.push(_loc5_);
            }
         }
         return _loc2_;
      }
      
      public function getCurrentSummonGroupEffect() : Vector.<SummonGroupEffectInfo>
      {
         var _loc4_:SummonGroupInfo = null;
         var _loc5_:SummonGroupEffectInfo = null;
         var _loc1_:Vector.<SummonGroupEffectInfo> = new Vector.<SummonGroupEffectInfo>();
         var _loc2_:Array = GodGuardXMLInfo.getSummonGroupInfos();
         var _loc3_:Array = this.getSummonIds();
         for each(_loc4_ in _loc2_)
         {
            _loc5_ = _loc4_.getMatchEffect(_loc3_);
            if(_loc5_)
            {
               _loc1_.push(_loc5_);
            }
         }
         return _loc1_;
      }
      
      public function getSummonGroupFightPower(param1:Array) : int
      {
         var _loc4_:SummonGroupEffectInfo = null;
         var _loc2_:Vector.<SummonGroupEffectInfo> = this.getSummonGroupEffect(param1);
         var _loc3_:int = 0;
         for each(_loc4_ in _loc2_)
         {
            _loc3_ += _loc4_.getFightPower();
         }
         return _loc3_;
      }
   }
}

