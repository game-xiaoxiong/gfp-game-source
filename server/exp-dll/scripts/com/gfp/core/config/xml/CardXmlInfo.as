package com.gfp.core.config.xml
{
   import com.gfp.core.info.CardCategoryInfo;
   import com.gfp.core.info.CardConfigInfo;
   import org.taomee.ds.HashMap;
   
   public class CardXmlInfo
   {
      
      private static var _categoryMap:HashMap;
      
      private static var _cardMap:HashMap;
      
      private static var _cateGoryListMap:HashMap;
      
      private static var cardXmlClass:Class = CardXmlInfo_cardXmlClass;
      
      setup();
      
      public function CardXmlInfo()
      {
         super();
      }
      
      public static function setup() : void
      {
         _cardMap = new HashMap();
         _categoryMap = new HashMap();
         _cateGoryListMap = new HashMap();
         var _loc1_:XML = XML(new cardXmlClass());
         var _loc2_:XMLList = _loc1_.descendants("category");
         parseCategorys(_loc2_);
         var _loc3_:XMLList = _loc1_.descendants("card");
         parseCard(_loc3_);
      }
      
      private static function parseCategorys(param1:XMLList) : void
      {
         var _loc2_:XML = null;
         var _loc3_:CardCategoryInfo = null;
         for each(_loc2_ in param1)
         {
            _loc3_ = new CardCategoryInfo();
            _loc3_.initForXml(_loc2_);
            _categoryMap.add(_loc3_.id,_loc3_);
         }
      }
      
      private static function parseCard(param1:XMLList) : void
      {
         var _loc2_:XML = null;
         var _loc3_:String = null;
         var _loc4_:Array = null;
         for each(_loc2_ in param1)
         {
            _loc3_ = _loc2_.@categotyId;
            _loc4_ = _loc3_.split(",");
            addCategoryList(_loc4_,_loc2_);
         }
      }
      
      private static function addCategoryList(param1:Array, param2:XML) : void
      {
         var _loc3_:int = 0;
         var _loc4_:CardConfigInfo = null;
         for each(_loc3_ in param1)
         {
            _loc4_ = new CardConfigInfo();
            _loc4_.initForXml(param2);
            _loc4_.categoryId = _loc3_;
            _cardMap.add(_loc4_.id + "_" + _loc3_,_loc4_);
            addCategory(_loc3_,_loc4_);
         }
      }
      
      private static function addCategory(param1:int, param2:CardConfigInfo) : void
      {
         var _loc3_:Array = _cateGoryListMap.getValue(param1);
         if(_loc3_ == null)
         {
            _loc3_ = new Array();
            _cateGoryListMap.add(param1,_loc3_);
         }
         _loc3_.push(param2);
      }
      
      public static function getAllCategoryCardInfoArr() : Array
      {
         return _cateGoryListMap.getValues();
      }
      
      public static function getAllCategoryIdArr() : Array
      {
         return _cateGoryListMap.getKeys();
      }
      
      public static function getAllCards() : Array
      {
         return _cardMap.getValues();
      }
      
      public static function getCardArrByCatId(param1:int) : Array
      {
         return _cateGoryListMap.getValue(param1);
      }
      
      public static function getCategoryName(param1:int) : String
      {
         var _loc2_:CardCategoryInfo = _categoryMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.name;
         }
         return "";
      }
      
      public static function getCategoryNumByCateId(param1:int) : int
      {
         return getCardArrByCatId(param1).length;
      }
      
      public static function getCategorySwapId(param1:int) : int
      {
         var _loc2_:CardCategoryInfo = getCategoryInfoByCateId(param1);
         if(_loc2_)
         {
            return _loc2_.swapId;
         }
         return 0;
      }
      
      public static function getCategoryInfoByCateId(param1:int) : CardCategoryInfo
      {
         return _categoryMap.getValue(param1);
      }
      
      public static function getAllCardNum() : int
      {
         return _cardMap.getValues().length;
      }
      
      public static function getCostItemId(param1:int, param2:int) : int
      {
         var _loc3_:CardConfigInfo = getCardConfigInfo(param1,param2);
         if(_loc3_)
         {
            return _loc3_.costItemId;
         }
         return 0;
      }
      
      public static function getCardConfigInfo(param1:int, param2:int) : CardConfigInfo
      {
         var _loc3_:String = param1 + "_" + param2;
         return _cardMap.getValue(_loc3_);
      }
   }
}

