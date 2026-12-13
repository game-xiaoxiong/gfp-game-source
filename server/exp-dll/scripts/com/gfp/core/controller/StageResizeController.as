package com.gfp.core.controller
{
   import com.gfp.core.manager.LayerManager;
   import flash.events.Event;
   
   public class StageResizeController
   {
      
      private static var _instance:StageResizeController;
      
      private var _map:Vector.<Function>;
      
      public function StageResizeController()
      {
         super();
         this._map = new Vector.<Function>();
         LayerManager.stage.addEventListener(Event.RESIZE,this.onStageReziseHandle);
      }
      
      public static function get instance() : StageResizeController
      {
         return _instance = _instance || new StageResizeController();
      }
      
      private function onStageReziseHandle(param1:Event) : void
      {
         var _loc2_:Function = null;
         LayerManager.stageWidth = LayerManager.stage.stageWidth;
         LayerManager.stageHeight = LayerManager.stage.stageHeight;
         for each(_loc2_ in this._map)
         {
            _loc2_.apply();
         }
      }
      
      public function register(param1:Function) : Boolean
      {
         if(this._map.indexOf(param1) == -1)
         {
            this._map.push(param1);
            return true;
         }
         return false;
      }
      
      public function unregister(param1:Function) : Boolean
      {
         var _loc2_:int = this._map.indexOf(param1);
         if(_loc2_ != -1)
         {
            this._map.splice(_loc2_,1);
            return true;
         }
         return false;
      }
   }
}

