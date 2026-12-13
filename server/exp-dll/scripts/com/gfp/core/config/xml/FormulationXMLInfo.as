package com.gfp.core.config.xml
{
   import com.gfp.core.info.item.RecipeActivityInfo;
   import com.gfp.core.info.item.RecipeInfo;
   import com.gfp.core.utils.ArrayUtilGFP;
   import org.taomee.ds.HashMap;
   
   public class FormulationXMLInfo
   {
      
      private static var _activityMap:HashMap;
      
      private static var _dataMap:HashMap;
      
      private static var _typeMap:HashMap;
      
      private static var _levelMap:HashMap;
      
      private static var xmlClass:Class = FormulationXMLInfo_xmlClass;
      
      setup();
      
      public function FormulationXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc3_:XML = null;
         var _loc4_:XMLList = null;
         var _loc5_:XML = null;
         _activityMap = new HashMap();
         _dataMap = new HashMap();
         var _loc1_:XML = XML(new xmlClass());
         var _loc2_:XMLList = _loc1_.elements("Activity");
         for each(_loc3_ in _loc2_)
         {
            _activityMap.add(uint(_loc3_.@ID),new RecipeActivityInfo(_loc3_));
         }
         _loc4_ = _loc1_.elements("Formulation");
         for each(_loc5_ in _loc4_)
         {
            _dataMap.add(uint(_loc5_.@FormulationID),new RecipeInfo(_loc5_));
         }
         initTypeMap();
      }
      
      private static function initTypeMap() : void
      {
         var _loc4_:RecipeInfo = null;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         _typeMap = new HashMap();
         _levelMap = new HashMap();
         var _loc1_:Array = _dataMap.getValues();
         var _loc2_:int = int(_loc1_.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _loc1_[_loc3_] as RecipeInfo;
            _loc5_ = int(_loc4_.medicineType);
            _loc6_ = _typeMap.getValue(_loc5_);
            if(_loc6_ == null)
            {
               _loc6_ = new Array();
               _typeMap.add(_loc5_,_loc6_);
            }
            _loc6_.push(_loc4_);
            _loc7_ = _loc4_.needLv;
            _loc6_ = _levelMap.getValue(_loc7_);
            if(_loc6_ == null)
            {
               _loc6_ = new Array();
               _levelMap.add(_loc7_,_loc6_);
            }
            _loc6_.push(_loc4_);
            _loc3_++;
         }
         sortTypeMap();
         sortLevelMap();
      }
      
      private static function sortTypeMap() : void
      {
         var _loc4_:Array = null;
         var _loc1_:Array = _typeMap.getValues();
         var _loc2_:uint = _loc1_.length;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _loc1_[_loc3_];
            ArrayUtilGFP.sortOnESC("useLv",_loc4_);
            _loc3_++;
         }
      }
      
      private static function sortLevelMap() : void
      {
         var _loc4_:Array = null;
         var _loc1_:Array = _levelMap.getValues();
         var _loc2_:uint = _loc1_.length;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _loc1_[_loc3_];
            ArrayUtilGFP.sortOnESC("useLv",_loc4_);
            _loc3_++;
         }
      }
      
      public static function getRecipe(param1:uint) : RecipeInfo
      {
         return _dataMap.getValue(param1);
      }
      
      public static function getLimitLevel(param1:uint) : uint
      {
         var _loc2_:RecipeInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.levelLimit;
         }
         return 0;
      }
      
      public static function getRecipesByLevel(param1:uint) : Array
      {
         var _loc2_:Array = _levelMap.getValue(param1);
         return _loc2_ == null ? new Array() : _loc2_;
      }
      
      public static function getRecipesByType(param1:int) : Array
      {
         var _loc2_:Array = _typeMap.getValue(param1);
         return _loc2_ == null ? new Array() : _loc2_;
      }
      
      public static function getActivityList() : Array
      {
         return _activityMap.getValues();
      }
   }
}

