package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.events.CommEvent;
   import com.gfp.core.info.item.SingleItemInfo;
   import com.gfp.core.info.mall.MallItemInfo;
   import com.gfp.core.info.mall.MallProductInfo;
   import com.gfp.core.info.mall.MallStoreInfo;
   import com.gfp.core.info.mall.MallXmlInfo;
   import com.gfp.core.net.SocketConnection;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import org.taomee.ds.HashMap;
   import org.taomee.net.SocketEvent;
   
   public class ExchangeGoldManager
   {
      
      private static var _instance:ExchangeGoldManager;
      
      public static const EXCHANGE_COMPLETE:String = "EXCHANGE_COMPLETE";
      
      private static const ITEM_GOLD:uint = 1740029;
      
      private var itemPriceList:HashMap;
      
      private var _canExchangeItems:Array;
      
      private var _ed:EventDispatcher;
      
      public function ExchangeGoldManager()
      {
         var _loc2_:MallProductInfo = null;
         var _loc3_:MallItemInfo = null;
         var _loc4_:MallStoreInfo = null;
         super();
         this.itemPriceList = new HashMap();
         var _loc1_:Array = MallXmlInfo.getItems();
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = _loc2_.items[0];
            _loc4_ = _loc2_.stores[0];
            this.itemPriceList.add(_loc3_.id,uint(_loc4_.salePrice / _loc4_.groupNum));
         }
      }
      
      public static function get instance() : ExchangeGoldManager
      {
         if(!_instance)
         {
            _instance = new ExchangeGoldManager();
         }
         return _instance;
      }
      
      public function get canExchangeItems() : Array
      {
         var _loc2_:SingleItemInfo = null;
         var _loc3_:SingleItemInfo = null;
         this._canExchangeItems = [];
         var _loc1_:Array = ItemManager.itemList.concat(ItemManager.materialsList);
         for each(_loc2_ in _loc1_)
         {
            if(this.itemPriceList.containsKey(_loc2_.itemID))
            {
               _loc3_ = new SingleItemInfo();
               _loc3_.itemID = _loc2_.itemID;
               _loc3_.itemNum = _loc2_.itemNum;
               this._canExchangeItems.push(_loc3_);
            }
         }
         return this._canExchangeItems;
      }
      
      public function getItemToGoldPrice(param1:uint) : uint
      {
         return uint(this.itemPriceList.getValue(param1));
      }
      
      public function exchangeItems(param1:Array) : void
      {
         var _loc4_:SingleItemInfo = null;
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeInt(1);
         _loc2_.writeInt(param1.length);
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            _loc4_ = param1[_loc3_] as SingleItemInfo;
            _loc2_.writeInt(_loc4_.itemID);
            _loc2_.writeInt(_loc4_.itemNum);
            _loc3_++;
         }
         SocketConnection.send(CommandID.EXCHANGE_GOLD,_loc2_);
         SocketConnection.addCmdListener(CommandID.EXCHANGE_GOLD,this.exchangeItemsBackHandler);
      }
      
      private function exchangeItemsBackHandler(param1:SocketEvent) : void
      {
         var _loc8_:uint = 0;
         var _loc9_:uint = 0;
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:uint = _loc2_.readUnsignedInt();
         var _loc5_:uint = _loc2_.readUnsignedInt();
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc8_ = _loc2_.readUnsignedInt();
            _loc9_ = _loc2_.readUnsignedInt();
            ItemManager.removeItem(_loc8_,_loc9_);
            _loc6_++;
         }
         var _loc7_:uint = _loc4_ - ItemManager.getItemCount(ITEM_GOLD);
         ItemManager.addItem(ITEM_GOLD,_loc7_);
         AlertManager.showSimpleItemAlarm("通过兑换获得" + _loc7_ + "个" + ItemXMLInfo.getName(ITEM_GOLD),ClientConfig.getItemIcon(ITEM_GOLD));
         this.ed.dispatchEvent(new CommEvent(EXCHANGE_COMPLETE,_loc4_));
      }
      
      public function get ed() : EventDispatcher
      {
         if(!this._ed)
         {
            this._ed = new EventDispatcher();
         }
         return this._ed;
      }
   }
}

