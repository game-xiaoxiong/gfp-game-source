package com.gfp.module.app.bag.events
{
   import flash.events.Event;
   
   public class BagTypeEvent extends Event
   {
      
      public static const SUMMON_EQUIP_SELECT:String = "summonEquipSelect";
      
      public static const EQUIP_SELECT:String = "equipSelect";
      
      public static const ITEM_SELECT:String = "itemSelect";
      
      public static const MATERIALS_SELECT:String = "materialsSelect";
      
      public static const FASHION_SELECT:String = "fashion_select";
      
      public static const BAG_DATA_UPDATE:String = "bagDataUpdate";
      
      private var _sorts:String;
      
      public function BagTypeEvent(type:String, sorts:String)
      {
         super(type);
         this._sorts = sorts;
      }
      
      public function get sorts() : String
      {
         return this._sorts;
      }
   }
}

