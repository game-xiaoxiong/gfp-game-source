package com.gfp.core.config.xml
{
   import com.gfp.core.info.SubSuitInfo;
   import com.gfp.core.info.SuitInfo;
   import org.taomee.ds.HashMap;
   
   public class SuitXMLInfo
   {
      
      private static var _dataMap:HashMap;
      
      private static var xmlClass:Class = SuitXMLInfo_xmlClass;
      
      setup();
      
      public function SuitXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc2_:XML = null;
         _dataMap = new HashMap();
         var _loc1_:XMLList = XML(new xmlClass()).elements("Item");
         for each(_loc2_ in _loc1_)
         {
            _dataMap.add(uint(_loc2_.@ID),new SuitInfo(_loc2_));
         }
      }
      
      public static function getCloths(param1:uint) : Vector.<int>
      {
         var _loc2_:SuitInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.cloths;
         }
         return new Vector.<int>();
      }
      
      public static function getName(param1:uint) : String
      {
         var _loc2_:SuitInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.name;
         }
         return "";
      }
      
      public static function getClothsForItem(param1:uint) : Vector.<int>
      {
         var _loc3_:SuitInfo = null;
         var _loc2_:Array = _dataMap.getValues();
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_.cloths.indexOf(param1) != -1)
            {
               return _loc3_.cloths;
            }
         }
         return new Vector.<int>();
      }
      
      public static function getIDForItem(param1:uint) : uint
      {
         var _loc3_:SuitInfo = null;
         var _loc2_:Array = _dataMap.getValues();
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_.cloths.indexOf(param1) != -1)
            {
               return _loc3_.id;
            }
         }
         return 0;
      }
      
      public static function getIDsForItems(param1:Array) : Array
      {
         var _loc4_:SuitInfo = null;
         var _loc5_:uint = 0;
         var _loc2_:Array = [];
         var _loc3_:Array = _dataMap.getValues();
         for each(_loc4_ in _loc3_)
         {
            for each(_loc5_ in param1)
            {
               if(_loc4_.cloths.indexOf(_loc5_) != -1)
               {
                  _loc2_.push(_loc4_.id);
                  break;
               }
            }
         }
         return _loc2_;
      }
      
      public static function getIsVip(param1:uint) : Boolean
      {
         var _loc2_:SuitInfo = _dataMap.getValue(param1);
         return _loc2_.vipOnly;
      }
      
      public static function getSubSuitInfoVector(param1:int) : Vector.<SubSuitInfo>
      {
         var _loc2_:SuitInfo = _dataMap.getValue(param1);
         return _loc2_ ? _loc2_.subSuitInfos : new Vector.<SubSuitInfo>();
      }
   }
}

