package com.gfp.core.config.xml
{
   import com.gfp.core.info.itemsUpgrade.ItemsUpgradeInfo;
   import org.taomee.ds.HashMap;
   
   public class ItemsUpgradeXMLInfo
   {
      
      private static var _dataMap:HashMap;
      
      private static var xmlClass:Class = ItemsUpgradeXMLInfo_xmlClass;
      
      setup();
      
      public function ItemsUpgradeXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc2_:XML = null;
         _dataMap = new HashMap();
         var _loc1_:XMLList = XML(new xmlClass()).elements("Index");
         for each(_loc2_ in _loc1_)
         {
            _dataMap.add(uint(_loc2_.@ID),new ItemsUpgradeInfo(_loc2_));
         }
      }
      
      public static function getInfoByID(param1:uint) : ItemsUpgradeInfo
      {
         return _dataMap.getValue(param1) as ItemsUpgradeInfo;
      }
      
      public static function getIDBySourceEquipID(param1:uint) : int
      {
         var _loc3_:ItemsUpgradeInfo = null;
         var _loc2_:int = -1;
         var _loc4_:Array = _dataMap.getValues();
         for each(_loc3_ in _loc4_)
         {
            if(_loc3_.sourceItems.length == 1)
            {
               if(uint(_loc3_.sourceItems[0].id) == param1)
               {
                  return _loc3_.id;
               }
            }
         }
         return -1;
      }
      
      public static function getIDBySourceAndDest(param1:uint, param2:uint) : int
      {
         var _loc4_:ItemsUpgradeInfo = null;
         var _loc3_:int = -1;
         var _loc5_:Array = _dataMap.getValues();
         for each(_loc4_ in _loc5_)
         {
            if(_loc4_.sourceItems.length == 1)
            {
               if(uint(_loc4_.sourceItems[0].id) == param1)
               {
                  if(_loc4_.destItems.length == 1)
                  {
                     if(uint(_loc4_.destItems[0].id) == param2)
                     {
                        return _loc4_.id;
                     }
                  }
               }
            }
         }
         return -1;
      }
   }
}

