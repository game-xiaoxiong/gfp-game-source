package com.gfp.core.config.xml
{
   import com.adobe.serialization.json.JSON;
   import com.gfp.core.info.item.ProductInfo;
   import com.gfp.core.info.item.RongLianInfo;
   import com.gfp.core.info.item.SingleItemInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.utils.ArrayUtilGFP;
   import com.gfp.core.utils.NumberUtil;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import org.taomee.ds.HashMap;
   
   public class ComposeXMLInfo
   {
      
      private static var _dataMap:HashMap;
      
      private static var _typeMap:HashMap;
      
      private static var _rongLianMap:HashMap;
      
      private static var _rongLianArray:Array;
      
      private static var _rongLianIdMap:Dictionary;
      
      private static var _info:ProductInfo;
      
      private static var _rongLianList:Array;
      
      private static var xmlClass:Class = ComposeXMLInfo_xmlClass;
      
      private static var txtClass:Class = ComposeXMLInfo_txtClass;
      
      setup();
      
      public function ComposeXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc2_:XML = null;
         var _loc3_:XMLList = null;
         var _loc4_:ByteArray = null;
         var _loc5_:String = null;
         var _loc9_:RongLianInfo = null;
         var _loc10_:Array = null;
         var _loc11_:int = 0;
         var _loc12_:Array = null;
         var _loc13_:int = 0;
         var _loc14_:Array = null;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         _dataMap = new HashMap();
         var _loc1_:XMLList = XML(new xmlClass()).elements("Method");
         for each(_loc2_ in _loc1_)
         {
            _dataMap.add(uint(_loc2_.@MethodID),new ProductInfo(_loc2_));
         }
         initTypeMap();
         _rongLianMap = new HashMap();
         _loc3_ = XML(new xmlClass()).elements("Rong");
         for each(_loc2_ in _loc3_)
         {
            _loc9_ = parseRongLianInfo(_loc2_);
            _rongLianMap.add(_loc9_.id,_loc9_);
         }
         _loc4_ = new txtClass();
         _loc5_ = _loc4_.readUTFBytes(_loc4_.length);
         _loc4_.clear();
         _loc4_ = null;
         _loc5_ = _loc5_.replace(/\r|\n/g,"");
         _loc5_ = _loc5_.replace(/},}/g,"}}");
         _loc5_ = _loc5_.replace(/{/g,"[");
         _loc5_ = _loc5_.replace(/}/g,"]");
         if(_loc5_.charAt(_loc5_.length - 1) == ",")
         {
            _loc5_ = _loc5_.slice(0,_loc5_.length - 1);
         }
         var _loc6_:Object = com.adobe.serialization.json.JSON.decode("{\"data\":[" + _loc5_ + "]}");
         _rongLianArray = [];
         _rongLianIdMap = new Dictionary();
         var _loc7_:int = 0;
         _rongLianList = _loc6_.data;
         var _loc8_:int = 0;
         while(_loc8_ < _rongLianList.length)
         {
            _loc10_ = _rongLianList[_loc8_];
            _loc11_ = 0;
            while(_loc11_ < _loc10_.length)
            {
               _loc12_ = _loc10_[_loc11_];
               _loc13_ = 0;
               while(_loc13_ < _loc12_.length)
               {
                  _loc14_ = _loc12_[_loc13_];
                  _loc15_ = 0;
                  while(_loc15_ < _loc14_.length)
                  {
                     _loc16_ = int(_loc14_[_loc15_]);
                     if(_loc16_ != 0)
                     {
                        _rongLianIdMap[_loc16_] = _loc7_;
                     }
                     _loc15_++;
                  }
                  _loc7_++;
                  _loc13_++;
               }
               _rongLianArray = _rongLianArray.concat(_loc12_);
               _loc11_++;
            }
            _loc8_++;
         }
      }
      
      private static function createArray(param1:Array, param2:int, param3:Boolean) : Array
      {
         var _loc4_:Array = null;
         if(param1 == null || param1.length == 0)
         {
            return null;
         }
         if(param1.length == 1)
         {
            if(param2 == 0)
            {
               return param3 ? [param1[0]] : null;
            }
            return null;
         }
         if(param2 == 0)
         {
            _loc4_ = param3 ? [param1[param2],param1[param2 + 1]] : [param1[param2 + 1]];
         }
         else if(param2 == param1.length - 1)
         {
            _loc4_ = param3 ? [param1[param2 - 1],param1[param2]] : [param1[param2 - 1]];
         }
         else
         {
            _loc4_ = param3 ? [param1[param2 - 1],param1[param2],param1[param2 + 1]] : [param1[param2 - 1],param1[param2 + 1]];
         }
         var _loc5_:* = 0;
         while(_loc5_ < _loc4_.length)
         {
            if(_loc4_[_loc5_] == 0)
            {
               _loc4_.splice(_loc5_,1);
               _loc5_--;
            }
            _loc5_++;
         }
         if(_loc4_.length == 0)
         {
            return null;
         }
         return _loc4_;
      }
      
      public static function getRongLianNearInfo(param1:int) : Object
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:Object = null;
         var _loc6_:Array = null;
         var _loc7_:Boolean = false;
         var _loc8_:int = 0;
         var _loc9_:Array = null;
         if(_rongLianIdMap[param1] != undefined)
         {
            _loc2_ = int(_rongLianIdMap[param1]);
            _loc3_ = _rongLianArray[_loc2_];
            _loc4_ = _loc3_.indexOf(param1);
            _loc5_ = {};
            _loc5_.current = createArray(_loc3_,_loc4_,false);
            _loc5_.index = _loc4_;
            if(_loc2_ <= 0)
            {
               _loc5_.prev = null;
            }
            else
            {
               _loc6_ = _rongLianArray[_loc2_ - 1];
               _loc7_ = true;
               _loc8_ = 0;
               while(_loc8_ < _loc6_.length)
               {
                  if(_loc6_[_loc8_] != 0)
                  {
                     _loc7_ = false;
                     break;
                  }
                  _loc8_++;
               }
               if(_loc7_)
               {
                  _loc5_.prev = null;
               }
               else
               {
                  _loc5_.prev = createArray(_loc6_,_loc4_,true);
               }
            }
            if(_loc2_ >= _rongLianArray.length)
            {
               _loc5_.next = null;
            }
            else
            {
               _loc9_ = _rongLianArray[_loc2_ + 1];
               _loc7_ = true;
               _loc8_ = 0;
               while(_loc8_ < _loc9_.length)
               {
                  if(_loc9_[_loc8_] != 0)
                  {
                     _loc7_ = false;
                     break;
                  }
                  _loc8_++;
               }
               if(_loc7_)
               {
                  _loc5_.next = null;
               }
               else
               {
                  _loc5_.next = createArray(_loc9_,_loc4_,true);
               }
            }
            return _loc5_;
         }
         return null;
      }
      
      public static function getRongLianInfoById(param1:int) : RongLianInfo
      {
         return _rongLianMap.getValue(param1) as RongLianInfo;
      }
      
      public static function getRongLianInfo(param1:int, param2:int, param3:int) : RongLianInfo
      {
         var _loc5_:RongLianInfo = null;
         var _loc4_:Array = _rongLianMap.getValues();
         for each(_loc5_ in _loc4_)
         {
            if(_loc5_.contains(param1,param2,param3))
            {
               return _loc5_;
            }
         }
         return null;
      }
      
      private static function parseRongLianInfo(param1:XML) : RongLianInfo
      {
         var _loc4_:XML = null;
         var _loc5_:SingleItemInfo = null;
         var _loc2_:RongLianInfo = new RongLianInfo();
         _loc2_.id = int(param1.@id);
         _loc2_.quality = NumberUtil.parseStrToIntArray(param1.@quality);
         _loc2_.lvs = NumberUtil.parseStrToIntArray(param1.@lv);
         _loc2_.parts = NumberUtil.parseStrToIntArray(param1.@part);
         var _loc3_:XMLList = param1.InItem;
         for each(_loc4_ in _loc3_)
         {
            _loc5_ = new SingleItemInfo();
            _loc5_.itemID = uint(_loc4_.@ID);
            _loc5_.itemNum = uint(_loc4_.@Cnt);
            _loc2_.items.push(_loc5_);
         }
         return _loc2_;
      }
      
      public static function initTypeMap() : void
      {
         var _loc4_:ProductInfo = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         _typeMap = new HashMap();
         var _loc1_:Array = getProductList();
         var _loc2_:uint = _loc1_.length;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _loc1_[_loc3_] as ProductInfo;
            _loc5_ = int(_loc4_.itemID);
            _loc6_ = int(ItemXMLInfo.getEquipPart(_loc5_));
            _loc6_ = _loc6_ == 0 ? 99 : _loc6_;
            _loc7_ = _typeMap.getValue(_loc6_);
            if(_loc7_ == null)
            {
               _loc7_ = new Array();
               _typeMap.add(_loc6_,_loc7_);
            }
            if(_loc4_.roleType == 0 || _loc4_.roleType == MainManager.actorInfo.roleType)
            {
               _loc7_.push(_loc4_);
            }
            _loc3_++;
         }
         sortTypeMap();
      }
      
      private static function sortTypeMap() : void
      {
         var _loc4_:Array = null;
         var _loc1_:Array = _typeMap.getValues();
         var _loc2_:uint = _loc1_.length;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _loc1_[_loc3_];
            ArrayUtilGFP.sortOnESC("useLv",_loc4_);
            _loc3_++;
         }
      }
      
      public static function getInfo(param1:uint) : ProductInfo
      {
         return _dataMap.getValue(param1);
      }
      
      public static function getLimitLevel(param1:uint) : uint
      {
         var _loc2_:ProductInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.level;
         }
         return 0;
      }
      
      public static function getEquipID(param1:uint) : uint
      {
         _info = _dataMap.getValue(param1);
         if(_info)
         {
            return _info.itemID;
         }
         return 0;
      }
      
      public static function getCoins(param1:uint) : uint
      {
         _info = _dataMap.getValue(param1);
         if(_info)
         {
            return _info.coins;
         }
         return 0;
      }
      
      public static function getMaterials(param1:uint) : Array
      {
         _info = _dataMap.getValue(param1);
         if(_info)
         {
            return _info.list;
         }
         return null;
      }
      
      public static function getProductIDList() : Array
      {
         return _dataMap.getKeys();
      }
      
      public static function getProductList() : Array
      {
         return _dataMap.getValues();
      }
      
      public static function getProductsByLevel(param1:uint) : Array
      {
         var _loc6_:ProductInfo = null;
         var _loc2_:Array = [];
         var _loc3_:Array = getProductList();
         var _loc4_:uint = _loc3_.length;
         var _loc5_:uint = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = _loc3_[_loc5_] as ProductInfo;
            if(_loc6_.level == param1)
            {
               if(_loc6_.roleType == 0 || _loc6_.roleType == MainManager.actorInfo.roleType)
               {
                  _loc2_.push(_loc6_);
               }
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      public static function getProductsByType(param1:int) : Array
      {
         var _loc2_:Array = _typeMap.getValue(param1);
         return _loc2_ == null ? new Array() : _loc2_;
      }
      
      public static function get rongLianList() : Array
      {
         return _rongLianList;
      }
   }
}

