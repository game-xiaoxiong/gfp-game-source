package com.gfp.core.events
{
   import flash.events.Event;
   
   public class ResEvent extends Event
   {
      
      public static const USE_SKILLBOOK:String = "use_skillBook";
      
      private var _itemID:uint;
      
      public function ResEvent(param1:String, param2:uint = 0)
      {
         super(param1);
         this._itemID = param2;
      }
      
      public function itemID() : uint
      {
         return this._itemID;
      }
   }
}

