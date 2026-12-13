package com.gfp.core.config.xml
{
   import com.gfp.core.info.StrengthenMaterialInfo;
   import org.taomee.ds.HashMap;
   
   public class StrengthenMaterialXMLInfo
   {
      
      private static var xmlClass:Class = StrengthenMaterialXMLInfo_xmlClass;
      
      private static var _dataMap:HashMap = new HashMap();
      
      setup();
      
      public function StrengthenMaterialXMLInfo()
      {
         super();
      }
      
      public static function setup() : void
      {
         var _loc3_:XML = null;
         var _loc1_:XML = XML(new xmlClass());
         var _loc2_:XMLList = _loc1_.descendants("Material");
         for each(_loc3_ in _loc2_)
         {
            _dataMap.add(uint(_loc3_.@ID),new StrengthenMaterialInfo(_loc3_));
         }
      }
      
      public static function getInfoById(param1:int) : StrengthenMaterialInfo
      {
         return _dataMap.getValue(param1);
      }
      
      public static function getType(param1:int) : uint
      {
         var _loc2_:StrengthenMaterialInfo = getInfoById(param1);
         if(_loc2_)
         {
            return _loc2_.type;
         }
         return 0;
      }
   }
}

