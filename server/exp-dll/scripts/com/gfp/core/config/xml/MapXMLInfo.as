package com.gfp.core.config.xml
{
   import com.gfp.core.info.MapConfigInfo;
   import com.gfp.core.manager.LayerManager;
   import flash.geom.Point;
   import org.taomee.ds.HashMap;
   
   public class MapXMLInfo
   {
      
      private static var _dataMap:HashMap;
      
      private static var _landMap:HashMap;
      
      private static var _item:MapConfigInfo;
      
      private static const CHANGE_MAP_COMP:String = "changeMapComp";
      
      private static const ENTRIES:String = "Entries";
      
      private static const AUTO_COMP:String = "autoComp";
      
      private static var xmlClass:Class = MapXMLInfo_xmlClass;
      
      setup();
      
      public function MapXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc2_:XML = null;
         var _loc3_:MapConfigInfo = null;
         _dataMap = new HashMap();
         _landMap = new HashMap();
         var _loc1_:XMLList = XML(new xmlClass()).elements("map");
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = new MapConfigInfo();
            _loc3_.initForXml(_loc2_);
            _dataMap.add(uint(_loc2_.@id),_loc3_);
            addLandMap(_loc3_);
         }
      }
      
      private static function addLandMap(param1:MapConfigInfo) : void
      {
         var _loc2_:Array = _landMap.getValue(param1.landId);
         if(_loc2_ == null)
         {
            _loc2_ = new Array();
            _landMap.add(param1.landId,_loc2_);
         }
         _loc2_.push(param1.mapID);
      }
      
      public static function getIDs() : Array
      {
         return _dataMap.getKeys();
      }
      
      public static function getIsAcceptLaba(param1:uint) : Boolean
      {
         _item = getMapInfoById(param1);
         if(_item)
         {
            return _item.isAcceptLaba;
         }
         return true;
      }
      
      public static function getName(param1:uint) : String
      {
         _item = getMapInfoById(param1);
         if(_item)
         {
            return _item.mapName;
         }
         return "";
      }
      
      public static function getDefaultPos(param1:uint) : Point
      {
         _item = getMapInfoById(param1);
         if(_item)
         {
            return _item.pos;
         }
         return LayerManager.stageCenterPoint;
      }
      
      public static function getAreaRoot(param1:uint) : uint
      {
         _item = getMapInfoById(param1);
         if(_item)
         {
            return _item.rootID;
         }
         return 1;
      }
      
      public static function getMinLV(param1:uint) : uint
      {
         _item = getMapInfoById(param1);
         if(_item)
         {
            return _item.minLV;
         }
         return 1;
      }
      
      public static function getMaxLV(param1:uint) : uint
      {
         _item = getMapInfoById(param1);
         if(_item)
         {
            return _item.maxLV;
         }
         return 1;
      }
      
      public static function getMapInfoById(param1:uint) : MapConfigInfo
      {
         return _dataMap.getValue(param1);
      }
      
      public static function getAllMainMapIdsByLandId(param1:int) : Array
      {
         return _landMap.getValue(param1);
      }
      
      public static function getLandIdByMapId(param1:uint) : int
      {
         if(param1 == 28 || param1 == 24)
         {
            return 1;
         }
         var _loc2_:MapConfigInfo = getMapInfoById(param1);
         if(_loc2_ != null)
         {
            return _loc2_.landId;
         }
         return 1;
      }
      
      public static function getResID(param1:uint) : uint
      {
         var _loc2_:MapConfigInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.resID;
         }
         return param1;
      }
   }
}

