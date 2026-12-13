package com.gfp.core.config.xml
{
   import org.taomee.ds.HashMap;
   
   public class ItemGuideXMLInfo
   {
      
      private static var _itemMap:HashMap;
      
      private static var _summonMap:HashMap;
      
      private static var _soulMap:HashMap;
      
      private static var _xmlClass:Class = ItemGuideXMLInfo__xmlClass;
      
      setup();
      
      public function ItemGuideXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc3_:XML = null;
         _itemMap = new HashMap();
         _summonMap = new HashMap();
         _soulMap = new HashMap();
         var _loc1_:XML = XML(new _xmlClass());
         var _loc2_:XMLList = _loc1_.descendants("Item");
         for each(_loc3_ in _loc2_)
         {
            _itemMap.add(int(_loc3_.@ID),String(_loc3_.@Tran));
         }
         _loc2_ = _loc1_.descendants("Summon");
         for each(_loc3_ in _loc2_)
         {
            _summonMap.add(int(_loc3_.@ID),String(_loc3_.@Tran));
         }
         _loc2_ = _loc1_.descendants("Hero");
         for each(_loc3_ in _loc2_)
         {
            _soulMap.add(int(_loc3_.@ID),String(_loc3_.@Tran));
         }
      }
      
      public static function getItemTran(param1:int) : String
      {
         return String(_itemMap.getValue(param1));
      }
      
      public static function getSummonTran(param1:int) : String
      {
         return String(_summonMap.getValue(param1));
      }
      
      public static function getSoulTran(param1:int) : String
      {
         return String(_soulMap.getValue(param1));
      }
   }
}

