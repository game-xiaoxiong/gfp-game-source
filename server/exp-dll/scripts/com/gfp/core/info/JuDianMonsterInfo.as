package com.gfp.core.info
{
   public class JuDianMonsterInfo
   {
      
      public var id:int;
      
      public var name:String;
      
      public var viewId:int;
      
      public var duration:int;
      
      public var atk:int;
      
      public var hp:int;
      
      public function JuDianMonsterInfo()
      {
         super();
      }
      
      public function get dps() : int
      {
         return this.hp * 1000 / this.duration;
      }
   }
}

