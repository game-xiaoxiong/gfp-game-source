package com.gfp.core.config.xml
{
   import com.gfp.core.info.SingleAwardInfo;
   import org.taomee.ds.HashMap;
   
   public class SingleAwardXMLInfo
   {
      
      private static var _dataHash:HashMap;
      
      private static var xmlClass:Class = SingleAwardXMLInfo_xmlClass;
      
      setup();
      
      public function SingleAwardXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc2_:XML = null;
         var _loc3_:SingleAwardInfo = null;
         var _loc1_:XMLList = XML(new xmlClass()).elements("Reward");
         _dataHash = new HashMap();
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = new SingleAwardInfo(_loc2_);
            _dataHash.add(_loc3_.id,_loc3_);
         }
      }
      
      public static function getInfo(param1:uint) : SingleAwardInfo
      {
         return _dataHash.getValue(param1);
      }
      
      public static function getInfos() : Array
      {
         return _dataHash.getValues();
      }
   }
}

