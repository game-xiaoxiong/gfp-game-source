package com.gfp.core.info
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import flash.utils.IDataInput;
   
   public class SummonPropInfo
   {
      
      public var userID:uint;
      
      public var roleType:uint;
      
      public var growRate:uint;
      
      public var strength:uint;
      
      public var agility:uint;
      
      public var qulity:uint;
      
      public var accurate:uint;
      
      private var _hp:uint;
      
      public var crit:uint;
      
      public var atk:uint;
      
      public var def:uint;
      
      public var hitRate:uint;
      
      public var dodge:uint;
      
      public var fightPower:uint;
      
      public var lv:uint;
      
      public var exp:Number;
      
      public var equips:Vector.<SingleEquipInfo>;
      
      public function SummonPropInfo(param1:IDataInput = null, param2:Boolean = false)
      {
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:SingleEquipInfo = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         super();
         if(param1)
         {
            this.userID = param1.readUnsignedInt();
            this.roleType = param1.readUnsignedInt();
            this.lv = param1.readUnsignedShort();
            _loc3_ = param1.readUnsignedInt();
            _loc4_ = param1.readUnsignedInt();
            this.exp = (_loc3_ << 32) + _loc4_;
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
            if(param2)
            {
               this.equips = new Vector.<SingleEquipInfo>();
               _loc5_ = param1.readInt();
               _loc6_ = 0;
               while(_loc6_ < _loc5_)
               {
                  _loc7_ = new SingleEquipInfo();
                  _loc7_.itemID = param1.readUnsignedInt();
                  _loc7_.leftTime = param1.readUnsignedInt();
                  _loc7_.duration = param1.readUnsignedInt();
                  _loc7_.strengthenLV = param1.readUnsignedInt();
                  _loc7_.strengthenLV > 15 && (_loc7_.strengthenLV = 15);
                  _loc7_.jewelrys = [];
                  _loc8_ = 0;
                  while(_loc8_ < 5)
                  {
                     _loc9_ = int(param1.readUnsignedInt());
                     _loc7_.jewelrys.push(_loc9_);
                     _loc8_++;
                  }
                  _loc7_.gotTimeInSecond = param1.readUnsignedInt();
                  _loc7_.endTimeInSecond = param1.readUnsignedInt();
                  _loc7_.skillID = param1.readUnsignedInt();
                  _loc7_.skillRate = param1.readUnsignedInt();
                  _loc7_.isEquiped = param1.readUnsignedInt() == 1;
                  _loc7_.level = ItemXMLInfo.getUserLevel(_loc7_.itemID);
                  _loc7_.legendValue1 = param1.readUnsignedInt();
                  _loc7_.legendValue2 = param1.readUnsignedInt();
                  _loc7_.legendValue3 = param1.readUnsignedInt();
                  _loc7_.gildSkillID = param1.readUnsignedInt();
                  this.equips.push(_loc7_);
                  _loc6_++;
               }
            }
         }
      }
      
      public function readForMapIn(param1:IDataInput) : void
      {
         if(param1)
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
      }
      
      public function copySimpleInfo(param1:SummonPropInfo) : void
      {
         this.growRate = param1.growRate;
         this.strength = param1.strength;
         this.agility = param1.agility;
         this.qulity = param1.qulity;
         this.accurate = param1.accurate;
         this.hp = param1.hp;
         this.crit = param1.crit;
         this.atk = param1.atk;
         this.def = param1.def;
         this.hitRate = param1.hitRate;
         this.dodge = param1.dodge;
         this.fightPower = param1.fightPower;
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

