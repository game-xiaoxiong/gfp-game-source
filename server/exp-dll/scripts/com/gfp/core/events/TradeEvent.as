package com.gfp.core.events
{
   import flash.events.Event;
   
   public class TradeEvent extends Event
   {
      
      public static const TPAGE_UPDATE:String = "tpage_update";
      
      public static const SPAGE_UPDATE:String = "spage_update";
      
      public static const SALES_CHANGE:String = "sales_change";
      
      public static const TRADES_CHANGE:String = "trades_change";
      
      public static const UPDATE_COMPLETE:String = "update_complete";
      
      public static const STYLE_CHANGE:String = "style_change";
      
      public static const NAME_CHANGE:String = "name_change";
      
      public static const GET_ITEMLIST:String = "get_itemlist";
      
      public static const BUY_ITEM:String = "buy_item";
      
      public static const SALE_ITEM:String = "sale_item";
      
      public static const STOP_STORE:String = "stop_store";
      
      public static const CLOSE_STORE:String = "close_store";
      
      public static const BUY_FAIL:String = "buy_fail";
      
      public static const TRADE_NUM_LIMIT:String = "trade_num_limit";
      
      private var _data:*;
      
      public function TradeEvent(param1:String, param2:* = null)
      {
         super(param1);
         this._data = param2;
      }
      
      public function get data() : *
      {
         return this._data;
      }
   }
}

