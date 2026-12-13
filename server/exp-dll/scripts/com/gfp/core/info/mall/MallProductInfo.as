package com.gfp.core.info.mall
{
   public class MallProductInfo
   {
      
      public static const TYPE_GROUP_EQUIPT:uint = 91;
      
      public static const TYPE_GROUP_ITEM:uint = 92;
      
      public static const TYPE_GROUP_MARTIAL:uint = 93;
      
      public static const TYPE_GROUP_FASHION:uint = 94;
      
      public static const TYPE_EQUI:uint = 1;
      
      public static const TYPE_ITEM:uint = 2;
      
      public static const TYPE_MARTIAL:uint = 3;
      
      public static const TYPE_FASHION:uint = 4;
      
      public static const TYPE_SUMMON:uint = 5;
      
      public static const TYPE_RIDE:uint = 6;
      
      public static const TYPE_DISCOUNT:uint = 7;
      
      public static const TYPE_GOD:uint = 8;
      
      public static const TYPE_MOSHI:uint = 9;
      
      public static const TYPE_STRENGTHEN:uint = 10;
      
      public static const TYPE_DUANZAO:uint = 11;
      
      public static const TYPE_SUIJIN:uint = 12;
      
      public static const TYPE_TAOZHUANG:uint = 13;
      
      public static const TYPE_JEWELRY:uint = 14;
      
      public static const TYPE_SPECIAL:uint = 999;
      
      private var _icon:uint;
      
      private var _isItemIcon:uint;
      
      private var _priority:uint;
      
      private var _toplimit:uint;
      
      private var _buylimit:uint;
      
      private var _vip:uint;
      
      private var _isHot:uint;
      
      private var _isNew:uint;
      
      private var _name:String;
      
      private var _itemArr:Array;
      
      private var _storeArr:Array;
      
      private var _isBox:uint = 0;
      
      private var _isInvisible:Boolean;
      
      private var _roleType:String;
      
      private var _isTurnBack:Boolean;
      
      private var _onSearch:Boolean;
      
      private var _pic:int;
      
      public var extraData:Object;
      
      private var _type:uint;
      
      private var _secType:uint;
      
      private var _hotType:uint;
      
      private var _hotPic:int;
      
      public var xmlInfo:XML;
      
      public var _isFromShangCheng:Boolean = false;
      
      public function MallProductInfo()
      {
         super();
      }
      
      public function get hotType() : uint
      {
         return this._hotType;
      }
      
      public function get isNew() : uint
      {
         return this._isNew;
      }
      
      public function initInfo(param1:XML) : void
      {
         var _loc2_:XML = null;
         var _loc3_:MallItemInfo = null;
         var _loc5_:XMLList = null;
         var _loc6_:MallStoreInfo = null;
         this.xmlInfo = param1;
         this._priority = param1.@Priority;
         this._toplimit = param1.@Toplimit;
         this._buylimit = param1.@Buylimit;
         this.extraData = param1.@extraData;
         this._vip = param1.@Vip;
         this._roleType = String(param1.@roleType);
         this._isHot = param1.@IsHot;
         this._isNew = param1.@IsNew;
         this._icon = param1.@Icon;
         this._isItemIcon = param1.@IsItemIcon;
         this._name = param1.@Name;
         this._isBox = uint(param1.@isBox);
         this._isInvisible = uint(param1.@Invisible) == 1;
         this._isTurnBack = uint(param1.@isTurnBack) == 1;
         this._pic = uint(param1.@Pic);
         this._hotType = uint(param1.@HotType);
         this._onSearch = int(param1.@OnSearch) == 0;
         this._type = uint(param1.@Type);
         this._secType = uint(param1.@SecType);
         this._hotType = uint(param1.@HotType);
         this._itemArr = new Array();
         var _loc4_:XMLList = param1.ProductItem.elements("Item");
         for each(_loc2_ in _loc4_)
         {
            _loc3_ = new MallItemInfo();
            _loc3_.initInfo(_loc2_);
            this._itemArr.push(_loc3_);
         }
         this._storeArr = new Array();
         _loc5_ = param1.ProductStore.elements("Store");
         for each(_loc2_ in _loc5_)
         {
            _loc6_ = new MallStoreInfo(_loc2_);
            if(_loc6_.timeLag == 0)
            {
               this._storeArr.push(_loc6_);
            }
         }
      }
      
      public function hasStore(param1:uint) : Boolean
      {
         var _loc2_:MallStoreInfo = null;
         if(this._storeArr.length == 0)
         {
            return false;
         }
         for each(_loc2_ in this._storeArr)
         {
            if(_loc2_.storeID == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function get onSearch() : Boolean
      {
         return this._onSearch;
      }
      
      public function get pName() : String
      {
         return this._name;
      }
      
      public function get icon() : uint
      {
         return this._icon;
      }
      
      public function get isItemIcon() : uint
      {
         return this._isItemIcon;
      }
      
      public function get priority() : uint
      {
         return this._priority;
      }
      
      public function get toplimit() : uint
      {
         return this._toplimit;
      }
      
      public function get buylimit() : uint
      {
         return this._buylimit;
      }
      
      public function get vip() : uint
      {
         return this._vip;
      }
      
      public function get isHot() : uint
      {
         return this._isHot;
      }
      
      public function get type() : uint
      {
         return this._type;
      }
      
      public function get secType() : uint
      {
         return this._secType;
      }
      
      public function get items() : Array
      {
         return this._itemArr;
      }
      
      public function get stores() : Array
      {
         return this._storeArr;
      }
      
      public function get isBox() : uint
      {
         return this._isBox;
      }
      
      public function get isInvisible() : Boolean
      {
         return this._isInvisible;
      }
      
      public function get roleType() : String
      {
         return this._roleType;
      }
      
      public function get isTurnBack() : Boolean
      {
         return this._isTurnBack;
      }
      
      public function get pic() : int
      {
         return this._pic;
      }
      
      public function get hotPic() : int
      {
         return this._hotPic;
      }
   }
}

