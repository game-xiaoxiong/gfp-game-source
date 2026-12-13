package com.gfp.core.events
{
   import flash.events.Event;
   
   public class PickItemEvent extends Event
   {
      
      public static const PICK_UP_ITEM:String = "pick_up_item";
      
      public var itemID:uint;
      
      public function PickItemEvent(param1:String, param2:uint)
      {
         this.itemID = param2;
         super(param1);
      }
   }
}

