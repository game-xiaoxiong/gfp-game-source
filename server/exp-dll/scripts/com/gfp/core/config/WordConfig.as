package com.gfp.core.config
{
   public class WordConfig
   {
      
      public static var loading:Array = [];
      
      public static var map:Array = [];
      
      public static var tollgate:Array = [];
      
      private static const NODE:String = "node";
      
      public function WordConfig()
      {
         super();
      }
      
      public static function setup(param1:XML) : void
      {
         var _loc2_:XML = null;
         var _loc3_:XMLList = null;
         _loc3_ = param1.elements("loading");
         _loc3_ = _loc3_.elements(NODE);
         for each(_loc2_ in _loc3_)
         {
            loading.push(_loc2_.toString());
         }
         _loc3_ = param1.elements("map");
         _loc3_ = _loc3_.elements(NODE);
         for each(_loc2_ in _loc3_)
         {
            map.push(_loc2_.toString());
         }
         _loc3_ = param1.elements("tollgate");
         _loc3_ = _loc3_.elements(NODE);
         for each(_loc2_ in _loc3_)
         {
            tollgate.push(_loc2_.toString());
         }
      }
   }
}

