package com.gfp.core.info.mall
{
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.ModuleManager;
   
   public class MallXmlInfo
   {
      
      private static var _gfCoinsRate:String;
      
      private static var _alls:Vector.<MallProductInfo>;
      
      private static var _news:Vector.<MallProductInfo>;
      
      private static var _hots:Object;
      
      private static var _map:Object;
      
      private static var _adMap:Object;
      
      private static var xmlSales:Class = MallXmlInfo_xmlSales;
      
      setup();
      
      public function MallXmlInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         _alls = new Vector.<MallProductInfo>();
         _news = new Vector.<MallProductInfo>();
         _hots = new Object();
         _hots[0] = [];
         _hots[1] = [];
         _map = new Object();
         _adMap = new Object();
         setUpSales();
      }
      
      private static function setUpSales() : void
      {
         var _loc3_:XML = null;
         var _loc4_:MallProductInfo = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc1_:XML = new XML(new xmlSales());
         var _loc2_:XMLList = _loc1_.elements("Product");
         _gfCoinsRate = _loc1_.@ExchangeRate;
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new MallProductInfo();
            _loc4_.initInfo(_loc3_);
            _loc5_ = _loc4_.roleType;
            if(!(Boolean(_loc5_ != "0") && Boolean(_loc5_.length) && _loc5_.indexOf(MainManager.actorInfo.roleType.toString()) == -1))
            {
               _alls.push(_loc4_);
               if(_loc4_.isNew == 1)
               {
                  _news.push(_loc4_);
               }
               if(_loc4_.isHot == 1)
               {
                  if(_hots[_loc4_.hotType] == null)
                  {
                     _hots[_loc4_.hotType] = new Array();
                  }
                  if(_loc4_.isNew == 1)
                  {
                     _hots[1].push(_loc4_);
                  }
                  _hots[_loc4_.hotType].push(_loc4_);
                  _hots[0].push(_loc4_);
               }
               if(_map[_loc4_.type] == null)
               {
                  _map[_loc4_.type] = new Object();
               }
               if(_map[_loc4_.type][_loc4_.secType] == null)
               {
                  _map[_loc4_.type][_loc4_.secType] = new Array();
               }
               _map[_loc4_.type][_loc4_.secType].push(_loc4_);
               if(_loc4_.secType != 0)
               {
                  if(_map[_loc4_.type][0] == null)
                  {
                     _map[_loc4_.type][0] = new Array();
                  }
                  _map[_loc4_.type][0].push(_loc4_);
               }
               if(_loc4_.pic != 0)
               {
                  _loc6_ = _loc4_.type + "_" + _loc4_.secType;
                  if(_adMap[_loc6_] == null)
                  {
                     _adMap[_loc6_] = [_loc4_];
                  }
                  else
                  {
                     _adMap[_loc6_].push(_loc4_);
                  }
                  if(_loc4_.secType != 0)
                  {
                     _loc6_ = _loc4_.type + "_0";
                     if(_adMap[_loc6_] == null)
                     {
                        _adMap[_loc6_] = [_loc4_];
                     }
                     else
                     {
                        _adMap[_loc6_].push(_loc4_);
                     }
                  }
               }
            }
         }
      }
      
      public static function getAdProduct(param1:String) : MallProductInfo
      {
         if(_adMap[param1])
         {
            return _adMap[param1][int(Math.random() * _adMap[param1].length)];
         }
         return null;
      }
      
      public static function getMallByType(param1:int, param2:int = 0) : Array
      {
         return _map[param1][param2];
      }
      
      public static function getExchangeRate(param1:Boolean) : String
      {
         return _gfCoinsRate;
      }
      
      public static function getSpecial(param1:Boolean = false) : MallProductInfo
      {
         if(Boolean(_map[MallType.TYPE_TS]) && Boolean(_map[MallType.TYPE_TS][0]))
         {
            return _map[MallType.TYPE_TS][0][0];
         }
         return null;
      }
      
      public static function getStoreById(param1:uint, param2:Boolean = false) : MallProductInfo
      {
         var _loc3_:MallProductInfo = null;
         for each(_loc3_ in _alls)
         {
            if(_loc3_.hasStore(param1))
            {
               return _loc3_;
            }
         }
         return getItemByID(param1);
      }
      
      public static function getItemByID(param1:int) : MallProductInfo
      {
         var _loc4_:MallProductInfo = null;
         var _loc5_:MallItemInfo = null;
         var _loc2_:int = int(_alls.length);
         var _loc3_:int = 0;
         loop0:
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _alls[_loc3_];
            var _loc6_:int = 0;
            var _loc7_:* = _loc4_.items;
            do
            {
               for each(_loc5_ in _loc7_)
               {
               }
               _loc3_++;
               continue loop0;
            }
            while(_loc5_.id != param1);
            return _loc4_;
         }
         return null;
      }
      
      public static function getItems(param1:Boolean = false) : Array
      {
         return _map[MallType.TYPE_DJ][0];
      }
      
      public static function getEquis(param1:Boolean = false) : Array
      {
         return _map[MallType.TYPE_ZB][0];
      }
      
      public static function getSummon(param1:Boolean = false) : Array
      {
         return _map[MallType.TYPE_XS][0];
      }
      
      public static function getRide(param1:Boolean = false) : Array
      {
         return _map[MallType.TYPE_ZQ][0];
      }
      
      public static function getGod(param1:Boolean = false) : Array
      {
         return _map[MallType.TYPE_SHS][0];
      }
      
      public static function getBoxs(param1:Boolean = false) : Array
      {
         return _map[MallType.TYPE_LB][0];
      }
      
      public static function getItemListByText(param1:String, param2:Boolean = false, param3:Boolean = false) : Array
      {
         var _loc5_:MallProductInfo = null;
         var _loc4_:Array = [];
         for each(_loc5_ in _alls)
         {
            if(!(param3 && !_loc5_.onSearch))
            {
               if(param1 == "" || _loc5_.pName.indexOf(param1) != -1)
               {
                  _loc4_.push(_loc5_);
               }
            }
         }
         return _loc4_;
      }
      
      public static function getHots(param1:int) : Array
      {
         return _hots[param1];
      }
      
      public static function getSalePrice(param1:MallProductInfo) : String
      {
         return param1.stores[0].salePrice;
      }
      
      public static function getPrice(param1:MallProductInfo) : String
      {
         if(param1.type != MallProductInfo.TYPE_SPECIAL)
         {
            if(param1.type == MallProductInfo.TYPE_EQUI || param1.type == MallProductInfo.TYPE_GROUP_EQUIPT)
            {
               return param1.stores[param1.stores.length - 1].price;
            }
            return param1.stores[0].price;
         }
         if(param1.icon == 320000)
         {
            return MallXmlInfo.getExchangeRate(false);
         }
         if(param1.icon == 1700061)
         {
            return MallXmlInfo.getExchangeRate(true);
         }
         return "";
      }
      
      public static function buyItem(param1:MallProductInfo) : void
      {
         if(param1.type != MallProductInfo.TYPE_SPECIAL)
         {
            ModuleManager.turnAppModule("ItemBuyPanel","正在加载。。。",param1);
         }
         else
         {
            if(param1.icon == 1700061)
            {
               ModuleManager.turnAppModule("MallBuyCardPanel");
               return;
            }
            if(param1.icon == 320000)
            {
               ModuleManager.turnAppModule("MallChangePanel");
               return;
            }
         }
      }
   }
}

