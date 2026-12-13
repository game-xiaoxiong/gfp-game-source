package com.gfp.core.config.xml
{
   import org.taomee.ds.HashMap;
   
   public class ShopXMLInfo
   {
      
      private static var _dataMap:HashMap;
      
      private static var _item:XML;
      
      private static var xmlClass:Class = ShopXMLInfo_xmlClass;
      
      setup();
      
      public function ShopXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc2_:XML = null;
         _dataMap = new HashMap();
         var _loc1_:XMLList = XML(new xmlClass()).elements("shop");
         for each(_loc2_ in _loc1_)
         {
            _dataMap.add(uint(_loc2_.@id),_loc2_);
         }
      }
      
      public static function getName(param1:uint) : String
      {
         _item = _dataMap.getValue(param1);
         if(_item)
         {
            return String(_item.@name);
         }
         return "";
      }
      
      public static function getItems(param1:uint) : String
      {
         _item = _dataMap.getValue(param1);
         if(_item)
         {
            return String(_item.@items);
         }
         return "";
      }
      
      public static function getSwaps(param1:uint) : String
      {
         _item = _dataMap.getValue(param1);
         if(_item)
         {
            return String(_item.@swapitems);
         }
         return "";
      }
      
      public static function getSortType(param1:uint) : uint
      {
         _item = _dataMap.getValue(param1);
         if(_item)
         {
            return uint(_item.@sortType);
         }
         return 0;
      }
      
      public static function getModule(param1:uint) : String
      {
         _item = _dataMap.getValue(param1);
         if(_item)
         {
            return String(_item.@module);
         }
         return "";
      }
   }
}

