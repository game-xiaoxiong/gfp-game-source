package com.gfp.core.map
{
   import com.gfp.core.controller.KeyController;
   import com.gfp.core.events.MapEvent;
   import com.gfp.core.info.MapInfo;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.model.MapModel;
   import com.gfp.core.net.udp.UdpConnection;
   import com.gfp.core.utils.Direction;
   import flash.events.ErrorEvent;
   import flash.events.Event;
   import org.taomee.algo.AStar;
   import org.taomee.manager.DepthManager;
   import org.taomee.utils.DisplayUtil;
   import org.taomee.utils.Tick;
   
   public class FightMap
   {
      
      private static var _instance:FightMap;
      
      private var _isSwitching:Boolean = false;
      
      private var _mapModel:MapModel;
      
      private var _newMapModel:MapModel;
      
      private var _newMapID:uint;
      
      private var _mapType:uint;
      
      public function FightMap()
      {
         super();
      }
      
      public static function get instance() : FightMap
      {
         if(_instance == null)
         {
            _instance = new FightMap();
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
      
      public function get newMapID() : uint
      {
         return this._newMapID;
      }
      
      public function changeMap(param1:uint, param2:uint = 0, param3:int = 1) : void
      {
         if(this._isSwitching)
         {
            return;
         }
         if(param1 == this._newMapID)
         {
            if(param2 == this._mapType)
            {
               return;
            }
         }
         this._newMapID = param1;
         this._mapType = param2;
         this._isSwitching = true;
         MainManager.closeOperate();
         MainManager.actorModel.tick.stop();
         Tick.instance.stop();
         var _loc4_:MapInfo = new MapInfo();
         _loc4_.prevID = MapManager.mapInfo.id;
         _loc4_.id = this._newMapID;
         _loc4_.mapType = this._mapType;
         _loc4_.styleID = MapManager.getMapStyleID(this._newMapID,_loc4_.mapType);
         this._newMapModel = new MapModel(_loc4_);
         this._newMapModel.addEventListener(MapEvent.MAP_INIT,this.onMapInit);
         this._newMapModel.addEventListener(ErrorEvent.ERROR,this.onMapFail);
         this._newMapModel.addEventListener(MapEvent.MAP_LOADER_CLOSE,this.onMapFail);
         this._newMapModel.loadMap(param3);
      }
      
      public function destroy() : void
      {
         UdpConnection.instance.closeGroup();
         this.clear();
         KeyController.destroy();
         this._newMapModel = null;
      }
      
      public function clear() : void
      {
         KeyController.instance.clear();
         LayerManager.closeMouseEvent();
         this._newMapID = 0;
         if(this._mapModel)
         {
            if(MapManager.currentMap == this._mapModel)
            {
               MapManager.isInMap = false;
               MapManager.currentMap = null;
               MapManager.mapInfo = null;
            }
            MainManager.actorModel.actionManager.clear();
            MapManager.dispatchEvent(new MapEvent(MapEvent.MAP_DESTROY,this._mapModel));
            this._mapModel.destroy();
            this._mapModel = null;
         }
      }
      
      public function initMap() : void
      {
         // OFFLINE-PATCH(里程碑6 战斗)：initMap diag
         try
         {
            flash.external.ExternalInterface.call("__diag","FightMap.initMap mapID=" + this._newMapID + " type=" + this._mapType + " newModel=" + (this._newMapModel != null) + " root=" + (this._newMapModel ? (this._newMapModel.root != null) : false));
         }
         catch(e:*)
         {
         }
         DisplayUtil.removeAllChild(LayerManager.uiLevel);
         this.clear();
         this._mapModel = this._newMapModel;
         this._newMapModel = null;
         this._mapModel.show(LayerManager.mapLevel);
         // OFFLINE-PATCH(里程碑6 战斗)：show 后 diag
         try
         {
            flash.external.ExternalInterface.call("__diag","FightMap.initMap shown mapLevel=" + (LayerManager.mapLevel != null) + " root=" + (this._mapModel.root != null) + " content=" + (this._mapModel.contentLevel != null) + " info=" + (this._mapModel.info != null));
         }
         catch(e:*)
         {
         }
         MapManager.currentMap = this._mapModel;
         MapManager.mapInfo = this._mapModel.info;
         AStar.instance.init(this._mapModel);
         this._mapModel.initFunction(MainManager.actorModel);
         MapManager.isFightMap = true;
         MainManager.actorModel.direction = Direction.RIGHT;
         MainManager.preMapId = this._mapModel.info.id;
         this._mapModel.contentLevel.addChild(MainManager.actorModel);
         this._mapModel.closeLoading();
         this._isSwitching = false;
         MapManager.isInMap = true;
         DepthManager.swapDepthAll(this._mapModel.contentLevel);
         MainManager.actorModel.tick.start();
         Tick.instance.start();
         UdpConnection.instance.setupGroup();
         MapManager.dispatchEvent(new MapEvent(MapEvent.MAP_SWITCH_COMPLETE,this._mapModel));
      }
      
      private function onMapInit(param1:Event) : void
      {
         this._newMapModel.removeEventListener(MapEvent.MAP_INIT,this.onMapInit);
         this._newMapModel.removeEventListener(ErrorEvent.ERROR,this.onMapFail);
         this._newMapModel.removeEventListener(MapEvent.MAP_LOADER_CLOSE,this.onMapFail);
         MapManager.dispatchEvent(new MapEvent(MapEvent.MAP_SWITCH_OPEN,MapManager.currentMap));
      }
      
      private function onMapFail(param1:Event) : void
      {
         this._newMapModel.removeEventListener(MapEvent.MAP_INIT,this.onMapInit);
         this._newMapModel.removeEventListener(ErrorEvent.ERROR,this.onMapFail);
         this._newMapModel.removeEventListener(MapEvent.MAP_LOADER_CLOSE,this.onMapFail);
         this._newMapModel.closeLoading();
         this._mapType = MainManager.actorInfo.mapType;
         this._newMapID = MainManager.actorInfo.mapID;
         MainManager.actorModel.tick.start();
         Tick.instance.start();
         MainManager.openOperate();
         this._isSwitching = false;
         if(param1)
         {
            if(param1.type == ErrorEvent.ERROR)
            {
               MapManager.dispatchEvent(new MapEvent(MapEvent.MAP_SWITCH_FAIL));
            }
         }
      }
   }
}

