package com.gfp.core.config.xml
{
   import org.taomee.ds.HashMap;
   
   public class TreasureXMLInfo
   {
      
      private static var _dataHash:HashMap;
      
      private static var xmlClass:Class = TreasureXMLInfo_xmlClass;
      
      setup();
      
      public function TreasureXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc2_:XML = null;
         var _loc3_:uint = 0;
         var _loc1_:XMLList = XML(new xmlClass()).elements("Box");
         _dataHash = new HashMap();
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = uint(_loc2_.@ID);
            _dataHash.add(_loc3_,_loc2_);
         }
      }
      
      public static function getQuality(param1:uint) : uint
      {
         var _loc2_:XML = _dataHash.getValue(param1);
         if(_loc2_)
         {
            return uint(_loc2_.@Quality);
         }
         return 0;
      }
   }
}

