package com.gfp.core.info.fight
{
   public class PointEffectConfigInfo
   {
      
      public var effectID:uint;
      
      public var duration:uint;
      
      public function PointEffectConfigInfo(param1:XML = null)
      {
         super();
         if(param1)
         {
            this.effectID = uint(param1.@id);
            this.duration = uint(param1.@duration);
         }
      }
   }
}

