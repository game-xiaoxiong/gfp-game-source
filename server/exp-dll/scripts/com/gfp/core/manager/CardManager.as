package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.events.CardInsertEvent;
   import com.gfp.core.info.CardInfo;
   import com.gfp.core.net.SocketConnection;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import org.taomee.ds.HashMap;
   import org.taomee.net.SocketEvent;
   
   public class CardManager extends EventDispatcher
   {
      
      private static var _instance:CardManager;
      
      private var cardData:HashMap;
      
      private var cardCatData:HashMap;
      
      public function CardManager()
      {
         super();
      }
      
      public static function get instance() : CardManager
      {
         if(_instance == null)
         {
            _instance = new CardManager();
         }
         return _instance;
      }
      
      public function requestCardData() : void
      {
         SocketConnection.addCmdListener(CommandID.CARD_REQUEST_DATA,this.onAlldata);
         SocketConnection.addCmdListener(CommandID.CARD_INSERT,this.onInsertCard);
         SocketConnection.send(CommandID.CARD_REQUEST_DATA);
      }
      
      private function onAlldata(param1:SocketEvent) : void
      {
         var _loc5_:CardInfo = null;
         var _loc6_:String = null;
         SocketConnection.removeCmdListener(CommandID.CARD_REQUEST_DATA,this.onAlldata);
         this.cardData = new HashMap();
         this.cardCatData = new HashMap();
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = new CardInfo(_loc2_);
            _loc6_ = _loc5_.cardId + "_" + _loc5_.cateId;
            this.cardData.add(_loc6_,_loc5_);
            this.addSetDate(_loc5_);
            _loc4_++;
         }
      }
      
      private function onInsertCard(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         ItemManager.removeItem(_loc3_,1);
         var _loc4_:CardInfo = new CardInfo(_loc2_);
         var _loc5_:String = _loc4_.cardId + "_" + _loc4_.cateId;
         this.cardData.add(_loc5_,_loc4_);
         this.addSetDate(_loc4_);
         dispatchEvent(new CardInsertEvent(CardInsertEvent.CARD_INSERT,_loc4_));
      }
      
      private function addSetDate(param1:CardInfo) : void
      {
         var _loc2_:Array = this.cardCatData.getValue(param1.cateId);
         if(_loc2_ == null)
         {
            _loc2_ = new Array();
            this.cardCatData.add(param1.cateId,_loc2_);
         }
         _loc2_.push(param1);
      }
      
      public function getAllCategoryIdArr() : Array
      {
         return this.cardCatData.getKeys();
      }
      
      public function getAllCards() : Array
      {
         return this.cardData.getValues();
      }
      
      public function isHaveOneCard(param1:int, param2:int) : Boolean
      {
         var _loc3_:String = param1 + "_" + param2;
         return this.cardData.containsKey(_loc3_);
      }
      
      public function getCardArrByCatId(param1:int) : Array
      {
         return this.cardCatData.getValue(param1);
      }
      
      public function getCategoryNumByCateId(param1:int) : int
      {
         var _loc2_:Array = this.getCardArrByCatId(param1);
         if(_loc2_ == null)
         {
            return 0;
         }
         return _loc2_.length;
      }
      
      public function getAllCardNum() : int
      {
         return this.cardData.getValues().length;
      }
   }
}

