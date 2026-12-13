package com.mmc.events
{
   import flash.events.Event;
   
   public class MmcEvent extends Event
   {
      
      public static const DRAWING:String = "drawing";
      
      public static const DRAWED:String = "drawed";
      
      public function MmcEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
   }
}

