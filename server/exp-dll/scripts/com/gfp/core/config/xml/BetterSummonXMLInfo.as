package com.gfp.core.config.xml
{
   import com.gfp.core.info.BetterSummonConfigInfo;
   import org.taomee.ds.HashMap;
   
   public class BetterSummonXMLInfo
   {
      
      private static var _summonHash:HashMap;
      
      public static var _summonList:XMLList;
      
      private static var xmlClass:Class = BetterSummonXMLInfo_xmlClass;
      
      setup();
      
      public function BetterSummonXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc2_:XML = null;
         var _loc3_:uint = 0;
         var _loc4_:BetterSummonConfigInfo = null;
         var _loc1_:XMLList = XML(new xmlClass()).elements("Summon");
         _summonList = _loc1_;
         _summonHash = new HashMap();
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = uint(_loc2_.@ID);
            _loc4_ = new BetterSummonConfigInfo(_loc2_);
            _summonHash.add(_loc3_,_loc4_);
         }
      }
      
      public static function getLevel(param1:uint) : String
      {
         var _loc2_:BetterSummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.level;
         }
         return "";
      }
      
      public static function getCategory(param1:uint) : uint
      {
         var _loc2_:BetterSummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.category;
         }
         return 100;
      }
      
      public static function getGetWay(param1:uint) : String
      {
         var _loc2_:BetterSummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.getWay;
         }
         return "";
      }
      
      public static function getDes(param1:uint) : String
      {
         var _loc2_:BetterSummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.description;
         }
         return "";
      }
      
      public static function getPanel(param1:uint) : String
      {
         var _loc2_:BetterSummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.panel;
         }
         return "";
      }
      
      public static function getGuardKind(param1:uint) : int
      {
         var _loc2_:BetterSummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.guardKind;
         }
         return 100;
      }
      
      public static function getBetterSummonInfo(param1:int) : BetterSummonConfigInfo
      {
         return _summonHash.getValue(param1);
      }
      
      public static function getSummonList() : XMLList
      {
         return _summonList;
      }
   }
}

