package com.gfp.core.events
{
   import flash.events.Event;
   
   public class BetterSummonSelectEvent extends Event
   {
      
      public static const SELECT_ITEM:String = "select_item";
      
      private var _summonId:int;
      
      public function BetterSummonSelectEvent(param1:String, param2:int)
      {
         super(param1);
         this._summonId = param2;
      }
      
      public function get summonId() : int
      {
         return this._summonId;
      }
   }
}

