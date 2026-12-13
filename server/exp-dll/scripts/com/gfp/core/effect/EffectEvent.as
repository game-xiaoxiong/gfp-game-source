package com.gfp.core.effect
{
   import flash.events.Event;
   
   public class EffectEvent extends Event
   {
      
      public static const EFFECT_START:String = "effect_start";
      
      public static const EFFECT_END:String = "effect_end";
      
      public static const EFFECT_STOP:String = "effect_stop";
      
      public function EffectEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
   }
}

