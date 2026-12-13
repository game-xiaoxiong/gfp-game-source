package com.gfp.core.controller.keyProcess
{
   import com.gfp.core.controller.keyProcess.core.IKeyProcess;
   import com.gfp.core.info.KeyInfo;
   import flash.utils.Dictionary;
   import org.taomee.utils.Utils;
   
   public class KeyProcessManager
   {
      
      private static var _instance:KeyProcessManager;
      
      private var _map:Dictionary;
      
      public function KeyProcessManager(param1:Helper)
      {
         super();
         if(!param1)
         {
            throw new Error("KeyProcessManager.instance调用！");
         }
         this._map = new Dictionary();
      }
      
      public static function get instance() : KeyProcessManager
      {
         return _instance = _instance || new KeyProcessManager(new Helper());
      }
      
      public function processKeyDown(param1:KeyInfo) : IKeyProcess
      {
         var _loc2_:IKeyProcess = this._map[param1.dataID];
         if(_loc2_)
         {
            return _loc2_;
         }
         var _loc3_:Class = Utils.getClass("com.gfp.core.controller.keyProcess.KeyProcess_" + param1.dataID);
         if(_loc3_)
         {
            _loc2_ = new _loc3_() as IKeyProcess;
            if(_loc2_)
            {
               this._map[param1.dataID] = _loc2_;
               return _loc2_;
            }
         }
         return null;
      }
      
      public function processKeyUp(param1:KeyInfo) : IKeyProcess
      {
         return this._map[param1.dataID] as IKeyProcess;
      }
      
      public function deactive(param1:KeyInfo) : void
      {
         this._map[param1.dataID] = null;
         delete this._map[param1.dataID];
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
