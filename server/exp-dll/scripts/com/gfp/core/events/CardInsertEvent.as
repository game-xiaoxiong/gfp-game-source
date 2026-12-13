package com.gfp.core.events
{
   import com.gfp.core.info.CardInfo;
   import flash.events.Event;
   
   public class CardInsertEvent extends Event
   {
      
      public static const CARD_INSERT:String = "card_insert";
      
      public var info:CardInfo;
      
      public function CardInsertEvent(param1:String, param2:CardInfo, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         this.info = param2;
      }
   }
}

