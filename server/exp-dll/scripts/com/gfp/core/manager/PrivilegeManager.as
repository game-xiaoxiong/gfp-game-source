package com.gfp.core.manager
{
   import com.gfp.core.events.DataEvent;
   import com.gfp.core.info.dailyActivity.SwapTimesInfo;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class PrivilegeManager
   {
      
      public static var enablePrivilege:Boolean;
      
      public static var equipPrivilege:Boolean;
      
      public static var weaponVIP:Boolean;
      
      public static var warWinner:uint;
      
      private static var _instance:PrivilegeManager;
      
      public static const PRIVILEGE_CAN_GET:String = "privilege_can_get";
      
      public static const SWAP_ID_ARR:Array = [1773,1774,1775,1776,1777,1778];
      
      public static const GF_COINS_ARR:Array = [1691,1692,1693,1694,1695,1696,1697];
      
      public static var strengthenPrivilege:Boolean = false;
      
      public static var coinsPrivilege:Boolean = false;
      
      private var _dispatcher:EventDispatcher;
      
      public function PrivilegeManager()
      {
         super();
      }
      
      public static function get instance() : PrivilegeManager
      {
         if(_instance == null)
         {
            _instance = new PrivilegeManager();
         }
         return _instance;
      }
      
      public function get dispatcher() : EventDispatcher
      {
         if(this._dispatcher == null)
         {
            this._dispatcher = new EventDispatcher();
         }
         return this._dispatcher;
      }
      
      public function getPrivilegeLeftTime() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < SWAP_ID_ARR.length)
         {
            ActivityExchangeTimesManager.addEventListener(SWAP_ID_ARR[_loc1_],this.checkTimes);
            ActivityExchangeTimesManager.getActiviteTimeInfo(SWAP_ID_ARR[_loc1_]);
            _loc1_++;
         }
      }
      
      private function checkTimes(param1:DataEvent) : void
      {
         var _loc6_:int = 0;
         var _loc2_:SwapTimesInfo = param1.data as SwapTimesInfo;
         var _loc3_:uint = _loc2_.dailyID;
         var _loc4_:uint = _loc2_.limits;
         var _loc5_:uint = _loc2_.times;
         if(SWAP_ID_ARR.indexOf(_loc3_) != -1)
         {
            ActivityExchangeTimesManager.removeEventListener(_loc3_,this.checkTimes);
            _loc6_ = _loc4_ - _loc5_;
            _loc6_ = _loc6_ > 0 ? _loc6_ : 0;
            if(_loc6_ > 0)
            {
               this.removeEvent();
               this.dispatcher.dispatchEvent(new Event(PRIVILEGE_CAN_GET));
            }
         }
      }
      
      private function removeEvent() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < SWAP_ID_ARR.length)
         {
            ActivityExchangeTimesManager.removeEventListener(SWAP_ID_ARR[_loc1_],this.checkTimes);
            _loc1_++;
         }
      }
   }
}

