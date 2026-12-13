package com.gfp.core.info
{
   import com.gfp.core.config.xml.HeroSoulXMLInfo;
   import flash.geom.Point;
   import flash.utils.IDataInput;
   
   public class HeroSoulInfo
   {
      
      public var uniqueID:uint;
      
      public var stageID:uint;
      
      public var lv:uint;
      
      public var nick:String = "";
      
      public var rage:uint;
      
      public var bFollow:Boolean;
      
      public var deleteID:uint;
      
      public var succFlg:Boolean;
      
      private var _state:int;
      
      public var masterID:uint;
      
      public var pos:Point;
      
      private var _hp:uint;
      
      public var roleID:uint;
      
      public var growRate:uint;
      
      public var strength:uint;
      
      public var agility:uint;
      
      public var qulity:uint;
      
      public var accurate:uint;
      
      public var crit:uint;
      
      public var atk:uint;
      
      public var def:uint;
      
      public var hitRate:uint;
      
      public var dodge:uint;
      
      public var fightPower:uint;
      
      public var hpSoul:int;
      
      public var atkSoul:int;
      
      public var defSoul:int;
      
      public var hitSoul:int;
      
      public var dodgeSoul:int;
      
      public var critSoul:int;
      
      public var hpMax:uint;
      
      public var mp:uint;
      
      public var mpMax:uint = 100;
      
      public var serverSpeed:uint;
      
      private var _skillList:Array;
      
      private var _soulType:uint;
      
      public var quality:uint = 1;
      
      public var skillLearn:Array = [];
      
      public var soulState:int;
      
      private var _direction:uint;
      
      public function HeroSoulInfo(param1:IDataInput = null)
      {
         super();
         if(param1)
         {
            this.uniqueID = param1.readUnsignedInt();
            this.roleID = param1.readUnsignedInt();
            this.state = param1.readByte();
            this.lv = param1.readUnsignedShort();
            this.readProperty(param1);
         }
      }
      
      public function readProperty(param1:IDataInput) : void
      {
         this.growRate = param1.readUnsignedInt();
         this.strength = param1.readUnsignedInt();
         this.agility = param1.readUnsignedInt();
         this.qulity = param1.readUnsignedInt();
         this.accurate = param1.readUnsignedInt();
         this.hp = param1.readUnsignedInt();
         this.crit = param1.readUnsignedInt();
         this.atk = param1.readUnsignedInt();
         this.def = param1.readUnsignedInt();
         this.hitRate = param1.readUnsignedInt();
         this.dodge = param1.readUnsignedInt();
         this.fightPower = param1.readUnsignedInt();
      }
      
      public function readFineSoul(param1:IDataInput) : void
      {
         this.hpSoul = param1.readInt();
         this.atkSoul = param1.readInt();
         this.defSoul = param1.readInt();
         this.hitSoul = param1.readInt();
         this.dodgeSoul = param1.readInt();
         this.critSoul = param1.readInt();
      }
      
      public function getTotalFineSoul() : int
      {
         return this.hpSoul + this.atkSoul + this.defSoul + this.hitSoul + this.dodgeSoul + this.critSoul;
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
         this.state = param1.readByte();
         this.bFollow = this.state == 1;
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
      
      public function readForBorn(param1:IDataInput) : void
      {
         var _loc2_:uint = param1.readUnsignedInt();
         this.succFlg = _loc2_ == 0;
         this.roleID = param1.readUnsignedInt();
         this.uniqueID = param1.readUnsignedInt();
         this.lv = param1.readUnsignedShort();
         this.state = param1.readByte();
         this.skillList = [];
         this.readProperty(param1);
      }
      
      public function readForEmptyBySummonList(param1:int) : void
      {
         this.uniqueID = 0;
         this._soulType = param1;
         this.roleID = param1 + 1;
         this.nick = HeroSoulXMLInfo.getName(param1);
         this.lv = 1;
         this.mp = 0;
         this.skillList = new Array();
         this.state = 0;
         this.bFollow = false;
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
      
      public function get state() : int
      {
         return this._state;
      }
      
      public function set state(param1:int) : void
      {
         this._state = param1;
      }
      
      public function get soulType() : uint
      {
         if(this._soulType != 0)
         {
            return this._soulType;
         }
         return HeroSoulXMLInfo.getSoulType(this.roleID);
      }
      
      public function get gradation() : uint
      {
         return HeroSoulXMLInfo.getGradation(this.roleID);
      }
      
      public function get stageTitle() : String
      {
         return HeroSoulXMLInfo.getStageTitle(this.roleID);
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
      
      public function get hp() : uint
      {
         return this._hp;
      }
      
      public function set hp(param1:uint) : void
      {
         this._hp = param1;
      }
   }
}

