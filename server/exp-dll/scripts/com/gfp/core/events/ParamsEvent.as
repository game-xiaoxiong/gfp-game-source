package com.gfp.core.events
{
   import flash.events.Event;
   
   public class ParamsEvent extends Event
   {
      
      public static const ITEM_CLICK:String = "item_click";
      
      public static const ITEM_CLICK_PAGE:String = "item_click_page";
      
      public static const SHEN_TONG_SETED:String = "shenTongSeted";
      
      private var _params:*;
      
      public function ParamsEvent(param1:String, param2:* = null)
      {
         super(param1);
         this._params = param2;
      }
      
      public function get params() : *
      {
         return this._params;
      }
   }
}

