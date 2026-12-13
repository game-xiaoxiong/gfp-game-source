package com.gfp.core.map
{
   import com.gfp.core.model.MapModel;
   
   public class BaseMapProcess
   {
      
      protected var _mapModel:MapModel;
      
      public function BaseMapProcess()
      {
         super();
         this._mapModel = MapManager.currentMap;
         this.init();
      }
      
      protected function init() : void
      {
      }
      
      public function destroy() : void
      {
         this._mapModel = null;
      }
   }
}

