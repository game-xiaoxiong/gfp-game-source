package com.gfp.core.config.xml
{
   import com.gfp.core.info.PlantsPosXMLParseInfo;
   import com.gfp.core.info.PlantsXMLParseInfo;
   import flash.geom.Point;
   import org.taomee.ds.HashMap;
   
   public class PlantsXMLInfo
   {
      
      private static var _dataMap:HashMap;
      
      private static var _posMap:HashMap;
      
      private static var _xmlClass:Class = PlantsXMLInfo__xmlClass;
      
      setup();
      
      public function PlantsXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         _dataMap = new HashMap();
         _posMap = new HashMap();
         parseXML(XML(new _xmlClass()));
      }
      
      private static function parseXML(param1:XML) : void
      {
         var _loc3_:XML = null;
         var _loc4_:XMLList = null;
         var _loc5_:XML = null;
         var _loc6_:PlantsXMLParseInfo = null;
         var _loc7_:PlantsPosXMLParseInfo = null;
         var _loc2_:XMLList = param1.elements("Plant");
         for each(_loc3_ in _loc2_)
         {
            _loc6_ = new PlantsXMLParseInfo(_loc3_);
            _dataMap.add(_loc6_.id,_loc6_);
         }
         _loc4_ = param1.elements("Pos");
         for each(_loc5_ in _loc4_)
         {
            _loc7_ = new PlantsPosXMLParseInfo(_loc5_);
            _posMap.add(_loc7_.id,_loc7_);
         }
      }
      
      public static function getResID(param1:uint) : uint
      {
         var _loc2_:PlantsXMLParseInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.resID;
         }
         return param1;
      }
      
      public static function getSeedID(param1:uint) : uint
      {
         var _loc2_:PlantsXMLParseInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.seedID;
         }
         return 0;
      }
      
      public static function getPlantIDBySeedID(param1:uint) : uint
      {
         var plantID:uint = 0;
         var seedID:uint = param1;
         _dataMap.eachValue(function(param1:PlantsXMLParseInfo):void
         {
            if(param1.seedID == seedID)
            {
               plantID = param1.id;
            }
         });
         return plantID;
      }
      
      public static function getName(param1:uint) : String
      {
         var _loc2_:PlantsXMLParseInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.name;
         }
         return "";
      }
      
      public static function getFruitID(param1:uint) : uint
      {
         var _loc2_:PlantsXMLParseInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.fruitID;
         }
         return 0;
      }
      
      public static function getUserLv(param1:uint) : uint
      {
         var _loc2_:PlantsXMLParseInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.userLv;
         }
         return 0;
      }
      
      public static function getUniquePos(param1:uint) : Point
      {
         var _loc3_:uint = 0;
         var _loc2_:PlantsXMLParseInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            _loc3_ = _loc2_.uniquePos;
            return getPos(_loc3_);
         }
         return null;
      }
      
      public static function getPos(param1:uint) : Point
      {
         var _loc2_:PlantsPosXMLParseInfo = _posMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.pos;
         }
         return null;
      }
      
      public static function getInfo(param1:uint) : PlantsXMLParseInfo
      {
         var _loc2_:PlantsXMLParseInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_;
         }
         return null;
      }
   }
}

