package com.gfp.core.events
{
   import com.gfp.core.info.HeroSoulInfo;
   import flash.events.Event;
   
   public class HeroSoulEvent extends Event
   {
      
      public static const UPGRADE:String = "upgrade";
      
      public static const UPDATE_ALL:String = "update_all";
      
      public static const WASH:String = "wash";
      
      public static const WASH_SAVE:String = "wash_save";
      
      private var _soulInfo:HeroSoulInfo;
      
      public var data:Object;
      
      public function HeroSoulEvent(param1:String, param2:HeroSoulInfo = null, param3:Object = null)
      {
         super(param1);
         this._soulInfo = param2;
         this.data = param3;
      }
      
      public function get soulInfo() : HeroSoulInfo
      {
         return this._soulInfo;
      }
   }
}

