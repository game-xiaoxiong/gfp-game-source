package com.gfp.core.events
{
   import flash.events.Event;
   
   public class UserItemEvent extends Event
   {
      
      public static const SORT_ITEM_GET:String = "sortItemGet";
      
      public static const USE_MEDICINE:String = "useMedicine";
      
      public static const USE_ACTIVITY_ITEM:String = "use_activity_item";
      
      public static const EQUIP_ADD:String = "equip_add";
      
      public static const ITEM_ADD:String = "item_add";
      
      public static const ITEM_REMOVE:String = "item_remove";
      
      public static const ITEM_DROP:String = "item_drop";
      
      public static const ITEM_DROP_COMPLETE:String = "item_drop_complete";
      
      public static const ITEM_SELECTED:String = "item_selected";
      
      public static const FISH_PANEL_BEGIN:String = "fish_begin";
      
      public static const FISH_PAENL_END:String = "fish_end";
      
      public static const ITEM_DETAIL:String = "item_detail";
      
      public static const EQUIP_SYNC:String = "equip_sync";
      
      private var _param:Object;
      
      public function UserItemEvent(param1:String, param2:Object, param3:Boolean = false, param4:Boolean = false)
      {
         this._param = param2;
         super(param1,param3,param4);
      }
      
      public function get param() : Object
      {
         return this._param;
      }
   }
}

