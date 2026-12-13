package com.gfp.core.config.xml
{
   import com.gfp.core.info.JewelryInfo;
   import org.taomee.ds.HashMap;
   
   public class JewelrySystemXMLInfo
   {
      
      private static var _dataMap:HashMap;
      
      private static var _allValues:Array;
      
      private static var equipXmlClass:Class = JewelrySystemXMLInfo_equipXmlClass;
      
      setup();
      
      public function JewelrySystemXMLInfo()
      {
         super();
      }
      
      public static function setup() : void
      {
         _dataMap = new HashMap();
         parseItemXMLList(XML(new equipXmlClass()));
      }
      
      private static function parseItemXMLList(param1:XML) : void
      {
         var _loc3_:XML = null;
         var _loc4_:JewelryInfo = null;
         var _loc5_:XMLList = null;
         var _loc2_:XMLList = param1.descendants("Level");
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new JewelryInfo();
            _loc4_.itemID = int(_loc3_.@ItemId);
            _loc4_.level = int(_loc3_.@Lv);
            _loc4_.type = int(_loc3_.@Type);
            _loc5_ = _loc3_.OutItem;
            if(int(_loc3_.@Atk) != 0)
            {
               _loc4_.propertyType = 1;
               _loc4_.propertyValue = int(_loc3_.@Atk);
            }
            else if(int(_loc3_.@Def) != 0)
            {
               _loc4_.propertyType = 2;
               _loc4_.propertyValue = int(_loc3_.@Def);
            }
            else if(int(_loc3_.@Dodge) != 0)
            {
               _loc4_.propertyType = 3;
               _loc4_.propertyValue = int(_loc3_.@Dodge);
            }
            else if(int(_loc3_.@Crit) != 0)
            {
               _loc4_.propertyType = 4;
               _loc4_.propertyValue = int(_loc3_.@Crit);
            }
            else if(int(_loc3_.@HP) != 0)
            {
               _loc4_.propertyType = 5;
               _loc4_.propertyValue = int(_loc3_.@HP);
            }
            else if(int(_loc3_.@MP) != 0)
            {
               _loc4_.propertyType = 6;
               _loc4_.propertyValue = int(_loc3_.@MP);
            }
            else if(int(_loc3_.@Hit) != 0)
            {
               _loc4_.propertyType = 7;
               _loc4_.propertyValue = int(_loc3_.@Hit);
            }
            _dataMap.add(_loc4_.itemID,_loc4_);
         }
      }
      
      public static function getKeys() : Array
      {
         return _dataMap.getKeys();
      }
      
      public static function getPropertyName(param1:int) : String
      {
         if(param1 == 1)
         {
            return "攻击";
         }
         if(param1 == 2)
         {
            return "防御";
         }
         if(param1 == 3)
         {
            return "闪避";
         }
         if(param1 == 4)
         {
            return "致命";
         }
         if(param1 == 5)
         {
            return "HP";
         }
         if(param1 == 6)
         {
            return "MP";
         }
         if(param1 == 7)
         {
            return "命中";
         }
         return "";
      }
      
      public static function getKeysByType(param1:int) : Vector.<int>
      {
         var _loc3_:JewelryInfo = null;
         var _loc2_:Vector.<int> = new Vector.<int>();
         if(_allValues == null)
         {
            _allValues = _dataMap.getValues();
            _allValues.sort(sortHandle);
         }
         for each(_loc3_ in _allValues)
         {
            if(param1 == 0 || _loc3_.propertyType == param1)
            {
               _loc2_.push(_loc3_.itemID);
            }
         }
         return _loc2_;
      }
      
      private static function sortHandle(param1:JewelryInfo, param2:JewelryInfo) : int
      {
         if(param1.type > param2.type)
         {
            return 1;
         }
         if(param1.type < param2.type)
         {
            return -1;
         }
         if(param1.level > param2.level)
         {
            return 1;
         }
         if(param1.level < param2.level)
         {
            return -1;
         }
         return 0;
      }
      
      public static function getValue(param1:int) : JewelryInfo
      {
         return _dataMap.getValue(param1) as JewelryInfo;
      }
      
      public static function getNextLevelInfo(param1:int) : JewelryInfo
      {
         var _loc3_:Array = null;
         var _loc4_:JewelryInfo = null;
         var _loc2_:JewelryInfo = getValue(param1);
         if(_loc2_)
         {
            _loc3_ = _dataMap.getValues();
            for each(_loc4_ in _loc3_)
            {
               if(_loc4_.type == _loc2_.type && _loc2_.level + 1 == _loc4_.level)
               {
                  return _loc4_;
               }
            }
         }
         return null;
      }
   }
}

