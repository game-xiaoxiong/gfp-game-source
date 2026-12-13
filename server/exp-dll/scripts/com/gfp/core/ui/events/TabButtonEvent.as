package com.gfp.core.ui.events
{
   import flash.events.Event;
   
   public class TabButtonEvent extends Event
   {
      
      public static const TABBUTTON_CLICK:String = "tabButton_click";
      
      private var _tabIndex:int;
      
      public function TabButtonEvent(param1:String, param2:int = 0)
      {
         super(param1);
         this._tabIndex = param2;
      }
      
      public function get tabIndex() : int
      {
         return this._tabIndex;
      }
   }
}

