package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.events.DataEvent;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.utils.ByteArrayUtil;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import org.taomee.net.SocketEvent;
   
   public class BuyMallItemManager
   {
      
      private static var _instance:BuyMallItemManager;
      
      public static const GF_COINS_COMPLETE:String = "GF_COINS_COMPLETE";
      
      public static const CHANGE_COINS_COMPLETE:String = "CHANGE_COINS_COMPLETE";
      
      public static const BUY_COMPLETE:String = "buy_complete";
      
      private var _shopId:uint;
      
      private var _count:uint;
      
      private var _itemNum:uint;
      
      private var _itemId:uint;
      
      private var _sendBa:ByteArray;
      
      private var _gfCoins:uint;
      
      private var _ed:EventDispatcher;
      
      public function BuyMallItemManager()
      {
         super();
         SocketConnection.addCmdListener(CommandID.GET_GF_COINS,this.onGetUserGfCoins);
         SocketConnection.addCmdListener(CommandID.CHANGE_FOR_GF_COINS,this.onChangeCoin);
         SocketConnection.addCmdListener(CommandID.BUY_MALL_ITEMS,this.onBuyItemSuccess);
      }
      
      public static function get instance() : BuyMallItemManager
      {
         if(_instance == null)
         {
            _instance = new BuyMallItemManager();
         }
         return _instance;
      }
      
      public static function addEventListener(param1:String, param2:Function) : void
      {
         instance.addEventListener(param1,param2);
      }
      
      public static function removeEventListener(param1:String, param2:Function) : void
      {
         instance.removeEventListener(param1,param2);
      }
      
      public static function dispatchEvent(param1:Event) : Boolean
      {
         return instance.dispatchEvent(param1);
      }
      
      public function buyItem(param1:uint, param2:uint, param3:uint, param4:uint) : void
      {
         this._shopId = param1;
         this._count = param2;
         this._itemNum = param3;
         this._itemId = param4;
         if(PayPasswordManager.instance.isChecking)
         {
            this.sendToBuy();
         }
         else
         {
            PayPasswordManager.instance.showPasswordCheckPanel(this.sendToBuy);
         }
      }
      
      public function buyItemByBa(param1:ByteArray) : void
      {
         this._sendBa = param1;
         if(PayPasswordManager.instance.isChecking)
         {
            this.sendToBuyByBa();
         }
         else
         {
            PayPasswordManager.instance.showPasswordCheckPanel(this.sendToBuyByBa);
         }
      }
      
      private function sendToBuy() : void
      {
         SocketConnection.send(CommandID.BUY_MALL_ITEMS,this._shopId,this._count,this._itemNum,this._itemId);
      }
      
      private function sendToBuyByBa() : void
      {
         SocketConnection.send(CommandID.BUY_MALL_ITEMS,this._sendBa);
      }
      
      private function onBuyItemSuccess(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:uint = _loc2_.readUnsignedInt();
         var _loc5_:uint = _loc2_.readUnsignedInt();
         var _loc6_:uint = _loc2_.readUnsignedInt();
         var _loc7_:uint = _loc2_.readUnsignedInt();
         this._gfCoins = _loc3_ / 100;
         this.dispatchEvent(new DataEvent(BUY_COMPLETE,{
            "itemID":_loc6_,
            "count":_loc7_
         }));
      }
      
      public function getLeftGfCoins() : void
      {
         SocketConnection.send(CommandID.GET_GF_COINS);
      }
      
      private function onGetUserGfCoins(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         this._gfCoins = _loc2_.readUnsignedInt() / 100;
         this.dispatchEvent(new Event(GF_COINS_COMPLETE));
      }
      
      private function onChangeCoin(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:ByteArray = ByteArrayUtil.clone(_loc2_);
         _loc3_.position = 0;
         var _loc4_:uint = _loc3_.readUnsignedInt();
         var _loc5_:uint = _loc3_.readUnsignedInt();
         this._gfCoins = _loc5_ / 100;
         this.dispatchEvent(new DataEvent(CHANGE_COINS_COMPLETE,{"type":_loc4_}));
      }
      
      public function addEventListener(param1:String, param2:Function) : void
      {
         this.ed.addEventListener(param1,param2);
      }
      
      public function removeEventListener(param1:String, param2:Function) : void
      {
         this.ed.removeEventListener(param1,param2);
      }
      
      public function dispatchEvent(param1:Event) : Boolean
      {
         return this.ed.dispatchEvent(param1);
      }
      
      private function get ed() : EventDispatcher
      {
         if(this._ed == null)
         {
            this._ed = new EventDispatcher();
         }
         return this._ed;
      }
      
      public function get gfCoins() : uint
      {
         return this._gfCoins;
      }
   }
}

