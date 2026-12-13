package com.gfp.core.info
{
   public class SubSuitInfo
   {
      
      public var count:int;
      
      public var strength:int;
      
      public var agility:int;
      
      public var bodyQuality:int;
      
      public var stamina:int;
      
      public var atk:int;
      
      public var def:int;
      
      public var hit:int;
      
      public var dodge:int;
      
      public var crit:int;
      
      public var hp:int;
      
      public var mp:int;
      
      public var addHp:int;
      
      public var addMp:int;
      
      public var skillAtk:int;
      
      public var addPassiveSkill:int;
      
      public var equiptSkillAdditionInfo:EquiptSkillAdditionInfo;
      
      public function SubSuitInfo(param1:XML)
      {
         super();
         this.count = int(param1.@Cnt);
         this.strength = int(param1.@Strength);
         this.agility = int(param1.@Agility);
         this.bodyQuality = int(param1.@BodyQuality);
         this.stamina = int(param1.@Stamina);
         this.atk = int(param1.@Atk);
         this.def = int(param1.@Def);
         this.hit = int(param1.@Hit);
         this.dodge = int(param1.@Dodge);
         this.crit = int(param1.@Crit);
         this.hp = int(param1.@Hp);
         this.mp = int(param1.@Mp);
         this.addHp = int(param1.@AddHp);
         this.addMp = int(param1.@AddMp);
         this.skillAtk = int(param1.@SkillAtk);
         this.addPassiveSkill = int(param1.@AddPassiveSkill);
         var _loc2_:XMLList = param1.elements("CpAddition");
         if(_loc2_.length() > 0)
         {
            this.equiptSkillAdditionInfo = new EquiptSkillAdditionInfo(param1.CpAddition[0]);
         }
      }
   }
}

