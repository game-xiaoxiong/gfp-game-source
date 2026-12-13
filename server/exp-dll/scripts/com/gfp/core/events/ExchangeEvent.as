package com.gfp.core.events
{
   import com.gfp.core.info.ActivityExchangeAwardInfo;
   import flash.events.Event;
   
   public class ExchangeEvent extends Event
   {
      
      public static const EXCHANGE_COMPLETE:String = "exchange_complete";
      
      public static const BATCH_EXCHANGE_COMPLETE:String = "batch_exchange_complete";
      
      private var _info:ActivityExchangeAwardInfo;
      
      public function ExchangeEvent(param1:String, param2:ActivityExchangeAwardInfo)
      {
         super(param1);
         this._info = param2;
      }
      
      public function get info() : ActivityExchangeAwardInfo
      {
         return this._info;
      }
   }
}

