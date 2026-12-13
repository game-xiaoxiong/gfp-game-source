package com.gfp.core.manager
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   
   public class FireTestManager extends EventDispatcher
   {
      
      private static var _instance:FireTestManager;
      
      private var _show:Boolean = false;
      
      public function FireTestManager()
      {
         super();
      }
      
      public static function get instance() : FireTestManager
      {
         if(_instance == null)
         {
            _instance = new FireTestManager();
         }
         return _instance;
      }
      
      public function setShow() : void
      {
         var t:uint = 0;
         this._show = true;
         dispatchEvent(new Event("Fire_Test_8"));
         t = setTimeout(function():void
         {
            clearTimeout(t);
            _show = false;
         },8000);
      }
      
      public function get show() : Boolean
      {
         return this._show;
      }
   }
}

