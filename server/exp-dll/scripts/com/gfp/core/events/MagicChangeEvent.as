package com.gfp.core.events
{
   import flash.events.Event;
   
   public class MagicChangeEvent extends Event
   {
      
      public static const CALL_READY:String = "call_ready";
      
      public static const CALL_FIGHT:String = "call_fight";
      
      public static const CALL_FIGHT_END:String = "call_fight_end";
      
      public static const PROPERTY_CHANGE:String = "property_change";
      
      public static const STAR_INFO_CHANGE:String = "star_info_change";
      
      public static const EQUIP_CHANGE:String = "equip_change";
      
      public static const CHANGE_ITEM_COUNT_CHANGE:String = "change_item_count_change";
      
      public static const ACTIVATE:String = "role_activate";
      
      public var roleType:int;
      
      public function MagicChangeEvent(param1:String, param2:int)
      {
         this.roleType = param2;
         super(param1,false,false);
      }
   }
}

