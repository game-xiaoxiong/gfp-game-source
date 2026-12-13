package com.gfp.core.events
{
   import flash.events.Event;
   
   public class ItemLinkEvent extends Event
   {
      
      public static const ITEM_LINK:String = "item_link";
      
      public var itemId:int;
      
      public var strengthenLv:int;
      
      public function ItemLinkEvent(param1:String, param2:int, param3:int)
      {
         this.itemId = param2;
         this.strengthenLv = param3;
         super(param1);
      }
   }
}

