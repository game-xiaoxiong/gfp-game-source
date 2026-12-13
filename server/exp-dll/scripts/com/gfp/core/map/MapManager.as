package com.gfp.core.map
{
   import com.gfp.core.events.MapEvent;
   import com.gfp.core.info.MapInfo;
   import com.gfp.core.manager.ModuleManager;
   import com.gfp.core.model.MapModel;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   import org.taomee.utils.DisplayUtil;
   import org.taomee.utils.GeomUtil;
   
   public class MapManager
   {
      
      public static var currentMap:MapModel;
      
      public static var isInMap:Boolean;
      
      public static var isFightMap:Boolean;
      
      public static const ID_MAX:uint = 10000;
      
      public static const defaultID:uint = 1;
      
      public static var mapInfo:MapInfo = new MapInfo();
      
      private static var mapActions:Array = [];
      
      private static var _dispatcher:EventDispatcher = new EventDispatcher();
      
      public function MapManager()
      {
         super();
      }
      
      public static function setup() : void
      {
      }
      
      public static function getMapStyleID(param1:uint, param2:uint) : uint
      {
         switch(param2)
         {
            case MapType.STAND:
            case MapType.PVE:
            case MapType.PVP:
            case MapType.TRADE:
            case MapType.MINI_ROOM:
            case MapType.WATCH:
            case MapType.PVAI:
               return param1;
            default:
               return 0;
         }
      }
      
      public static function getEndPosForAngle(param1:Point, param2:Number) : Point
      {
         return getEndPosForRadians(param1,GeomUtil.D_T_R * param2);
      }
      
      public static function getEndPathForAngle(param1:Point, param2:Number) : Array
      {
         return getEndPathForRadians(param1,GeomUtil.D_T_R * param2);
      }
      
      public static function getEndPosForPos(param1:Point, param2:Point) : Point
      {
         var _loc6_:Point = null;
         if(!currentMap.isBlock(param2))
         {
            return param2;
         }
         var _loc3_:Number = GeomUtil.pointRadians(param1,param2);
         var _loc4_:int = Point.distance(param1,param2);
         var _loc5_:int = 1;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = param2.add(Point.polar(_loc5_,_loc3_));
            _loc6_.x = int(_loc6_.x);
            _loc6_.y = int(_loc6_.y);
            if(!currentMap.isBlock(_loc6_))
            {
               return _loc6_;
            }
            _loc5_++;
         }
         return param2;
      }
      
      public static function getEndX(param1:Point, param2:Number) : Number
      {
         var _loc6_:int = 0;
         var _loc7_:* = 0;
         if(param2 <= 0)
         {
            param2 = 0;
         }
         var _loc3_:Point = new Point(Math.round(param1.x / MapModel.GRID_SIZE),Math.round(param1.y / MapModel.GRID_SIZE));
         var _loc4_:int = Math.round(param2 / MapModel.GRID_SIZE);
         var _loc5_:Array = currentMap.data;
         if(_loc4_ < _loc3_.x)
         {
            _loc7_ = int(_loc3_.x - 1);
            while(_loc7_ >= _loc4_)
            {
               if(currentMap.checkPointBlock(_loc7_,_loc3_.y))
               {
                  break;
               }
               _loc6_ = _loc7_;
               _loc7_--;
            }
         }
         else if(_loc4_ > _loc3_.x)
         {
            _loc7_ = int(_loc3_.x + 1);
            while(_loc7_ <= _loc4_)
            {
               if(_loc5_[_loc7_] == null)
               {
                  break;
               }
               if(currentMap.checkPointBlock(_loc7_,_loc3_.y))
               {
                  break;
               }
               _loc6_ = _loc7_;
               _loc7_++;
            }
         }
         if(_loc6_ > 0)
         {
            return _loc6_ * MapModel.GRID_SIZE;
         }
         return param1.x;
      }
      
      public static function getEndY(param1:Point, param2:Number) : Number
      {
         var _loc6_:int = 0;
         var _loc7_:* = 0;
         if(param2 <= 0)
         {
            param2 = 0;
         }
         var _loc3_:Point = new Point(Math.round(param1.x / MapModel.GRID_SIZE),Math.round(param1.y / MapModel.GRID_SIZE));
         var _loc4_:int = Math.round(param2 / MapModel.GRID_SIZE);
         var _loc5_:Array = currentMap.data;
         if(_loc4_ < _loc3_.y)
         {
            _loc7_ = int(_loc3_.y - 1);
            while(_loc7_ >= _loc4_)
            {
               if(currentMap.checkPointBlock(_loc3_.x,_loc7_))
               {
                  break;
               }
               _loc6_ = _loc7_;
               _loc7_--;
            }
         }
         else if(_loc4_ > _loc3_.y)
         {
            _loc7_ = int(_loc3_.y + 1);
            while(_loc7_ <= _loc4_)
            {
               if(currentMap.checkPointBlock(_loc3_.x,_loc7_))
               {
                  break;
               }
               _loc6_ = _loc7_;
               _loc7_++;
            }
         }
         if(_loc6_ > 0)
         {
            return _loc6_ * MapModel.GRID_SIZE;
         }
         return param1.y;
      }
      
      public static function setMapEndAction(param1:String) : void
      {
         MapManager.addEventListener(MapEvent.MAP_SWITCH_COMPLETE,onSwitchComplete);
         mapActions.push(param1);
      }
      
      public static function clearMapEndAction() : void
      {
         MapManager.removeEventListener(MapEvent.MAP_SWITCH_COMPLETE,onSwitchComplete);
         mapActions = [];
      }
      
      private static function onSwitchComplete(param1:MapEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:String = null;
         if(param1.mapModel.info.mapType == MapType.STAND)
         {
            MapManager.removeEventListener(MapEvent.MAP_SWITCH_COMPLETE,onSwitchComplete);
            _loc2_ = mapActions.concat();
            mapActions = [];
            for each(_loc3_ in _loc2_)
            {
               doAction(_loc3_);
            }
         }
      }
      
      private static function doAction(param1:String) : void
      {
         if(!param1)
         {
            return;
         }
         var _loc2_:Array = param1.split(":");
         var _loc3_:String = _loc2_.shift();
         switch(_loc3_)
         {
            case "open":
               ModuleManager.turnAppModule(_loc2_.shift(),"正在加载....",_loc2_.length > 0 ? (_loc2_.length == 1 ? _loc2_[0] : _loc2_) : null);
         }
      }
      
      public static function getEndPosForRadians(param1:Point, param2:Number) : Point
      {
         var _loc4_:Point = null;
         var _loc9_:Point = null;
         var _loc3_:Point = new Point(Math.round(param1.x / MapModel.GRID_SIZE),Math.round(param1.y / MapModel.GRID_SIZE));
         if(currentMap == null)
         {
            return null;
         }
         var _loc5_:int = int(currentMap.gridTotal);
         var _loc6_:int = int(currentMap.gridX);
         var _loc7_:int = int(currentMap.gridY);
         var _loc8_:int = 1;
         while(_loc8_ < _loc5_)
         {
            _loc9_ = _loc3_.add(Point.polar(_loc8_,param2));
            _loc9_.x = Math.round(_loc9_.x);
            _loc9_.y = Math.round(_loc9_.y);
            if(_loc9_.x < 0 || _loc9_.y < 0)
            {
               break;
            }
            if(_loc9_.x >= _loc6_ || _loc9_.y >= _loc7_)
            {
               break;
            }
            if(currentMap.checkPointBlock(_loc9_.x,_loc9_.y))
            {
               break;
            }
            _loc4_ = _loc9_;
            _loc8_++;
         }
         if(_loc4_)
         {
            _loc4_.x *= MapModel.GRID_SIZE;
            _loc4_.y *= MapModel.GRID_SIZE;
         }
         return _loc4_ || param1;
      }
      
      public static function getNearestLegalPosForRadians(param1:Point, param2:Number, param3:int = 1000) : Point
      {
         var _loc5_:Point = null;
         var _loc7_:Point = null;
         if(currentMap == null)
         {
            return null;
         }
         var _loc4_:Point = new Point(Math.round(param1.x / MapModel.GRID_SIZE),Math.round(param1.y / MapModel.GRID_SIZE));
         var _loc6_:int = 1;
         while(_loc6_ < param3)
         {
            _loc7_ = _loc4_.add(Point.polar(_loc6_,param2));
            _loc7_.x = Math.round(_loc7_.x);
            _loc7_.y = Math.round(_loc7_.y);
            if(!currentMap.checkPointBlock(_loc7_.x,_loc7_.y))
            {
               _loc5_ = _loc7_;
               break;
            }
            _loc6_++;
         }
         if(_loc5_)
         {
            _loc5_.x *= MapModel.GRID_SIZE;
            _loc5_.y *= MapModel.GRID_SIZE;
         }
         return _loc5_ || param1;
      }
      
      public static function getEndPathForRadians(param1:Point, param2:Number) : Array
      {
         var _loc4_:Point = null;
         var _loc11_:Point = null;
         var _loc3_:Point = new Point(Math.round(param1.x / MapModel.GRID_SIZE),Math.round(param1.y / MapModel.GRID_SIZE));
         var _loc5_:Array = currentMap.data;
         var _loc6_:int = int(currentMap.gridTotal);
         var _loc7_:int = int(currentMap.gridX);
         var _loc8_:int = int(currentMap.gridY);
         var _loc9_:Array = [];
         var _loc10_:int = 1;
         while(_loc10_ < _loc6_)
         {
            _loc11_ = _loc3_.add(Point.polar(_loc10_,param2));
            _loc11_.x = Math.round(_loc11_.x);
            _loc11_.y = Math.round(_loc11_.y);
            if(_loc11_.x < 0 || _loc11_.y < 0)
            {
               break;
            }
            if(_loc11_.x >= _loc7_ || _loc11_.y >= _loc8_)
            {
               break;
            }
            if(!_loc5_[_loc11_.x][_loc11_.y])
            {
               break;
            }
            _loc4_ = _loc11_;
            if(_loc4_)
            {
               _loc4_.x *= MapModel.GRID_SIZE;
               _loc4_.y *= MapModel.GRID_SIZE;
            }
            _loc9_.push(_loc4_);
            _loc10_++;
         }
         return _loc9_;
      }
      
      public static function updatePathArr(param1:Number, param2:Number, param3:Number, param4:Number, param5:Boolean = false) : void
      {
         currentMap.updatePathData(param1,param2,param3,param4,param5);
      }
      
      public static function addEventListener(param1:String, param2:Function) : void
      {
         _dispatcher.addEventListener(param1,param2);
      }
      
      public static function removeEventListener(param1:String, param2:Function) : void
      {
         _dispatcher.removeEventListener(param1,param2);
      }
      
      public static function dispatchEvent(param1:Event) : void
      {
         if(_dispatcher.hasEventListener(param1.type))
         {
            _dispatcher.dispatchEvent(param1);
         }
      }
      
      public static function hasEventListener(param1:String) : Boolean
      {
         return _dispatcher.hasEventListener(param1);
      }
      
      public static function willTrigger(param1:String) : Boolean
      {
         return _dispatcher.willTrigger(param1);
      }
      
      public static function getStageByMapId(param1:uint) : uint
      {
         var _loc4_:int = 0;
         if(param1 < 10000)
         {
            return 0;
         }
         var _loc2_:String = param1.toString();
         var _loc3_:String = _loc2_.substr(0,_loc2_.length - 2);
         if(int(_loc3_.charAt(1)) > 0)
         {
            _loc4_ = int(_loc3_.substr(1,4));
         }
         else if(int(_loc3_.charAt(2)) > 0)
         {
            _loc4_ = int(_loc3_.substr(2,3));
         }
         else if(int(_loc3_.charAt(3)) > 0)
         {
            _loc4_ = int(_loc3_.substr(3,2));
         }
         return _loc4_;
      }
      
      public static function curMapIsTradMap() : Boolean
      {
         if(currentMap == null || currentMap.info == null)
         {
            return false;
         }
         return currentMap.info.mapType == MapType.TRADE;
      }
      
      public static function curMapIsMiniRoomMap() : Boolean
      {
         return currentMap.info.mapType == MapType.MINI_ROOM;
      }
      
      public static function curMapIsFightMap() : Boolean
      {
         return currentMap.info.mapType == MapType.PVE || currentMap.info.mapType == MapType.PVP;
      }
      
      public static function isInFightMap() : Boolean
      {
         isFightMap = currentMap.info.mapType == MapType.PVE || currentMap.info.mapType == MapType.PVP;
         return isFightMap;
      }
      
      public static function removeCurrentMapChildByName(param1:String) : void
      {
         var _loc2_:DisplayObject = null;
         if(currentMap != null && currentMap.contentLevel != null)
         {
            if(currentMap.contentLevel.hasOwnProperty(param1))
            {
               _loc2_ = currentMap.contentLevel[param1];
               if(_loc2_ != null)
               {
                  DisplayUtil.removeForParent(_loc2_);
               }
            }
         }
      }
      
      public static function getCurrentStageId() : int
      {
         var _loc1_:MapInfo = MapManager.mapInfo;
         if(Boolean(_loc1_) && _loc1_.id > 1000000)
         {
            return Math.floor(_loc1_.id / 100) % 10000;
         }
         return 0;
      }
   }
}

