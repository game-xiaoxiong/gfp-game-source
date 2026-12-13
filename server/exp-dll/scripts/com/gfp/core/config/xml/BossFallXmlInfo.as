package com.gfp.core.config.xml
{
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.utils.StringConstants;
   import org.taomee.ds.HashMap;
   
   public class BossFallXmlInfo
   {
      
      private static var _dataMap:HashMap;
      
      private static var itemLimitXmlClass:Class = BossFallXmlInfo_itemLimitXmlClass;
      
      setup();
      
      public function BossFallXmlInfo()
      {
         super();
      }
      
      public static function setup() : void
      {
         _dataMap = new HashMap();
         var _loc1_:XML = XML(new itemLimitXmlClass());
         parseItemXMLList(_loc1_);
      }
      
      private static function parseItemXMLList(param1:XML) : void
      {
         var _loc3_:XML = null;
         var _loc2_:XMLList = param1.descendants("fall");
         for each(_loc3_ in _loc2_)
         {
            _dataMap.add(uint(_loc3_.@id),_loc3_);
         }
      }
      
      public static function getItem(param1:uint) : Array
      {
         var _loc4_:XML = null;
         var _loc5_:String = null;
         var _loc6_:SingleEquipInfo = null;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:XML = _dataMap.getValue(param1);
         var _loc3_:Array = [];
         if(_loc2_)
         {
            for each(_loc4_ in _loc2_.descendants("fallEquip"))
            {
               _loc6_ = new SingleEquipInfo();
               _loc6_.itemID = int(_loc4_.@id);
               _loc6_.strengthenLV = int(_loc4_.@strengthenLV);
               _loc7_ = _loc4_.@legend.toString().split(" ");
               _loc8_ = 0;
               while(_loc8_ < _loc7_.length)
               {
                  if(_loc8_ > 2)
                  {
                     break;
                  }
                  _loc6_["legendValue" + (_loc8_ + 1)] = int(_loc7_[_loc8_]);
                  _loc8_++;
               }
               _loc9_ = int(_loc4_.@roleType);
               if(_loc9_ == 0 || _loc9_ == MainManager.roleType)
               {
                  _loc3_.push(_loc6_);
               }
            }
            _loc5_ = _loc2_.@item;
            if(_loc5_ != "")
            {
               _loc3_ = _loc3_.concat(_loc5_.split(StringConstants.TASK_PARAM_SIGN));
            }
         }
         return _loc3_;
      }
      
      public static function getDescription(param1:uint) : String
      {
         var _loc3_:String = null;
         var _loc2_:XML = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.@description;
         }
         return null;
      }
      
      public static function getRoleType(param1:uint) : uint
      {
         var _loc3_:uint = 0;
         var _loc2_:XML = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return uint(_loc2_.@roleType);
         }
         return null;
      }
      
      public static function getSkill(param1:uint) : uint
      {
         var _loc3_:uint = 0;
         var _loc2_:XML = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return uint(_loc2_.@skillID);
         }
         return null;
      }
   }
}

