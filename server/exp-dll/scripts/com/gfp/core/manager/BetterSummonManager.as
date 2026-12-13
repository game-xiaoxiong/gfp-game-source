package com.gfp.core.manager
{
   import com.gfp.core.config.xml.BetterSummonXMLInfo;
   import com.gfp.core.info.BetterSummonConfigInfo;
   
   public class BetterSummonManager
   {
      
      private static var _summonList:XMLList;
      
      public function BetterSummonManager()
      {
         super();
         _summonList = BetterSummonXMLInfo._summonList;
      }
      
      public static function getGuardFirst() : Array
      {
         return BetterSummonManager.getMonsterArray("0","登堂入室");
      }
      
      public static function getGuardSecond() : Array
      {
         return getMonsterArray("0","小有所成");
      }
      
      public static function getGuardThird() : Array
      {
         return getMonsterArray("0","最强仙兽");
      }
      
      public static function getFightFirst() : Array
      {
         return getMonsterArray("1","登堂入室");
      }
      
      public static function getFightSecond() : Array
      {
         return getMonsterArray("1","小有所成");
      }
      
      public static function getFightThird() : Array
      {
         return getMonsterArray("1","最强仙兽");
      }
      
      private static function getMonsterArray(param1:String, param2:String) : Array
      {
         var _loc4_:XML = null;
         var _loc3_:Array = new Array();
         _summonList = BetterSummonXMLInfo.getSummonList();
         for each(_loc4_ in _summonList)
         {
            if(_loc4_.@isEquip == param1 && _loc4_.@Value == param2)
            {
               _loc3_.push(_loc4_.@ID);
            }
         }
         return _loc3_;
      }
      
      public static function getBetterSummonInfoByID(param1:int) : BetterSummonConfigInfo
      {
         return BetterSummonXMLInfo.getBetterSummonInfo(param1);
      }
      
      public static function getCurrentKindValueByID(param1:int) : int
      {
         var _loc2_:int = BetterSummonXMLInfo.getGuardKind(param1);
         var _loc3_:Array = new Array();
         _loc3_ = GodGuardManager.instance.getCurrentGuardValue();
         return _loc3_[_loc2_ - 1];
      }
   }
}

