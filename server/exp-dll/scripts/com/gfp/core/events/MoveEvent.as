package com.gfp.core.events
{
   import flash.events.Event;
   import flash.geom.Point;
   
   public class MoveEvent extends Event
   {
      
      public static const MOVE_START:String = "moveStart";
      
      public static const MOVE_ENTER:String = "moveEnter";
      
      public static const MOVE_END:String = "moveEnd";
      
      public static const MOVE:String = "move";
      
      private var _pos:Point;
      
      private var _path:Array;
      
      private var _nullPath:Array = new Array();
      
      public function MoveEvent(param1:String, param2:Point, param3:Array = null)
      {
         super(param1);
         this._pos = param2;
         this._path = param3;
         this._path = this._path == null ? this._nullPath : this._path;
      }
      
      public function get pos() : Point
      {
         return this._pos;
      }
      
      public function get path() : Array
      {
         return this._path;
      }
   }
}

