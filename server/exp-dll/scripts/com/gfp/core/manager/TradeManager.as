package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.events.TradeEvent;
   import com.gfp.core.info.TradeBuyInfo;
   import com.gfp.core.info.TradeItemInfo;
   import com.gfp.core.info.TradeStyleInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.info.item.SingleItemInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.map.CityMap;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.ui.alert.TextAlert;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import org.taomee.ds.HashMap;
   import org.taomee.net.SocketEvent;
   
   public class TradeManager
   {
      
      private static var _currentShopID:uint;
      
      private static var _List:Array;
      
      private static var _closeTime:uint;
      
      private static var _second:uint;
      
      private static var _timeID:uint;
      
      private static var _tradeMap:HashMap = new HashMap();
      
      private static var _saledMap:HashMap = new HashMap();
      
      private static var _onStyleMap:HashMap = new HashMap();
      
      private static var _isOnSale:Boolean = false;
      
      private static const SWAPID:int = 2152;
      
      private static var isBlackShop:Boolean = false;
      
      private static var dispatcher:EventDispatcher = new EventDispatcher();
      
      public function TradeManager()
      {
         super();
      }
      
      public static function get isOnSale() : Boolean
      {
         return _isOnSale;
      }
      
      public static function set isOnSale(param1:Boolean) : void
      {
         _isOnSale = param1;
      }
      
      public static function get userCoins() : uint
      {
         return MainManager.actorInfo.coins;
      }
      
      public static function getTradeList(param1:uint) : Array
      {
         if(_tradeMap.containsKey(param1))
         {
            return _tradeMap.getValue(param1);
         }
         return [];
      }
      
      public static function getOnStyles(param1:uint) : Array
      {
         if(_onStyleMap.containsKey(param1))
         {
            return _onStyleMap.getValue(param1);
         }
         return [];
      }
      
      public static function getSaledList(param1:uint) : Array
      {
         if(_saledMap.containsKey(param1))
         {
            return _saledMap.getValue(param1);
         }
         return [];
      }
      
      public static function getUnStyles() : Array
      {
         var _loc2_:SingleEquipInfo = null;
         var _loc1_:Array = [];
         for each(_loc2_ in ItemManager.equipInBagList)
         {
            if(ItemXMLInfo.getEquipPart(_loc2_.itemID) == 0)
            {
               _loc1_.push(new TradeStyleInfo(_loc2_.itemID));
            }
         }
         return _loc1_;
      }
      
      public static function getSaleAbleData() : Array
      {
         var _loc5_:TradeItemInfo = null;
         var _loc6_:SingleEquipInfo = null;
         var _loc7_:SingleItemInfo = null;
         var _loc8_:SingleItemInfo = null;
         var _loc1_:Array = new Array(3);
         var _loc2_:Array = [];
         var _loc3_:Array = [];
         var _loc4_:Array = [];
         for each(_loc6_ in ItemManager.equipInBagList)
         {
            if(_loc6_.isTradeable() && _loc6_.strengthenLV < 8)
            {
               if(_loc6_.hasInlayJewelry == false)
               {
                  _loc5_ = new TradeItemInfo();
                  _loc5_.type = TradeItemInfo.EQUIP;
                  _loc5_.id = _loc6_.itemID;
                  _loc5_.uniqueID = _loc6_.leftTime;
                  _loc5_.info = _loc6_;
                  _loc5_.ronglianMode = _loc6_.ronglianMode;
                  _loc2_.push(_loc5_);
               }
            }
         }
         for each(_loc7_ in ItemManager.itemList)
         {
            if(ItemXMLInfo.getTradeAble(_loc7_.itemID))
            {
               _loc5_ = new TradeItemInfo();
               _loc5_.type = TradeItemInfo.ITEM;
               _loc5_.id = _loc7_.itemID;
               _loc5_.num = _loc7_.itemNum;
               _loc5_.info = _loc7_;
               _loc3_.push(_loc5_);
            }
         }
         for each(_loc8_ in ItemManager.materialsList)
         {
            if(ItemXMLInfo.getTradeAble(_loc8_.itemID))
            {
               _loc5_ = new TradeItemInfo();
               _loc5_.type = TradeItemInfo.MATERIAL;
               _loc5_.id = _loc8_.itemID;
               _loc5_.num = _loc8_.itemNum;
               _loc5_.info = _loc8_;
               _loc4_.push(_loc5_);
            }
         }
         _loc1_[0] = _loc2_;
         _loc1_[1] = _loc3_;
         _loc1_[2] = _loc4_;
         return _loc1_;
      }
      
      public static function requestTradeList(param1:uint) : void
      {
         SocketConnection.addCmdListener(CommandID.GET_STORE_ITEM_LIST,onGetTradeList);
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeUnsignedInt(param1);
         _currentShopID = param1;
         SocketConnection.send(CommandID.GET_STORE_ITEM_LIST,_loc2_);
      }
      
      public static function requestChangeStyle(param1:uint, param2:uint) : void
      {
         SocketConnection.addCmdListener(CommandID.CHANGE_STORE_STYLE,onChangeStoreStyle);
         var _loc3_:ByteArray = new ByteArray();
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SocketConnection.send(CommandID.CHANGE_STORE_STYLE,_loc3_);
      }
      
      public static function requestChangeName(param1:uint, param2:String) : void
      {
         SocketConnection.addCmdListener(CommandID.CHANGE_STORE_NAME,onChangeStoreName);
         var _loc3_:ByteArray = new ByteArray();
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUTFBytes(param2);
         var _loc4_:uint = 36;
         while(_loc3_.length < _loc4_)
         {
            _loc3_.writeByte(0);
         }
         SocketConnection.send(CommandID.CHANGE_STORE_NAME,_loc3_);
      }
      
      public static function updateOnTradeList(param1:Array, param2:uint) : void
      {
         var _loc5_:uint = 0;
         var _loc7_:TradeItemInfo = null;
         var _loc3_:Array = new Array();
         var _loc4_:Array = new Array();
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc7_ = param1[_loc5_] as TradeItemInfo;
            _loc7_.gridID = _loc5_;
            if(_loc7_.type == TradeItemInfo.EQUIP)
            {
               _loc4_.push(_loc7_);
            }
            else
            {
               _loc3_.push(_loc7_);
            }
            _loc5_++;
         }
         var _loc6_:ByteArray = new ByteArray();
         _loc6_.writeUnsignedInt(param2);
         _loc6_.writeUnsignedInt(_loc3_.length);
         _loc6_.writeUnsignedInt(_loc4_.length);
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc6_.writeUnsignedInt(_loc3_[_loc5_].gridID);
            _loc6_.writeUnsignedInt(_loc3_[_loc5_].id);
            _loc6_.writeUnsignedInt(_loc3_[_loc5_].num);
            _loc6_.writeUnsignedInt(_loc3_[_loc5_].price);
            _loc6_.writeUnsignedInt(_loc3_[_loc5_].yp);
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc6_.writeUnsignedInt(_loc4_[_loc5_].gridID);
            _loc6_.writeUnsignedInt(_loc4_[_loc5_].id);
            _loc6_.writeUnsignedInt(_loc4_[_loc5_].uniqueID);
            _loc6_.writeUnsignedInt(_loc4_[_loc5_].price);
            _loc6_.writeUnsignedInt(_loc4_[_loc5_].yp);
            _loc5_++;
         }
         if(_loc6_.length == 0)
         {
            return;
         }
         _List = param1;
         _currentShopID = param2;
         SocketConnection.addCmdListener(CommandID.STORE_ITEM_UPDATE,getOnTradeList);
         SocketConnection.addCmdListener(CommandID.GAO_SHUAI_FU,onGaoFuShuaiCome);
         SocketConnection.send(CommandID.STORE_ITEM_UPDATE,_loc6_);
      }
      
      public static function onBuyItemRequest(param1:uint, param2:uint, param3:TradeItemInfo, param4:int) : void
      {
         _currentShopID = param1;
         var _loc5_:ByteArray = new ByteArray();
         _loc5_.writeUnsignedInt(param4);
         _loc5_.writeUnsignedInt(param1);
         _loc5_.writeUnsignedInt(param3.gridID);
         _loc5_.writeUnsignedInt(param3.id);
         _loc5_.writeUnsignedInt(param3.uniqueID);
         _loc5_.writeUnsignedInt(param2);
         _loc5_.writeUnsignedInt(param3.price);
         _loc5_.writeUnsignedInt(param3.yp);
         if(param4 == 1)
         {
            isBlackShop = true;
            if(ActivityExchangeTimesManager.getTimes(SWAPID) > 0)
            {
               AlertManager.showSimpleAlarm("小侠士，每天只能抢购一次哦，把机会留给还没抢购到的小侠士吧！",onFuncOk);
               return;
            }
         }
         SocketConnection.addCmdListener(CommandID.STORE_ITEM_BUY,onItemBuyed);
         SocketConnection.send(CommandID.STORE_ITEM_BUY,_loc5_);
      }
      
      private static function onFuncOk() : void
      {
         CityMap.instance.tranChangeMapByStr("MAP_12");
      }
      
      private static function onItemBuyed(param1:SocketEvent) : void
      {
         var _loc8_:String = null;
         SocketConnection.removeCmdListener(CommandID.STORE_ITEM_BUY,onItemBuyed);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         if(_loc3_)
         {
            isBlackShop = true;
         }
         var _loc4_:uint = uint(_loc2_.readByte());
         if(_loc4_ == 1)
         {
            dispatcher.dispatchEvent(new TradeEvent(TradeEvent.BUY_FAIL));
            AlertManager.showSimpleAlarm(CoreLanguageDefine.TRADEMANAGER_CHARACTER_COLLECTION[0]);
            return;
         }
         var _loc5_:TradeBuyInfo = new TradeBuyInfo(_loc2_);
         var _loc6_:uint = _loc2_.readUnsignedInt();
         var _loc7_:uint = _loc2_.readUnsignedInt();
         ItemManager.removeItem(1500586,_loc7_);
         if(_loc5_.type == 1)
         {
            _loc8_ = "<font color=\'#ff0000\'>" + ItemXMLInfo.getName(_loc5_.id) + CoreLanguageDefine.TRADEMANAGER_CHARACTER_COLLECTION[1];
            AlertManager.showSimpleItemAlarm(_loc8_,ClientConfig.getItemIcon(_loc5_.id));
            ItemManager.addEquip(_loc5_.info);
         }
         else
         {
            _loc8_ = _loc5_.num + CoreLanguageDefine.SPECIAL_CHARACTER[0] + "<font color=\'#ff0000\'>" + ItemXMLInfo.getName(_loc5_.id) + CoreLanguageDefine.TRADEMANAGER_CHARACTER_COLLECTION[1];
            AlertManager.showSimpleItemAlarm(_loc8_,ClientConfig.getItemIcon(_loc5_.id));
            ItemManager.addItem(_loc5_.id,_loc5_.num);
         }
         MainManager.actorInfo.coins = _loc6_;
         removeBuyed(_loc5_.grid,_loc5_.num);
      }
      
      private static function removeBuyed(param1:uint, param2:uint) : void
      {
         var _loc5_:TradeItemInfo = null;
         var _loc3_:Array = getTradeList(_currentShopID);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc4_] as TradeItemInfo;
            if(_loc5_.gridID == param1)
            {
               _loc5_.num -= param2;
               if(!_loc5_.num > 0)
               {
                  _loc3_.splice(_loc4_,1);
                  break;
               }
            }
            _loc4_++;
         }
         _tradeMap.add(_currentShopID,_loc3_);
         dispatcher.dispatchEvent(new TradeEvent(TradeEvent.BUY_ITEM));
         if(isBlackShop)
         {
            ActivityExchangeTimesManager.updataTimesByOnce(SWAPID);
            TextAlert.show("抢到宝贝后会被传出万博会，给其他小侠士一点机会吧！");
            CityMap.instance.tranChangeMapByStr("MAP_12");
         }
      }
      
      public static function stopShop(param1:uint) : void
      {
         SocketConnection.addCmdListener(CommandID.STORE_STOP,onStopMyShop);
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeUnsignedInt(param1);
         SocketConnection.send(CommandID.STORE_STOP,_loc2_);
      }
      
      public static function closeShop(param1:uint) : void
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeUnsignedInt(param1);
         SocketConnection.send(CommandID.STORE_CLOSE,_loc2_);
         SocketConnection.removeCmdListener(CommandID.GAO_SHUAI_FU,onGaoFuShuaiCome);
      }
      
      public static function closeMyShop(param1:uint) : void
      {
         var _loc2_:Array = _tradeMap.getValue(param1);
         if(Boolean(_loc2_) && _loc2_.length != 0)
         {
            ItemManager.addFromTrade(_loc2_);
         }
         _tradeMap.remove(param1);
         _saledMap.remove(param1);
         _onStyleMap.remove(param1);
         destoryTime();
         dispatcher.dispatchEvent(new TradeEvent(TradeEvent.CLOSE_STORE));
         AlertManager.showSimpleAlarm(CoreLanguageDefine.TRADEMANAGER_CHARACTER_COLLECTION[2]);
         isOnSale = false;
      }
      
      private static function onGetTradeList(param1:SocketEvent) : void
      {
         var _loc7_:TradeItemInfo = null;
         SocketConnection.removeCmdListener(CommandID.GET_STORE_ITEM_LIST,onGetTradeList);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:uint = _loc2_.readUnsignedInt();
         var _loc5_:Array = [];
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            _loc7_ = new TradeItemInfo();
            _loc7_.readForTrade(_loc2_);
            _loc5_.push(_loc7_);
            _loc6_++;
         }
         _tradeMap.add(_currentShopID,_loc5_);
         dispatcher.dispatchEvent(new TradeEvent(TradeEvent.GET_ITEMLIST,_loc3_));
      }
      
      private static function getOnTradeList(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.STORE_ITEM_UPDATE,getOnTradeList);
         dispatcher.dispatchEvent(new TradeEvent(TradeEvent.UPDATE_COMPLETE));
         _tradeMap.add(_currentShopID,_List);
      }
      
      private static function onGaoFuShuaiCome(param1:SocketEvent) : void
      {
         var _loc7_:uint = 0;
         var _loc8_:uint = 0;
         var _loc9_:uint = 0;
         var _loc10_:uint = 0;
         var _loc11_:uint = 0;
         var _loc12_:uint = 0;
         var _loc13_:uint = 0;
         var _loc14_:TradeItemInfo = null;
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:uint = _loc2_.readUnsignedInt();
         MainManager.actorInfo.coins = _loc3_;
         var _loc5_:uint = _loc2_.readUnsignedInt();
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = _loc2_.readUnsignedInt();
            _loc8_ = _loc2_.readUnsignedInt();
            _loc9_ = _loc2_.readUnsignedInt();
            _loc10_ = _loc2_.readUnsignedInt();
            _loc11_ = _loc2_.readUnsignedInt();
            _loc12_ = _loc2_.readUnsignedInt();
            _loc13_ = _loc2_.readUnsignedInt();
            _loc14_ = new TradeItemInfo();
            if(_loc7_ == 1)
            {
               _loc14_.type = TradeItemInfo.EQUIP;
            }
            else
            {
               _loc14_.type = TradeItemInfo.ITEM;
            }
            _loc14_.gridID = _loc8_;
            _loc14_.id = _loc9_;
            _loc14_.uniqueID = _loc10_;
            _loc14_.num = _loc12_;
            TradeManager.onSaled(_loc4_,_loc3_,_loc14_);
            _loc6_++;
         }
      }
      
      private static function onChangeStoreStyle(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.CHANGE_STORE_STYLE,onChangeStoreStyle);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:uint = _loc2_.readUnsignedInt();
         _onStyleMap.add(_loc3_,_loc4_);
         dispatcher.dispatchEvent(new TradeEvent(TradeEvent.STYLE_CHANGE));
      }
      
      private static function onChangeStoreName(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.CHANGE_STORE_NAME,onChangeStoreName);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:String = _loc2_.readUTFBytes(32);
         dispatcher.dispatchEvent(new TradeEvent(TradeEvent.NAME_CHANGE,_loc4_));
      }
      
      private static function onStopMyShop(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.GAO_SHUAI_FU,onGaoFuShuaiCome);
         SocketConnection.removeCmdListener(CommandID.STORE_STOP,onStopMyShop);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         dispatcher.dispatchEvent(new TradeEvent(TradeEvent.STOP_STORE,_loc3_));
      }
      
      public static function onSaled(param1:uint, param2:uint, param3:TradeItemInfo) : void
      {
         dispatcher.dispatchEvent(new TradeEvent(TradeEvent.SALE_ITEM,param3));
         MainManager.actorInfo.coins = param2;
      }
      
      private static function addOneSaled(param1:uint, param2:TradeItemInfo) : void
      {
         var _loc3_:Array = null;
         if(_saledMap.containsKey(param1))
         {
            _loc3_ = _saledMap.getValue(param1);
            _loc3_.push(param2);
            _saledMap.add(param1,_loc3_);
            return;
         }
         _saledMap.add(param1,[param2]);
      }
      
      public static function creatcloseTime(param1:uint) : void
      {
         destoryTime();
         _closeTime = param1;
         _timeID = setInterval(calculateTime,1000);
      }
      
      private static function calculateTime() : void
      {
         ++_second;
         if(_second >= _closeTime)
         {
            destoryTime();
         }
      }
      
      public static function destoryTime() : void
      {
         if(_timeID != 0)
         {
            clearInterval(_timeID);
            _second = 0;
         }
      }
      
      public static function getLeaveTime() : int
      {
         return int(_closeTime - _second);
      }
      
      public static function get isActorOwnerStore() : Boolean
      {
         if(MapManager.currentMap.info.mapType == MapType.TRADE)
         {
            return !MainManager.actorModel.visible;
         }
         return false;
      }
      
      public static function addListener(param1:String, param2:Function) : void
      {
         dispatcher.addEventListener(param1,param2);
      }
      
      public static function removeListener(param1:String, param2:Function) : void
      {
         dispatcher.removeEventListener(param1,param2);
      }
   }
}

