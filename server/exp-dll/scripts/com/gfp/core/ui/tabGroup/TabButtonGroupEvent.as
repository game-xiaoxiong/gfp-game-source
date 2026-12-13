package com.gfp.core.ui.tabGroup
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   public class TabButtonGroupEvent extends Event
   {
      
      public static const BUTTON_CLICK:String = "tabButtonGroupEventClick";
      
      private var _clickTarget:MovieClip;
      
      public function TabButtonGroupEvent(param1:String, param2:MovieClip, param3:Boolean = false, param4:Boolean = false)
      {
         this._clickTarget = param2;
         super(param1,param3,param4);
      }
      
      public function get clickTarget() : MovieClip
      {
         return this._clickTarget;
      }
   }
}

