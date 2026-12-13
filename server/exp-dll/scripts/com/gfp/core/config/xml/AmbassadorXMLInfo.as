package com.gfp.core.config.xml
{
   import com.gfp.core.info.AmbassadorAwardInfo;
   import org.taomee.ds.HashMap;
   
   public class AmbassadorXMLInfo
   {
      
      private static var _dataMap:HashMap;
      
      private static var xmlClass:Class = AmbassadorXMLInfo_xmlClass;
      
      setup();
      
      public function AmbassadorXMLInfo()
      {
         super();
      }
      
      public static function setup() : void
      {
         var _loc3_:XML = null;
         var _loc4_:AmbassadorAwardInfo = null;
         _dataMap = new HashMap();
         var _loc1_:XML = new XML(new xmlClass());
         var _loc2_:XMLList = _loc1_.descendants("step");
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new AmbassadorAwardInfo(_loc3_);
            _dataMap.add(_loc4_.id,_loc4_);
         }
      }
      
      public static function getAwardInfoByID(param1:int) : AmbassadorAwardInfo
      {
         return _dataMap.getValue(param1);
      }
   }
}

