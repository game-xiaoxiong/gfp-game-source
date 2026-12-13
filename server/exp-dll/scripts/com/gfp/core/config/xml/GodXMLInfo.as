package com.gfp.core.config.xml
{
   import com.gfp.core.info.GodConfigInfo;
   import flash.utils.Dictionary;
   import org.taomee.ds.HashMap;
   
   public class GodXMLInfo
   {
      
      private static var _hash:HashMap;
      
      private static var _awakenAbleMap:Dictionary;
      
      private static var xmlClass:Class = GodXMLInfo_xmlClass;
      
      setup();
      
      public function GodXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc2_:XML = null;
         var _loc3_:GodConfigInfo = null;
         _hash = new HashMap();
         _awakenAbleMap = new Dictionary();
         var _loc1_:XMLList = XML(new xmlClass()).elements("Numen");
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = new GodConfigInfo(_loc2_);
            _hash.add(_loc3_.id,_loc3_);
            if(_loc3_.needGodID > 0)
            {
               _awakenAbleMap[_loc3_.needGodID] = _loc3_.id;
            }
         }
      }
      
      public static function getConfigInfo(param1:int) : GodConfigInfo
      {
         return _hash.getValue(param1) as GodConfigInfo;
      }
      
      public static function getAwakenGodID(param1:int) : int
      {
         return int(_awakenAbleMap[param1]);
      }
   }
}

