package com.gfp.core.config.xml
{
   import com.gfp.core.info.FeatureConfigInfo;
   import org.taomee.ds.HashMap;
   
   public class FeatureXMLInfo
   {
      
      private static var _map:HashMap;
      
      private static var _xmlClass:Class = FeatureXMLInfo__xmlClass;
      
      setup();
      
      public function FeatureXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc3_:XML = null;
         var _loc4_:FeatureConfigInfo = null;
         _map = new HashMap();
         var _loc1_:XML = XML(new _xmlClass());
         var _loc2_:XMLList = _loc1_.descendants("feature");
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new FeatureConfigInfo();
            _loc4_.id = int(_loc3_.@feature_id);
            _loc4_.name = String(_loc3_.@name);
            _loc4_.desc = String(_loc3_.@Des);
            _map.add(_loc4_.id,_loc4_);
         }
      }
      
      public static function getName(param1:int) : String
      {
         var _loc2_:FeatureConfigInfo = _map.getValue(param1) as FeatureConfigInfo;
         return _loc2_ ? _loc2_.name : null;
      }
      
      public static function getDesc(param1:int) : String
      {
         var _loc2_:FeatureConfigInfo = _map.getValue(param1) as FeatureConfigInfo;
         return _loc2_ ? _loc2_.desc : null;
      }
   }
}

