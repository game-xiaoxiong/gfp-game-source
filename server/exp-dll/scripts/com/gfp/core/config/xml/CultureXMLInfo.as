package com.gfp.core.config.xml
{
   import com.gfp.core.info.culture.CultureInfo;
   import flash.utils.Dictionary;
   
   public class CultureXMLInfo
   {
      
      private static var _dataHash:Dictionary;
      
      setup();
      
      public function CultureXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
      }
      
      public static function getInfo(param1:int) : CultureInfo
      {
         return _dataHash[param1];
      }
      
      public static function getMap() : Dictionary
      {
         return _dataHash;
      }
      
      public static function getKeys() : Array
      {
         var _loc2_:* = undefined;
         var _loc1_:Array = [];
         for(_loc2_ in _dataHash)
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
   }
}

