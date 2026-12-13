package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.net.SocketConnection;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import org.taomee.net.SocketEvent;
   
   public class BatSwapManager extends EventDispatcher
   {
      
      private static var _instance:BatSwapManager;
      
      private var _batSwapID:uint;
      
      private var _num:uint;
      
      public function BatSwapManager()
      {
         super();
         SocketConnection.addCmdListener(CommandID.BAT_SWAP,this.onBatSwapCompleted);
      }
      
      public static function get instance() : BatSwapManager
      {
         if(_instance == null)
         {
            _instance = new BatSwapManager();
         }
         return _instance;
      }
      
      public static function execSwap(param1:uint, param2:uint = 1) : void
      {
         instance.execSwap(param1,param2);
      }
      
      public function execSwap(param1:uint, param2:uint = 1) : void
      {
         if([658,659,660].indexOf(param1) != -1)
         {
            this._batSwapID = param1;
            this._num = param2;
            ActivityExchangeTimesManager.addEventListener(4914,this.onCoinDataBack);
            ActivityExchangeTimesManager.getActiviteTimeInfo(4914);
            return;
         }
         SocketConnection.send(CommandID.BAT_SWAP,param1,param2);
      }
      
      private function onCoinDataBack(param1:Event) : void
      {
         ActivityExchangeTimesManager.removeEventListener(4914,this.onCoinDataBack);
         var _loc2_:int = [658,659,660].indexOf(this._batSwapID);
         var _loc3_:int = [1,10,100][_loc2_] * this._num;
         if(_loc3_ + ActivityExchangeTimesManager.getTimes(4914) > 3000)
         {
            AlertManager.showSimpleAlarm("小侠士，您本周的通宝代币兑换已经超过3000，已达上限。");
            return;
         }
         SocketConnection.send(CommandID.BAT_SWAP,this._batSwapID,this._num);
      }
      
      private function onBatSwapCompleted(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
      }
      
      public function destroy() : void
      {
      }
   }
}

