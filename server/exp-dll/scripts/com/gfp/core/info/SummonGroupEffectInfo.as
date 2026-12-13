package com.gfp.core.info
{
   public class SummonGroupEffectInfo
   {
      
      public var groupId:int;
      
      public var count:int;
      
      public var hp:int;
      
      public var hpLevel:int;
      
      public var mp:int;
      
      public var mpLevel:int;
      
      public var atk:int;
      
      public var atkLevel:int;
      
      public var def:int;
      
      public var defLevel:int;
      
      public var hit:int;
      
      public var hitLevel:int;
      
      public var dodge:int;
      
      public var dodgeLevel:int;
      
      public var crit:int;
      
      public var critLevel:int;
      
      public function SummonGroupEffectInfo()
      {
         super();
      }
      
      public function getFightPower() : int
      {
         return this.atk + this.def * 0.25 + this.crit * 0.5 + this.dodge * 0.5 + this.hit * 0.5 + this.hp / 14 + this.mp * 0.25;
      }
      
      public function add(param1:SummonGroupEffectInfo) : SummonGroupEffectInfo
      {
         var _loc2_:SummonGroupEffectInfo = new SummonGroupEffectInfo();
         _loc2_.atk = this.atk + param1.atk;
         _loc2_.def = this.def + param1.def;
         _loc2_.crit = this.crit + param1.crit;
         _loc2_.dodge = this.dodge + param1.dodge;
         _loc2_.hit = this.hit + param1.hit;
         _loc2_.hp = this.hp + param1.hp;
         _loc2_.mp = this.mp + param1.mp;
         return _loc2_;
      }
      
      public function isEmpty() : Boolean
      {
         if(this.atk == 0 && this.def == 0 && this.crit == 0 && this.dodge == 0 && this.hit == 0 && this.hp == 0 && this.mp == 0)
         {
            return true;
         }
         return false;
      }
   }
}

