package com.gfp.core.events
{
   import flash.events.Event;
   
   public class StrengthenEvent extends Event
   {
      
      public static const EQUIPT_STRENGTHEN:String = "equip_strengthen";
      
      public static const EQUIPT_ExtraCareer:String = "EQUIPT_ExtraCareer";
      
      private var _info:*;
      
      private var _resultType:int;
      
      public function StrengthenEvent(param1:String, param2:* = null, param3:int = -1)
      {
         super(param1);
         this._info = param2;
         this._resultType = param3;
      }
      
      public function get info() : *
      {
         return this._info;
      }
      
      public function get resultType() : int
      {
         return this._resultType;
      }
   }
}

