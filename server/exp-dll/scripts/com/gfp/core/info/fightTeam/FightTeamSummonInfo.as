package com.gfp.core.info.fightTeam
{
   public class FightTeamSummonInfo
   {
      
      public var summonID:uint;
      
      public var growth:uint;
      
      public function FightTeamSummonInfo()
      {
         super();
      }
      
      public function get configID() : int
      {
         return int(this.summonID * 0.001) * 1000;
      }
      
      public function get level() : int
      {
         return this.summonID % 10 + 1;
      }
   }
}

