package com.gfp.core.manager
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class ExpeditionMedalManager extends EventDispatcher
   {
      
      private static var _instance:ExpeditionMedalManager;
      
      private static var _expeditionPoint:uint;
      
      private static var _medalPoint:uint;
      
      public static const EXPEDITION_CHANGED:String = "expedition_changed";
      
      public function ExpeditionMedalManager()
      {
         super();
      }
      
      public static function get instance() : ExpeditionMedalManager
      {
         if(_instance == null)
         {
            _instance = new ExpeditionMedalManager();
         }
         return _instance;
      }
      
      public static function get expeditionPoint() : uint
      {
         return _expeditionPoint;
      }
      
      public static function set expeditionPoint(param1:uint) : void
      {
         _expeditionPoint = param1;
         instance.dispatchEvent(new Event(EXPEDITION_CHANGED));
      }
      
      public static function get medalPoint() : uint
      {
         return _medalPoint;
      }
      
      public static function set medalPoint(param1:uint) : void
      {
         _medalPoint = param1;
         instance.dispatchEvent(new Event(EXPEDITION_CHANGED));
      }
   }
}

