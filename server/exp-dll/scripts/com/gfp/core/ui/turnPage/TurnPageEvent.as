package com.gfp.core.ui.turnPage
{
   import flash.events.Event;
   
   public class TurnPageEvent extends Event
   {
      
      public static const TURN_PAGE_CLICK:String = "TurnPageClick";
      
      private var _currentPage:uint = 1;
      
      public function TurnPageEvent(param1:String, param2:uint, param3:Boolean = false, param4:Boolean = false)
      {
         this._currentPage = param2;
         super(param1,param3,param4);
      }
      
      public function get currentPage() : uint
      {
         return this._currentPage;
      }
   }
}

