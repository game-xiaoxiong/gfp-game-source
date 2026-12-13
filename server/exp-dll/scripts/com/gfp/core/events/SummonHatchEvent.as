package com.gfp.core.events
{
   import flash.events.Event;
   
   public class SummonHatchEvent extends Event
   {
      
      public function SummonHatchEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
   }
}

