package com.gfp.core.config.xml
{
   import org.taomee.ds.HashMap;
   
   public class KawaiiPetPanelHintXMLInfo
   {
      
      private static var _dataHash:HashMap;
      
      private static var xmlClass:Class = KawaiiPetPanelHintXMLInfo_xmlClass;
      
      setup();
      
      public function KawaiiPetPanelHintXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc2_:XML = null;
         var _loc3_:uint = 0;
         var _loc1_:XMLList = XML(new xmlClass()).elements("hint");
         _dataHash = new HashMap();
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = uint(_loc2_.@id);
            _dataHash.add(_loc3_,_loc2_.toString());
         }
      }
      
      public static function getRandomHint() : String
      {
         var _loc1_:int = _dataHash.length;
         var _loc2_:String = _dataHash.getValue(Math.round(Math.random() * _loc1_));
         if(!_loc2_ || _loc2_ == "")
         {
            return getRandomHint();
         }
         return _loc2_;
      }
   }
}

