package com.gfp.core.events
{
   import com.gfp.core.model.MapModel;
   import flash.events.Event;
   
   public class MapEvent extends Event
   {
      
      public static const MAP_SWITCH_OPEN:String = "mapSwitchOpen";
      
      public static const MAP_SWITCH_COMPLETE:String = "mapSwitchComplete";
      
      public static const MAP_SWITCH_FAIL:String = "mapSwitchFail";
      
      public static const MAP_LOADER_OPEN:String = "mapLoaderOpen";
      
      public static const MAP_LOADER_COMPLETE:String = "mapLoaderComplete";
      
      public static const MAP_LOADER_CLOSE:String = "mapLoaderClose";
      
      public static const MAP_INIT:String = "mapInit";
      
      public static const MAP_DESTROY:String = "mapDestroy";
      
      public static const MAP_ERROR:String = "mapError";
      
      public static const MAP_MOUSE_DOWN:String = "mapMouseDown";
      
      public static const USER_ENTER_MAP:String = "userEnterMap";
      
      public static const USER_LEAVE_MAP:String = "userLeaveMap";
      
      public static const USER_LIST_COMPLETE:String = "userListComplete";
      
      public static const USER_ENTER_TRADE_MAP:String = "userEnterTradeMap";
      
      public static const USER_LEAVE_TRADE_MAP:String = "userLeaveEnterTradeMap";
      
      public static const USER_ENTER_MINIROOM:String = "userEnterMiniRoom";
      
      public static const USER_LEAVE_MINIROOM:String = "userLeaveMiniRoom";
      
      public static const STAGE_USER_LISET_COMPLETE:String = "stage_user_liset_complete";
      
      private var _mapModel:MapModel;
      
      public function MapEvent(param1:String, param2:MapModel = null)
      {
         super(param1,false,false);
         this._mapModel = param2;
      }
      
      public function get mapModel() : MapModel
      {
         return this._mapModel;
      }
   }
}

