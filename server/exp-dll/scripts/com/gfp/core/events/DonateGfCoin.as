package com.gfp.core.events
{
   import flash.events.Event;
   
   public class DonateGfCoin extends Event
   {
      
      public static const DONATECOIN:String = "donateCoin";
      
      private var _coinNum:uint;
      
      public function DonateGfCoin(param1:String, param2:uint)
      {
         super(param1);
         this._coinNum = param2;
      }
      
      public function get coinNum() : uint
      {
         return this._coinNum;
      }
   }
}

