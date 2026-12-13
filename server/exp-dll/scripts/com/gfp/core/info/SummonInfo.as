package com.gfp.core.info
{
   import com.gfp.core.config.xml.SummonXMLInfo;
   import com.gfp.core.info.fight.SkillInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.utils.SummonStateType;
   import com.gfp.core.utils.TimeUtil;
   import flash.geom.Point;
   import flash.utils.IDataInput;
   
   public class SummonInfo
   {
      
      public static const MAX_RAGE:uint = 100;
      
      public static const BASE_HP:uint = 80;
      
      public static const PER_HP:Array = [40,30,50];
      
      public static const BASE_ATK:uint = 80;
      
      public static const PER_ATK:Array = [25,40,10];
      
      public static const BASE_CRIT:uint = 12;
      
      public static const PER_CRIT:Array = [3,3,0];
      
      public static const BASE_HITRATE:uint = 20;
      
      public static const PER_HITRATE:Array = [5,0,0];
      
      public static const BASE_DEF:uint = 120;
      
      public static const PER_DEF:Array = [35,25,53];
      
      public static const BASE_DODGE:uint = 80;
      
      public static const PER_DODGE:Array = [0,0,0];
      
      public static const BASE_QULITY:uint = 32;
      
      public static const PER_QULITY:Array = [11,9,15];
      
      public static const BASE_STRENGTH:uint = 32;
      
      public static const PER_STRENGTH:Array = [8,12,4];
      
      public static const BASE_AGILITY:uint = 8;
      
      public static const PER_AGILITY:Array = [2,1,1];
      
      public static const BASE_ACCURATE:uint = 4;
      
      public static const PER_ACCURATE:Array = [1,1,1];
      
      public static const MAX_GENES_ATK:Array = [1697,1872,1522];
      
      public static const MAX_GENES_HP:Array = [2985,2810,3160];
      
      private var _roleID:uint;
      
      public var uniqueID:uint;
      
      public var stageID:uint;
      
      public var lv:uint;
      
      public var nick:String = "";
      
      public var rage:uint;
      
      private var _exp:Number;
      
      private var _closety:uint;
      
      private var _isTurnBack:Boolean = true;
      
      public var bFollow:Boolean;
      
      public var skillClosed:Array;
      
      public var deleteID:uint;
      
      public var succFlg:Boolean;
      
      private var _state:int;
      
      public var troop:uint;
      
      public var props:SummonPropInfo;
      
      public var masterID:uint;
      
      public var pos:Point;
      
      private var _hp:uint;
      
      public var hpMax:uint;
      
      public var mp:uint;
      
      public var mpMax:uint = 100;
      
      public var serverSpeed:uint;
      
      private var _skillList:Array;
      
      private var _summonType:uint;
      
      public var quality:uint = 1;
      
      public var genesAtk:uint;
      
      public var genesHp:uint;
      
      public var genesSkillList:Array;
      
      public var skillLearn:Array = [];
      
      public var enchantedInfos:Vector.<EnchantedInfo>;
      
      public var equips:Vector.<SingleEquipInfo>;
      
      public var tempEquips:Vector.<SingleEquipInfo>;
      
      public var summonState:int;
      
      public var subSummonState:int;
      
      public var resClaimTimeSec:Number;
      
      private var _direction:uint;
      
      public function SummonInfo(param1:IDataInput = null)
      {
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         super();
         if(param1)
         {
            this.uniqueID = param1.readUnsignedInt();
            this.roleID = param1.readUnsignedInt();
            this.nick = param1.readUTFBytes(16);
            this.lv = param1.readUnsignedShort();
            this.mp = param1.readUnsignedShort();
            _loc2_ = param1.readUnsignedInt();
            _loc3_ = param1.readUnsignedInt();
            this.exp = (_loc2_ << 32) + _loc3_;
         }
      }
      
      public function get exp() : Number
      {
         return this._exp;
      }
      
      public function set exp(param1:Number) : void
      {
         this._exp = param1;
      }
      
      public function readForLogin(param1:IDataInput) : void
      {
         this.uniqueID = param1.readUnsignedInt();
         this.roleID = param1.readUnsignedInt();
         this.lv = param1.readUnsignedShort();
         this.nick = param1.readUTFBytes(16);
         this.mp = param1.readUnsignedShort();
         var _loc2_:uint = param1.readUnsignedInt();
         var _loc3_:uint = param1.readUnsignedInt();
         this.exp = (_loc2_ << 32) + _loc3_;
         this.state = param1.readByte();
         this.bFollow = this.state == 1;
      }
      
      public function readForActorList(param1:IDataInput) : void
      {
         this.uniqueID = param1.readUnsignedInt();
         this.roleID = param1.readUnsignedInt();
         this.nick = param1.readUTFBytes(16);
         this.lv = param1.readUnsignedShort();
         this.mp = param1.readUnsignedShort();
         var _loc2_:uint = param1.readUnsignedInt();
         var _loc3_:uint = param1.readUnsignedInt();
         this.exp = (_loc2_ << 32) + _loc3_;
         this.skillClosed = new Array();
         this.state = param1.readByte();
         this.bFollow = this.state == 1;
         this.isTurnBack = param1.readUnsignedInt() == 1;
         this.closety = param1.readUnsignedInt();
         this.quality = param1.readUnsignedInt();
         this.genesAtk = param1.readUnsignedInt();
         this.genesHp = param1.readUnsignedInt();
         this.readEnchantedInfos(param1);
         this.readSkills(param1);
         var _loc4_:int = int(param1.readUnsignedShort());
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            this.skillClosed.push(param1.readUnsignedInt());
            _loc5_++;
         }
      }
      
      public function isSkillLearn(param1:int, param2:int) : Boolean
      {
         var _loc3_:SummonSkillInfo = null;
         for each(_loc3_ in this.skillLearn)
         {
            if(_loc3_.skillID == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function readForSimple(param1:IDataInput) : void
      {
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         var _loc7_:SummonSkillInfo = null;
         this.uniqueID = param1.readUnsignedInt();
         this.roleID = param1.readUnsignedInt();
         this.lv = param1.readUnsignedShort();
         var _loc2_:uint = param1.readUnsignedInt();
         var _loc3_:uint = param1.readUnsignedInt();
         this.exp = (_loc2_ << 32) + _loc3_;
         this.nick = param1.readUTFBytes(16);
         this.state = param1.readByte();
         this.bFollow = this.state == 1;
         this.isTurnBack = param1.readUnsignedInt() == 1;
         this.closety = param1.readUnsignedInt();
         this.quality = param1.readUnsignedInt();
         this.genesAtk = param1.readUnsignedInt();
         this.genesHp = param1.readUnsignedInt();
         this.props = new SummonPropInfo();
         this.props.readForMapIn(param1);
         this.readEnchantedInfos(param1);
         _loc4_ = param1.readUnsignedInt();
         this.skillList = new Array();
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            this.skillList.push(new SummonSkillInfo(param1));
            _loc5_++;
         }
         this.genesSkillList = new Array();
         _loc4_ = param1.readUnsignedInt();
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = param1.readUnsignedInt();
            _loc7_ = new SummonSkillInfo();
            _loc7_.skillID = _loc6_;
            _loc7_.skillLV = 1;
            this.genesSkillList.push(_loc7_);
            _loc5_++;
         }
      }
      
      public function readSkills(param1:IDataInput) : void
      {
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         var _loc6_:SummonSkillInfo = null;
         var _loc7_:uint = 0;
         var _loc8_:SummonSkillInfo = null;
         var _loc9_:SkillInfo = null;
         var _loc10_:SummonSkillInfo = null;
         this.genesSkillList = new Array();
         this.skillList = new Array();
         this.skillLearn = new Array();
         _loc2_ = param1.readUnsignedInt();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc7_ = param1.readUnsignedInt();
            _loc8_ = new SummonSkillInfo();
            _loc8_.skillID = _loc7_;
            _loc8_.skillLV = 1;
            this.genesSkillList.push(_loc8_);
            _loc3_++;
         }
         _loc2_ = param1.readUnsignedInt();
         var _loc4_:Array = SummonXMLInfo.getSkillListByType(this.roleID);
         var _loc5_:Boolean = false;
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc8_ = new SummonSkillInfo(param1);
            _loc5_ = false;
            for each(_loc9_ in _loc4_)
            {
               if(_loc9_.id == _loc8_.skillID && _loc9_.needLearn)
               {
                  _loc5_ = true;
                  break;
               }
            }
            if(_loc5_)
            {
               this.skillLearn.push(_loc8_);
            }
            else
            {
               this.skillList.push(_loc8_);
            }
            _loc3_++;
         }
         for each(_loc6_ in this.skillLearn)
         {
            for each(_loc9_ in _loc4_)
            {
               if(_loc9_.replaceSKill != 0 && _loc9_.replaceSKill == _loc6_.skillID)
               {
                  for each(_loc10_ in this.skillLearn)
                  {
                     if(_loc10_.skillID == _loc9_.id)
                     {
                        this.skillLearn.splice(this.skillLearn.indexOf(_loc6_),1);
                     }
                  }
               }
            }
         }
      }
      
      public function readForShow(param1:IDataInput) : void
      {
         this.uniqueID = param1.readUnsignedInt();
         this.roleID = param1.readUnsignedInt();
         this.quality = param1.readUnsignedInt();
         this.lv = param1.readUnsignedInt();
         this.nick = param1.readUTFBytes(16);
      }
      
      public function readForStage(param1:IDataInput) : void
      {
         this.uniqueID = param1.readUnsignedInt();
         this.stageID = param1.readUnsignedInt();
         this.roleID = param1.readUnsignedInt();
         this.nick = param1.readUTFBytes(16);
         this.lv = param1.readUnsignedShort();
         this.mp = param1.readUnsignedShort();
         var _loc2_:uint = param1.readUnsignedInt();
         var _loc3_:uint = param1.readUnsignedInt();
         this.exp = (_loc2_ << 32) + _loc3_;
         this.rage = param1.readUnsignedShort();
      }
      
      public function readForBorn(param1:IDataInput) : void
      {
         var _loc7_:uint = 0;
         var _loc8_:SummonSkillInfo = null;
         var _loc2_:uint = param1.readUnsignedInt();
         this.succFlg = _loc2_ == 0;
         this.deleteID = param1.readUnsignedInt();
         this.roleID = param1.readUnsignedInt();
         this.uniqueID = param1.readUnsignedInt();
         this.lv = param1.readUnsignedShort();
         var _loc3_:uint = param1.readUnsignedInt();
         var _loc4_:uint = param1.readUnsignedInt();
         this.exp = (_loc3_ << 32) + _loc4_;
         this.mp = param1.readUnsignedShort();
         this.nick = param1.readUTFBytes(16);
         this.state = param1.readByte();
         this.quality = param1.readUnsignedInt();
         this.genesAtk = param1.readUnsignedInt();
         this.genesHp = param1.readUnsignedInt();
         this.props = new SummonPropInfo();
         this.props.readForMapIn(param1);
         this.readEnchantedInfos(param1);
         this.skillList = [];
         this.genesSkillList = new Array();
         var _loc5_:uint = param1.readUnsignedInt();
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = param1.readUnsignedInt();
            _loc8_ = new SummonSkillInfo();
            _loc8_.skillID = _loc7_;
            _loc8_.skillLV = 1;
            this.genesSkillList.push(_loc8_);
            _loc6_++;
         }
      }
      
      public function readForHome(param1:IDataInput) : void
      {
         this.roleID = param1.readUnsignedInt();
         this.uniqueID = param1.readUnsignedInt();
         this.lv = param1.readUnsignedShort();
         this.nick = param1.readUTFBytes(16);
         this.state = param1.readByte();
         this.bFollow = this.state == 1;
      }
      
      public function readForEmpty(param1:SummonPropInfo) : void
      {
         if(param1)
         {
            this.roleID = param1.roleType;
            this.lv = param1.lv;
            this.mp = 0;
            this.exp = param1.exp;
            this.skillClosed = new Array();
            this.skillList = new Array();
            this.state = 0;
            this.bFollow = false;
            this.props = new SummonPropInfo();
         }
      }
      
      public function readForEmptyBySummonList(param1:int) : void
      {
         this.uniqueID = 0;
         this._summonType = param1;
         if(SummonXMLInfo.isEnchantedSummon(param1))
         {
            this.roleID = param1 + 4;
         }
         else
         {
            this.roleID = param1 + 1;
         }
         this.nick = SummonXMLInfo.getName(param1);
         this.lv = 1;
         this.mp = 0;
         this.exp = 0;
         this.skillClosed = new Array();
         this.skillList = new Array();
         this.state = 0;
         this.bFollow = false;
         this.props = new SummonPropInfo();
         this.genesSkillList = new Array();
      }
      
      public function get roleID() : uint
      {
         return this._roleID;
      }
      
      public function set roleID(param1:uint) : void
      {
         this._roleID = param1;
      }
      
      public function updateSkill(param1:uint, param2:SummonSkillInfo) : void
      {
         var _loc3_:uint = 0;
         var _loc4_:SummonSkillInfo = null;
         if(param1 == 0)
         {
            this.skillList.unshift(param2);
         }
         else
         {
            _loc3_ = 0;
            while(_loc3_ < this.skillList.length)
            {
               _loc4_ = this.skillList[_loc3_] as SummonSkillInfo;
               if(_loc4_.skillID == param1)
               {
                  this.skillList[_loc3_] = param2;
                  break;
               }
               _loc3_++;
            }
         }
      }
      
      public function getMaxEnergyValue() : uint
      {
         var _loc1_:SummonSkillInfo = null;
         for each(_loc1_ in this.skillList)
         {
            if(_loc1_.skillID == 4029011)
            {
               return 100 + _loc1_.skillLV * 10;
            }
         }
         return 100;
      }
      
      public function get state() : int
      {
         return this._state;
      }
      
      public function set state(param1:int) : void
      {
         if(this._state == SummonStateType.STATE_HOOME)
         {
            this._state = SummonStateType.STATE_BAG;
         }
         this._state = param1;
      }
      
      public function get summonType() : uint
      {
         if(this._summonType != 0)
         {
            return this._summonType;
         }
         return SummonXMLInfo.getSummonType(this.roleID);
      }
      
      public function get summonFuncType() : uint
      {
         return SummonXMLInfo.getSummonFuncType(this.roleID);
      }
      
      public function get gradation() : uint
      {
         return SummonXMLInfo.getGradation(this.roleID);
      }
      
      public function get stageTitle() : String
      {
         return SummonXMLInfo.getStageTitle(this.roleID);
      }
      
      protected function readEnchantedInfos(param1:IDataInput) : void
      {
         var _loc4_:EnchantedInfo = null;
         this.enchantedInfos = new Vector.<EnchantedInfo>();
         var _loc2_:int = int(param1.readUnsignedInt());
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new EnchantedInfo();
            _loc4_.type = param1.readUnsignedInt();
            _loc4_.attackPropertyValue = param1.readUnsignedInt();
            _loc4_.defensePropertyValue = param1.readUnsignedInt();
            if(_loc4_.type > 0)
            {
               this.enchantedInfos.push(_loc4_);
            }
            _loc3_++;
         }
      }
      
      public function get closety() : uint
      {
         return this._closety;
      }
      
      public function set closety(param1:uint) : void
      {
         this._closety = param1;
      }
      
      public function get isTurnBack() : Boolean
      {
         return this._isTurnBack;
      }
      
      public function set isTurnBack(param1:Boolean) : void
      {
         this._isTurnBack = param1;
      }
      
      public function get curBorn() : uint
      {
         return this.genesAtk + this.genesHp;
      }
      
      public function get direction() : uint
      {
         return this._direction;
      }
      
      public function set direction(param1:uint) : void
      {
         this._direction = param1;
      }
      
      public function get skillList() : Array
      {
         return this._skillList;
      }
      
      public function set skillList(param1:Array) : void
      {
         this._skillList = param1;
      }
      
      public function isBreaken() : Boolean
      {
         if(this.quality >= SummonStateType.PERFECT_QUALITY)
         {
            return true;
         }
         return false;
      }
      
      public function get hp() : uint
      {
         return this._hp;
      }
      
      public function set hp(param1:uint) : void
      {
         this._hp = param1;
      }
      
      public function hasEquip() : Boolean
      {
         if(Boolean(this.equips) && Boolean(this.equips.length > 0) || Boolean(this.tempEquips) && Boolean(this.tempEquips.length > 0))
         {
            return true;
         }
         return false;
      }
      
      public function inResCD() : Boolean
      {
         if(this.subSummonState != 9)
         {
            return false;
         }
         var _loc1_:SummonConfigInfo = SummonXMLInfo.getSummonConfigInfoBySummonType(this.roleID);
         if(_loc1_.summonFuncType != 4)
         {
            return false;
         }
         if(isNaN(this.resClaimTimeSec) || this.resClaimTimeSec == 0)
         {
            return false;
         }
         return TimeUtil.getServerSecond() - this.resClaimTimeSec < _loc1_.outItemsCd * 60;
      }
   }
}

