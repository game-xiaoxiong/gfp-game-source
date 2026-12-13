package com.gfp.core.config.xml
{
   import com.gfp.core.config.XmlConfig;
   import com.gfp.core.info.EscortConfigInfo;
   import org.taomee.ds.HashMap;
   
   public class EscortXMLInfo
   {
      
      private static var map:HashMap;
      
      private static var indexMap:HashMap;
      
      private static var indexArr:Array = ["type","endNPC"];
      
      setup();
      
      public function EscortXMLInfo()
      {
         super();
      }
      
      public static function setup() : void
      {
         var _loc3_:XML = null;
         var _loc4_:EscortConfigInfo = null;
         map = new HashMap();
         indexMap = new HashMap();
         var _loc1_:XML = XmlConfig.escortXML;
         var _loc2_:XMLList = _loc1_.descendants("escort");
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new EscortConfigInfo(_loc3_);
            map.add(_loc4_.id,_loc4_);
         }
         indexMap = XmlConfig.createDataIndex(indexArr,map);
      }
      
      public static function getStartNpcByID(param1:int) : int
      {
         var _loc2_:EscortConfigInfo = getConfigInfoById(param1);
         if(_loc2_ != null)
         {
            return _loc2_.startNPC;
         }
         return 0;
      }
      
      public static function getEndNpcById(param1:int) : int
      {
         var _loc2_:EscortConfigInfo = getConfigInfoById(param1);
         if(_loc2_ != null)
         {
            return _loc2_.endNPC;
         }
         return 0;
      }
      
      public static function getNameById(param1:int) : String
      {
         var _loc2_:EscortConfigInfo = getConfigInfoById(param1);
         if(_loc2_ != null)
         {
            return _loc2_.name;
         }
         return "";
      }
      
      public static function getEscortType(param1:int) : int
      {
         var _loc2_:EscortConfigInfo = getConfigInfoById(param1);
         if(_loc2_ != null)
         {
            return _loc2_.type;
         }
         return 0;
      }
      
      private static function getConfigInfoById(param1:int) : EscortConfigInfo
      {
         return map.getValue(param1);
      }
      
      public static function getEscortPath(param1:int) : Array
      {
         var _loc2_:EscortConfigInfo = getConfigInfoById(param1);
         if(_loc2_ != null)
         {
            return _loc2_.pathArr;
         }
         return null;
      }
      
      public static function getEscortTollgate(param1:int) : Array
      {
         var _loc2_:EscortConfigInfo = getConfigInfoById(param1);
         if(_loc2_ != null)
         {
            return _loc2_.tollgateArr;
         }
         return null;
      }
      
      public static function getStartAlert(param1:int) : String
      {
         var _loc2_:EscortConfigInfo = getConfigInfoById(param1);
         if(_loc2_ != null)
         {
            return _loc2_.startAlert;
         }
         return null;
      }
      
      public static function getFightAlert(param1:int) : String
      {
         var _loc2_:EscortConfigInfo = getConfigInfoById(param1);
         if(_loc2_ != null)
         {
            return _loc2_.fightAlert;
         }
         return null;
      }
      
      public static function getSwapID(param1:int) : uint
      {
         var _loc2_:EscortConfigInfo = getConfigInfoById(param1);
         if(_loc2_ != null)
         {
            return _loc2_.swapID;
         }
         return null;
      }
      
      public static function getStartDialogs(param1:int) : Array
      {
         var _loc2_:EscortConfigInfo = getConfigInfoById(param1);
         if(_loc2_ != null)
         {
            return _loc2_.startDialogs;
         }
         return null;
      }
      
      public static function getEndDialogs(param1:int) : Array
      {
         var _loc2_:EscortConfigInfo = getConfigInfoById(param1);
         if(_loc2_ != null)
         {
            return _loc2_.endDialogs;
         }
         return null;
      }
      
      public static function getFailAlert(param1:int) : String
      {
         var _loc2_:EscortConfigInfo = getConfigInfoById(param1);
         if(_loc2_ != null)
         {
            return _loc2_.failAlert;
         }
         return null;
      }
   }
}

