package com.gfp.core.info.fight
{
   public class SkillAddDamageLevelInfo
   {
      
      public var damageArr:Array;
      
      public function SkillAddDamageLevelInfo(param1:XML)
      {
         super();
         this.damageArr = new Array();
         this.damageArr.push(uint(param1.@damage1));
         this.damageArr.push(uint(param1.@damage2));
         this.damageArr.push(uint(param1.@damage3));
         this.damageArr.push(uint(param1.@damage4));
         this.damageArr.push(uint(param1.@damage5));
      }
   }
}

