package com.gfp.core.config.xml
{
   import org.taomee.ds.HashMap;
   
   public class VirtualXmlInfo
   {
      
      private static var _dataMap:HashMap;
      
      private static var cls:Class = VirtualXmlInfo_cls;
      
      setup();
      
      public function VirtualXmlInfo()
      {
         super();
      }
      
      public static function setup() : void
      {
         _dataMap = new HashMap();
         var _loc1_:XML = XML(new cls());
         parseItemXMLList(_loc1_);
      }
      
      private static function parseItemXMLList(param1:XML) : void
      {
         var _loc3_:XML = null;
         var _loc2_:XMLList = param1.descendants("Item");
         for each(_loc3_ in _loc2_)
         {
            _dataMap.add(uint(_loc3_.@ID),_loc3_);
         }
      }
      
      public static function getItemName(param1:uint) : String
      {
         var _loc3_:String = null;
         var _loc2_:XML = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return String(_loc2_.@Name);
         }
         return "";
      }
   }
}

