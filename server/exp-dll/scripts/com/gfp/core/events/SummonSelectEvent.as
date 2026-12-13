package com.gfp.core.events
{
   import com.gfp.core.info.SummonInfo;
   import flash.events.Event;
   
   public class SummonSelectEvent extends Event
   {
      
      public static const SELECT_ITEM:String = "select_item";
      
      public static const REMOVE_ITEM:String = "remove_item";
      
      private var _summonInfo:SummonInfo;
      
      private var _uid:int;
      
      public function SummonSelectEvent(param1:String, param2:SummonInfo, param3:int = 0)
      {
         super(param1);
         this._summonInfo = param2;
         this._uid = param3;
      }
      
      public function get uid() : uint
      {
         return this._uid;
      }
      
      public function get summonInfo() : SummonInfo
      {
         return this._summonInfo;
      }
   }
}

