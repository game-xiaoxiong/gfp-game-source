package com.gfp.core.config.xml
{
   import com.gfp.core.info.SearchGodInfo;
   import org.taomee.ds.HashMap;
   
   public class SearchGodXMLInfo
   {
      
      private static var _dataMap:HashMap;
      
      private static var xmlClass:Class = SearchGodXMLInfo_xmlClass;
      
      setup();
      
      public function SearchGodXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc2_:XML = null;
         var _loc3_:SearchGodInfo = null;
         _dataMap = new HashMap();
         var _loc1_:XMLList = XML(new xmlClass()).elements("group");
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = new SearchGodInfo();
            _loc3_.initInfo(_loc2_);
            _dataMap.add(uint(_loc2_.@id),_loc3_);
         }
      }
      
      public static function getSGInfoById(param1:int) : SearchGodInfo
      {
         return _dataMap.getValue(param1);
      }
      
      public static function getAllGroup() : Vector.<SearchGodInfo>
      {
         var _loc1_:Vector.<SearchGodInfo> = new Vector.<SearchGodInfo>();
         var _loc2_:int = 0;
         while(_loc2_ < _dataMap.length)
         {
            _loc1_.push(_dataMap.getValue(_loc2_ + 1));
            _loc2_++;
         }
         return _loc1_;
      }
      
      public static function getGropNum() : int
      {
         return _dataMap.length;
      }
   }
}

