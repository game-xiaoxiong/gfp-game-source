package com.gfp.core.config.xml
{
   import com.gfp.core.info.item.ProductInfo;
   import com.gfp.core.info.subCareer.SubCareerType;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.utils.ArrayUtilGFP;
   import com.gfp.core.utils.EquipPart;
   import org.taomee.ds.HashMap;
   
   public class NewComposeXMLInfo
   {
      
      private static var _dataMap:HashMap;
      
      private static var _typeMap:HashMap;
      
      private static var _upgradeMap:HashMap;
      
      private static var _info:ProductInfo;
      
      private static var xmlClass:Class = NewComposeXMLInfo_xmlClass;
      
      private static var upgradeXMLClass:Class = NewComposeXMLInfo_upgradeXMLClass;
      
      setup();
      
      public function NewComposeXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc2_:XML = null;
         _dataMap = new HashMap();
         var _loc1_:XMLList = XML(new xmlClass()).elements("Method");
         for each(_loc2_ in _loc1_)
         {
            _loc2_.@Profession = SubCareerType.TYPE_NEW_COMPOSE;
            _loc2_.@SecondProExp = _loc2_.@AddForgeExp;
            _loc2_.@NeedSecondProLv = _loc2_.@NeedForgeLv;
            if(_loc2_.@RoleType == "0")
            {
               _loc2_.@RoleType = MainManager.actorInfo.roleType;
            }
            _dataMap.add(uint(_loc2_.@MethodID),new ProductInfo(_loc2_));
         }
         _upgradeMap = new HashMap();
         _loc1_ = XML(new upgradeXMLClass()).elements("Method");
         for each(_loc2_ in _loc1_)
         {
            _upgradeMap.add(uint(_loc2_.@AttireID),int(_loc2_.@MethodID));
         }
         initTypeMap();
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
            _loc6_ = 250;
            _loc6_ = int(ItemXMLInfo.getEquipPart(_loc5_));
            (_loc6_ == EquipPart.DECORA || _loc6_ == EquipPart.NECKLACK || _loc6_ == EquipPart.RING) && (_loc6_);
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
      
      public static function getUpgradeAttires() : Array
      {
         return _upgradeMap.getKeys();
      }
      
      public static function getUpgradeMethodID(param1:int) : int
      {
         return _upgradeMap.getValue(param1);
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
      
      public static function getProductsByLevel(param1:uint, param2:int = 0) : Array
      {
         var _loc8_:ProductInfo = null;
         var _loc3_:Array = [];
         var _loc4_:Array = getProductList();
         var _loc5_:uint = _loc4_.length;
         var _loc6_:Array = _upgradeMap.getValues();
         var _loc7_:uint = 0;
         while(_loc7_ < _loc5_)
         {
            _loc8_ = _loc4_[_loc7_] as ProductInfo;
            if(_loc6_.indexOf(_loc8_.id) == -1 && _loc8_.level == param1 && param2 == _loc8_.turnType)
            {
               if(_loc8_.roleType == 0 || _loc8_.roleType == MainManager.actorInfo.roleType)
               {
                  _loc3_.push(_loc8_);
               }
            }
            _loc7_++;
         }
         return _loc3_;
      }
      
      public static function getProductsByType(param1:int, param2:int = 0) : Array
      {
         var _loc5_:ProductInfo = null;
         var _loc3_:Array = _typeMap.getValue(param1);
         var _loc4_:Array = [];
         for each(_loc5_ in _loc3_)
         {
            if(_loc5_.turnType == param2)
            {
               _loc4_.push(_loc5_);
            }
         }
         return _loc4_;
      }
      
      public static function getProductsByTypeLevel(param1:int, param2:int = 0) : Array
      {
         var _loc8_:ProductInfo = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc3_:Array = _typeMap.getValue(param1);
         var _loc4_:Array = [];
         var _loc5_:Object = {};
         var _loc6_:Array = [];
         var _loc7_:Array = _upgradeMap.getValues();
         for each(_loc8_ in _loc3_)
         {
            if(_loc7_.indexOf(_loc8_.id) == -1 && _loc8_.turnType == param2 && _loc8_.commonShow)
            {
               _loc9_ = int(ItemXMLInfo.getCatID(_loc8_.outId));
               if(_loc9_ != 40)
               {
                  _loc10_ = int(ItemXMLInfo.getUserLevel(_loc8_.outId));
                  _loc11_ = ItemXMLInfo.getClassId(_loc8_.outId);
                  if(_loc11_ > 0)
                  {
                     _loc10_ = -10 + _loc11_;
                  }
                  if(_loc8_.name.indexOf("(旧)") != -1)
                  {
                     _loc10_ = 151;
                  }
                  _loc12_ = _loc6_.indexOf(_loc10_);
                  if(_loc12_ == -1)
                  {
                     _loc13_ = 0;
                     while(_loc13_ < _loc6_.length)
                     {
                        if(_loc6_[_loc13_] > _loc10_)
                        {
                           break;
                        }
                        _loc13_++;
                     }
                     _loc12_ = _loc13_;
                     _loc6_.splice(_loc12_,0,_loc10_);
                     _loc4_.splice(_loc12_,0,[]);
                     _loc5_[_loc10_] = _loc4_.length - 1;
                  }
                  _loc4_[_loc12_].push(_loc8_);
               }
            }
         }
         return _loc4_;
      }
      
      public static function getSummonProducts(param1:int) : Array
      {
         var _loc6_:ProductInfo = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc2_:Array = _typeMap.getValue(param1);
         var _loc3_:Array = [];
         var _loc4_:Object = {};
         var _loc5_:Array = [];
         for each(_loc6_ in _loc2_)
         {
            if(_loc6_.commonShow)
            {
               _loc7_ = int(ItemXMLInfo.getCatID(_loc6_.outId));
               if(_loc7_ == 40)
               {
                  _loc8_ = int(ItemXMLInfo.getUserLevel(_loc6_.outId));
                  _loc9_ = ItemXMLInfo.getClassId(_loc6_.outId);
                  if(_loc6_.name.indexOf("(旧)") != -1)
                  {
                     _loc8_ = 151;
                  }
                  if(_loc9_ > 0)
                  {
                     _loc8_ = 800 + _loc9_;
                  }
                  _loc10_ = _loc5_.indexOf(_loc8_);
                  if(_loc10_ == -1)
                  {
                     _loc11_ = 0;
                     while(_loc11_ < _loc5_.length)
                     {
                        if(_loc5_[_loc11_] > _loc8_)
                        {
                           break;
                        }
                        _loc11_++;
                     }
                     _loc10_ = _loc9_ > 0 ? 0 : _loc11_;
                     _loc5_.splice(_loc10_,0,_loc8_);
                     _loc3_.splice(_loc10_,0,[]);
                     _loc4_[_loc8_] = _loc3_.length - 1;
                  }
                  _loc3_[_loc10_].push(_loc6_);
               }
            }
         }
         return _loc3_;
      }
   }
}

