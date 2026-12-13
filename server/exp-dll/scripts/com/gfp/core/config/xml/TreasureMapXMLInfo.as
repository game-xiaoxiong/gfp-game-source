package com.gfp.core.config.xml
{
   import com.gfp.core.info.TreasureInfo;
   import org.taomee.ds.HashMap;
   
   public class TreasureMapXMLInfo
   {
      
      private static var _boxHash:HashMap;
      
      private static var xmlClass:Class = TreasureMapXMLInfo_xmlClass;
      
      setup();
      
      public function TreasureMapXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc2_:XML = null;
         var _loc3_:TreasureInfo = null;
         var _loc1_:XMLList = XML(new xmlClass()).elements("Treasure");
         _boxHash = new HashMap();
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = new TreasureInfo(_loc2_);
            _boxHash.add(_loc3_.boxID,_loc3_);
         }
      }
      
      public static function getTreasures() : Array
      {
         var array:Array = null;
         if(_boxHash == null)
         {
            setup();
         }
         array = new Array();
         _boxHash.eachValue(function(param1:TreasureInfo):void
         {
            array.push(param1.id);
         });
         return array;
      }
      
      public static function getBoxID(param1:uint) : uint
      {
         var boxID:uint = 0;
         var id:uint = param1;
         _boxHash.eachValue(function(param1:TreasureInfo):void
         {
            if(uint(param1.id) == id)
            {
               boxID = uint(param1.boxID);
            }
         });
         return boxID;
      }
      
      public static function getSceneID(param1:uint) : uint
      {
         var sceneID:uint = 0;
         var id:uint = param1;
         _boxHash.eachValue(function(param1:TreasureInfo):void
         {
            if(uint(param1.id) == id)
            {
               sceneID = uint(param1.sceneID);
            }
         });
         return sceneID;
      }
      
      public static function getTollgateID(param1:uint) : uint
      {
         var tollgateID:uint = 0;
         var id:uint = param1;
         _boxHash.eachValue(function(param1:TreasureInfo):void
         {
            if(uint(param1.id) == id)
            {
               tollgateID = uint(param1.tollgateID);
            }
         });
         return tollgateID;
      }
      
      public static function getSubSpeed(param1:uint) : uint
      {
         var subSpeed:uint = 0;
         var id:uint = param1;
         _boxHash.eachValue(function(param1:TreasureInfo):void
         {
            if(uint(param1.id) == id)
            {
               subSpeed = uint(param1.subSpeed);
            }
         });
         return subSpeed;
      }
      
      public static function getSceneIDByTreasureID(param1:uint) : uint
      {
         var sceneID:uint = 0;
         var treasureID:uint = param1;
         _boxHash.eachValue(function(param1:TreasureInfo):void
         {
            if(uint(param1.id) == treasureID)
            {
               sceneID = uint(param1.sceneID);
            }
         });
         return sceneID;
      }
      
      public static function getTreasureIDByBoxID(param1:uint) : uint
      {
         var treasureID:uint = 0;
         var roleType:uint = param1;
         _boxHash.eachValue(function(param1:TreasureInfo):void
         {
            if(uint(param1.boxID) == roleType)
            {
               treasureID = uint(param1.id);
            }
         });
         return treasureID;
      }
      
      public static function getSubSpeedByBoxId(param1:uint) : Number
      {
         var _loc2_:TreasureInfo = _boxHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.subSpeed;
         }
         return 0;
      }
      
      public static function getCostItemIdByBoxId(param1:uint) : Array
      {
         var _loc2_:TreasureInfo = _boxHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.costItem;
         }
         return null;
      }
      
      public static function getIDByBoxId(param1:uint) : uint
      {
         var _loc2_:TreasureInfo = _boxHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.id;
         }
         return 0;
      }
      
      public static function isSummonTreasure(param1:uint) : Boolean
      {
         if(param1 >= 1500736 && param1 <= 1500746)
         {
            return true;
         }
         return false;
      }
   }
}

