package com.gfp.core.controller
{
   import com.gfp.core.manager.LayerManager;
   import flash.display.InteractiveObject;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.KeyboardEvent;
   
   public class FocusKeyController extends EventDispatcher
   {
      
      private static var _instance:FocusKeyController;
      
      private var _target:String = "";
      
      public function FocusKeyController()
      {
         super();
      }
      
      public static function get instance() : FocusKeyController
      {
         if(_instance == null)
         {
            _instance = new FocusKeyController();
         }
         return _instance;
      }
      
      public static function destroy() : void
      {
         if(_instance)
         {
            _instance.destroy();
            _instance = null;
         }
      }
      
      public static function addFocusKeyListener(param1:uint, param2:Function) : void
      {
         instance.addEventListener(instance._target + param1.toString(),param2);
      }
      
      public static function removeFocusKeyListener(param1:uint, param2:Function) : void
      {
         instance.removeEventListener(instance._target + param1.toString(),param2);
      }
      
      public static function addKeyListener(param1:uint, param2:Function) : void
      {
         instance.addEventListener(param1.toString(),param2);
      }
      
      public static function removeKeyListener(param1:uint, param2:Function) : void
      {
         instance.removeEventListener(param1.toString(),param2);
      }
      
      public function init() : void
      {
         LayerManager.stage.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
      }
      
      public function clear() : void
      {
         LayerManager.stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
      }
      
      public function destroy() : void
      {
         this.clear();
      }
      
      public function setTarget(param1:InteractiveObject) : void
      {
         this._target = param1.name;
      }
      
      public function resetTarget() : void
      {
         this._target = "";
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         dispatchEvent(new Event(this._target + param1.keyCode.toString()));
      }
   }
}

