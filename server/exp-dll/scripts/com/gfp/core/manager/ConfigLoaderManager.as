package com.gfp.core.manager
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class ConfigLoaderManager extends EventDispatcher
   {
      
      private static var _instance:ConfigLoaderManager;
      
      private var _setup:Boolean;
      
      public function ConfigLoaderManager()
      {
         super();
      }
      
      public static function get instance() : ConfigLoaderManager
      {
         return _instance = _instance || new ConfigLoaderManager();
      }
      
      public function setup() : void
      {
         this.setComplete();
      }
      
      protected function setComplete() : void
      {
         this._setup = true;
         dispatchEvent(new Event(Event.COMPLETE));
      }
   }
}

