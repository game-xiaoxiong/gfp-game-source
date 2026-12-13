package com.gfp.core.config
{
   import org.taomee.ds.HashMap;
   
   public class XmlConfig
   {
      
      private static var _escortXML:XML;
      
      private static var escortXmlClass:Class = XmlConfig_escortXmlClass;
      
      public function XmlConfig()
      {
         super();
      }
      
      public static function get escortXML() : XML
      {
         if(_escortXML == null)
         {
            _escortXML = XML(new escortXmlClass());
         }
         return _escortXML;
      }
      
      public static function createDataIndex(param1:Array, param2:HashMap) : HashMap
      {
         var _loc4_:String = null;
         var _loc3_:HashMap = new HashMap();
         for each(_loc4_ in param1)
         {
            createIndex(_loc4_,param2,_loc3_);
         }
         return _loc3_;
      }
      
      private static function createIndex(param1:String, param2:HashMap, param3:HashMap) : void
      {
         var _loc6_:Object = null;
         var _loc7_:Array = null;
         var _loc4_:HashMap = param3.getValue(param1);
         if(_loc4_ == null)
         {
            _loc4_ = new HashMap();
            param3.add(param1,_loc4_);
         }
         var _loc5_:Array = param2.getValues();
         for each(_loc6_ in _loc5_)
         {
            _loc7_ = _loc4_.getValue(_loc6_[param1]);
            if(_loc7_ == null)
            {
               _loc7_ = new Array();
               _loc4_.add(_loc6_[param1],_loc7_);
            }
            _loc7_.push(_loc6_);
         }
      }
   }
}

