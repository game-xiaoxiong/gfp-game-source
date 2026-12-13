package com.gfp.core.config.xml
{
   import com.gfp.core.info.RoleEquipInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import org.taomee.ds.HashMap;
   
   public class RoleEquipsXMLInfo
   {
      
      private static var _dataMap:HashMap;
      
      private static var _xmlClass:Class = RoleEquipsXMLInfo__xmlClass;
      
      setup();
      
      public function RoleEquipsXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         _dataMap = new HashMap();
         parseXML(XML(new _xmlClass()));
      }
      
      private static function parseXML(param1:XML) : void
      {
         var _loc3_:XML = null;
         var _loc4_:RoleEquipInfo = null;
         var _loc2_:XMLList = param1.elements("equip");
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new RoleEquipInfo(_loc3_);
            _dataMap.add(_loc4_.roleType,_loc4_);
         }
      }
      
      public static function getEquips(param1:uint, param2:uint) : Vector.<SingleEquipInfo>
      {
         var _loc5_:XML = null;
         var _loc6_:XMLList = null;
         var _loc7_:XML = null;
         var _loc8_:XMLList = null;
         var _loc9_:XML = null;
         var _loc10_:SingleEquipInfo = null;
         var _loc3_:RoleEquipInfo = _dataMap.getValue(param1);
         var _loc4_:Vector.<SingleEquipInfo> = new Vector.<SingleEquipInfo>();
         if(_loc3_)
         {
            _loc5_ = new XML();
            _loc6_ = _loc3_.equips;
            for each(_loc7_ in _loc6_)
            {
               if(uint(_loc7_.@id) == param2)
               {
                  _loc5_ = _loc7_;
                  break;
               }
            }
            _loc8_ = _loc5_.elements("item");
            for each(_loc9_ in _loc8_)
            {
               _loc10_ = new SingleEquipInfo();
               _loc10_.itemID = uint(_loc9_.@id);
               _loc4_.push(_loc10_);
            }
         }
         return _loc4_;
      }
   }
}

