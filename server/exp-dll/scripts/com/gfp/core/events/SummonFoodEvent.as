package com.gfp.core.events
{
   import flash.events.Event;
   
   public class SummonFoodEvent extends Event
   {
      
      public static const SUMMON_FOOD_ITEM:String = "summon_food_item";
      
      public static const SUMMON_FEED:String = "summon_feed";
      
      public var itemId:int;
      
      public function SummonFoodEvent(param1:String, param2:int, param3:Boolean = false, param4:Boolean = false)
      {
         this.itemId = param2;
         super(param1,param3,param4);
      }
   }
}

