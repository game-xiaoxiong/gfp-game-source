package com.gfp.core.info.fight
{
   public class SkillExtraEffectInfo
   {
      
      public var name:String;
      
      public var delay:int;
      
      public var duration:int;
      
      public var params:String;
      
      public function SkillExtraEffectInfo(param1:XML = null)
      {
         super();
         if(param1)
         {
            this.name = param1.@name;
            this.delay = int(param1.@delay);
            this.duration = int(param1.@duration);
            this.params = param1.@params;
         }
      }
   }
}

