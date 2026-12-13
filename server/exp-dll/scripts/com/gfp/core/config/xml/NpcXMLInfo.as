package com.gfp.core.config.xml
{
   import com.gfp.core.info.NpcInstanceInfo;
   import com.gfp.core.utils.Direction;
   import com.gfp.core.utils.TimeUtil;
   import flash.geom.Point;
   import org.taomee.ds.HashMap;
   
   public class NpcXMLInfo
   {
      
      private static var _dataMap:HashMap;
      
      private static var _mapNpcMap:HashMap;
      
      private static var _npcNameMap:HashMap;
      
      private static var xmlClass:Class = NpcXMLInfo_xmlClass;
      
      public static const GF_HELPER_ID:uint = 1000;
      
      setup();
      
      public function NpcXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc5_:NpcInstanceInfo = null;
         var _loc7_:Array = null;
         _dataMap = new HashMap();
         _mapNpcMap = new HashMap();
         _npcNameMap = new HashMap();
         var _loc1_:Date = TimeUtil.getSeverDateObject();
         var _loc2_:XML = XML(new xmlClass());
         var _loc3_:XMLList = _loc2_.elements("node");
         var _loc4_:int = _loc3_.length();
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            _loc2_ = _loc3_[_loc6_] as XML;
            _loc5_ = new NpcInstanceInfo(_loc2_);
            _dataMap.add(_loc5_.id,_loc5_);
            _npcNameMap.add(RoleXMLInfo.getName(_loc5_.id),_loc5_.id);
            _loc7_ = _mapNpcMap.getValue(_loc5_.mapId);
            if(_loc7_ == null)
            {
               _loc7_ = new Array();
               _mapNpcMap.add(_loc5_.mapId,_loc7_);
            }
            _loc7_.push(_loc5_);
            _loc6_++;
         }
      }
      
      public static function getNpcListByMapId(param1:int) : Array
      {
         var _loc2_:Array = _mapNpcMap.getValue(param1);
         if(_loc2_ == null)
         {
            _loc2_ = new Array();
            _mapNpcMap.add(param1,_loc2_);
         }
         return _loc2_;
      }
      
      public static function getNpcIdByName(param1:String) : int
      {
         return int(_npcNameMap.getValue(param1));
      }
      
      public static function getNpcDirection(param1:int) : String
      {
         var _loc2_:NpcInstanceInfo = getNpcInstanceById(param1);
         var _loc3_:uint = 0;
         if(_loc2_)
         {
            return _loc2_.dir;
         }
         return Direction.RIGHT;
      }
      
      public static function getNpcPos(param1:int) : Point
      {
         var _loc2_:NpcInstanceInfo = getNpcInstanceById(param1);
         if(_loc2_)
         {
            return _loc2_.pos;
         }
         return null;
      }
      
      public static function getTtranPos(param1:int) : Point
      {
         var _loc2_:NpcInstanceInfo = getNpcInstanceById(param1);
         if(_loc2_)
         {
            return _loc2_.tranPos;
         }
         return null;
      }
      
      public static function getNpcMapId(param1:int) : int
      {
         var _loc2_:NpcInstanceInfo = getNpcInstanceById(param1);
         if(_loc2_)
         {
            return _loc2_.mapId;
         }
         return 1;
      }
      
      public static function getNpcMapNameByNpcId(param1:int) : String
      {
         return MapXMLInfo.getName(getNpcMapId(param1));
      }
      
      public static function getNpcInstanceById(param1:int) : NpcInstanceInfo
      {
         return _dataMap.getValue(param1);
      }
      
      public static function getTranPosStr(param1:int) : String
      {
         var _loc2_:NpcInstanceInfo = getNpcInstanceById(param1);
         if(_loc2_)
         {
            return _loc2_.mapId + "," + _loc2_.tranPos.x + "," + _loc2_.tranPos.y;
         }
         return "";
      }
   }
}

