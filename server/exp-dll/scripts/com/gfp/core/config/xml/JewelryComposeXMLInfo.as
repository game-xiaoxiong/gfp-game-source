package com.gfp.core.config.xml
{
   import com.gfp.core.info.JewelryComposeInfo;
   import org.taomee.ds.HashMap;
   
   public class JewelryComposeXMLInfo
   {
      
      private static var _dataMap:HashMap;
      
      private static var equipXmlClass:Class = JewelryComposeXMLInfo_equipXmlClass;
      
      setup();
      
      public function JewelryComposeXMLInfo()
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
         var _loc4_:JewelryComposeInfo = null;
         var _loc5_:XMLList = null;
         var _loc6_:int = 0;
         var _loc7_:XML = null;
         var _loc2_:XMLList = param1.descendants("Method");
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new JewelryComposeInfo();
            _loc4_.itemID = int(_loc3_.@Mode);
            _loc5_ = _loc3_.OutItem;
            _loc6_ = 0;
            for each(_loc7_ in _loc5_)
            {
               if(_loc6_ == 0)
               {
                  _loc4_.purpleEquiptID = int(_loc7_.@ID);
               }
               else if(_loc6_ == 1)
               {
                  _loc4_.blueEquiptID = int(_loc7_.@ID);
               }
               else if(_loc6_ == 2)
               {
                  _loc4_.greenEquiptID = int(_loc7_.@ID);
               }
               _loc6_++;
            }
            _dataMap.add(_loc4_.itemID,_loc4_);
         }
      }
      
      public static function getKeys() : Array
      {
         return _dataMap.getKeys();
      }
      
      public static function getValue(param1:int) : JewelryComposeInfo
      {
         return _dataMap.getValue(param1) as JewelryComposeInfo;
      }
   }
}

