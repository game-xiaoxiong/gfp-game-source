package com.gfp.core.events
{
   import com.gfp.core.info.PlantsInfo;
   import flash.events.Event;
   
   public class PlantsEvent extends Event
   {
      
      public static const WATER:String = "water";
      
      public static const MANURE:String = "manure";
      
      public static const REAP:String = "reap";
      
      public static const SEED_COMPLETE:String = "seed_complete";
      
      public static const WATER_COMPLETE:String = "water_complete";
      
      public static const MANURE_COMPLETE:String = "manure_complete";
      
      public static const REAP_COMPLETE:String = "reap_complete";
      
      public static const REAP_RESET:String = "reap_reset";
      
      private var _info:PlantsInfo;
      
      public function PlantsEvent(param1:String, param2:PlantsInfo)
      {
         this._info = param2;
         super(param1);
      }
      
      public function get info() : PlantsInfo
      {
         return this._info;
      }
   }
}

