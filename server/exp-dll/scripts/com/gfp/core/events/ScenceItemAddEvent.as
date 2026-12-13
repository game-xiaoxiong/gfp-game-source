package com.gfp.core.events
{
   import flash.events.Event;
   import flash.geom.Point;
   
   public class ScenceItemAddEvent extends Event
   {
      
      public static const FLOWER_APPEARED:String = "flower_appeared";
      
      public static const SUMMON_NPC_APPEARED:String = "summon_npc_appeared";
      
      public static const TRASURE_BOX_APPEARED:String = "trasure_box_appeared";
      
      public static const TEAM_TASK_BOX_APPEARED:String = "team_task_box_APPEARED";
      
      public static const ITEM_STATUS_INFO:String = "item_status_info";
      
      private var _position:Point;
      
      private var _itemID:uint;
      
      private var _status:uint;
      
      public function ScenceItemAddEvent(param1:String, param2:Point, param3:uint = 0, param4:uint = 1)
      {
         super(param1);
         this._position = param2;
         this._itemID = param3;
         this._status = param4;
      }
      
      public function get position() : Point
      {
         return this._position;
      }
      
      public function get itemID() : uint
      {
         return this._itemID;
      }
      
      public function get status() : uint
      {
         return this._status;
      }
   }
}

