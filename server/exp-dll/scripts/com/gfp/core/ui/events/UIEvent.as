package com.gfp.core.ui.events
{
   import flash.events.Event;
   
   public class UIEvent extends Event
   {
      
      public static const BUTTON_GROUP_CHANGE_SELECTEC_BTN:String = "BUTTON_GROUP_CHANGE_SELECTEC_BTN";
      
      public static const SCROLLBAR_SCROLL:String = "SCROLLBAR_SCROLL";
      
      public static const PAGE_CHANGE:String = "page_Change";
      
      public static const OPEN_MODULE:String = "open_module";
      
      public static const CLOSE_MODULE:String = "close_module";
      
      public static const OPEN_NPC:String = "open_npc";
      
      private var _data:Object;
      
      public function UIEvent(param1:String, param2:Object = null, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         this._data = param2;
      }
      
      public function get data() : Object
      {
         return this._data;
      }
   }
}

