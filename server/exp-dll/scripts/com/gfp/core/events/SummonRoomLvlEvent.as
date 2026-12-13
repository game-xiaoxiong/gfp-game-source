package com.gfp.core.events
{
   import flash.events.Event;
   
   public class SummonRoomLvlEvent extends Event
   {
      
      public static const LVL_UP:String = "SUMMON_ROOM_LVLUP";
      
      public var lvl:uint;
      
      public function SummonRoomLvlEvent(param1:String, param2:uint)
      {
         this.lvl = param2;
         super(param1);
      }
   }
}

