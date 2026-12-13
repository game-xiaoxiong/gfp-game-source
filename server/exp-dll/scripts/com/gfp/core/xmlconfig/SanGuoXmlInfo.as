package com.gfp.core.xmlconfig
{
   import com.gfp.core.info.SanGuoCityNodeInfo;
   import org.taomee.ds.HashMap;
   
   public class SanGuoXmlInfo
   {
      
      private static var _cityData:HashMap = new HashMap();
      
      setup();
      
      public function SanGuoXmlInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
      }
      
      public static function getCity(param1:int) : SanGuoCityNodeInfo
      {
         return _cityData.getValue(param1);
      }
      
      public static function getCitys() : Array
      {
         return _cityData.getValues();
      }
      
      private static function parseNode(param1:SanGuoCityNodeInfo, param2:XML) : void
      {
         var _loc5_:String = null;
         param1.name = param2.@name;
         param1.def = parseInt(param2.@def);
         param1.isShouDu = param2.@soudu.toString() == "1";
         var _loc3_:Array = param2.@connect.toString().split(" ");
         var _loc4_:Vector.<int> = new Vector.<int>();
         for each(_loc5_ in _loc3_)
         {
            _loc4_.push(parseInt(_loc5_));
         }
         param1.connectCitys = _loc4_;
      }
   }
}

