package com.gfp.core.events
{
   import flash.events.Event;
   
   public class RideEvent extends Event
   {
      
      public static const RIDE_LIST_GET:String = "ride_list_get";
      
      public static const RIDE_GET:String = "ride_get";
      
      public static const RIDE_ON:String = "ride_on";
      
      public static const RIDE_OFF:String = "ride_off";
      
      public static const RIDE_USE:String = "ride_use";
      
      public static const RIDE_REST:String = "ride_rest";
      
      public static const ROLE_CHANGE:String = "role_change";
      
      public static const RIDE_SKILL_APPEARED:String = "ride_skill_appeared";
      
      public static const RIDE_SKILL_DISAPPEARED:String = "ride_skill_disappeared";
      
      private var _dataID:uint;
      
      public function RideEvent(param1:String, param2:uint = 0)
      {
         super(param1);
         this._dataID = param2;
      }
      
      public function get dataID() : uint
      {
         return this._dataID;
      }
   }
}

