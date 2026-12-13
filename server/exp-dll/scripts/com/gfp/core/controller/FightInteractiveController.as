package com.gfp.core.controller
{
   import flash.events.EventDispatcher;
   
   public class FightInteractiveController extends EventDispatcher
   {
      
      private static var _instance:FightInteractiveController;
      
      public var mouseDownDataID:int;
      
      public function FightInteractiveController(param1:Helper)
      {
         super();
         if(!param1)
         {
            throw new Error("FightInteractiveController.instance调用！");
         }
      }
      
      public static function get instance() : FightInteractiveController
      {
         return _instance = _instance || new FightInteractiveController(new Helper());
      }
   }
}

class Helper
{
   
   public function Helper()
   {
      super();
   }
}
