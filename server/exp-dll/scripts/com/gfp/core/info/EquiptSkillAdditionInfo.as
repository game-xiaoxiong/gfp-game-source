package com.gfp.core.info
{
   public class EquiptSkillAdditionInfo
   {
      
      public var skillID:int;
      
      public var cutCD:int;
      
      public var cutMp:int;
      
      public var attrDmg:int;
      
      public var extraDmg:int;
      
      public function EquiptSkillAdditionInfo(param1:XML)
      {
         super();
         this.skillID = param1.@SkillID;
         this.cutCD = param1.@CutCD;
         this.cutMp = param1.@CutMp;
         this.attrDmg = param1.@AttrDmg;
         this.extraDmg = param1.@ExtraDmg;
      }
   }
}

