package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class HeroSoulPropInfo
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
      
      public var state:int;
      
      public var lv:uint;
      
      public var exp:Number;
      
      public function HeroSoulPropInfo(param1:IDataInput = null)
      {
         super();
         if(param1)
         {
            this.userID = param1.readUnsignedInt();
            this.roleType = param1.readUnsignedInt();
            this.lv = param1.readUnsignedShort();
            this.state = param1.readByte();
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
      
      public function copySimpleInfo(param1:HeroSoulPropInfo) : void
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

