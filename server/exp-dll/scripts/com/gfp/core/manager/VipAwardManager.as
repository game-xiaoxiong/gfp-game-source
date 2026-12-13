package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.Constant;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.utils.ActivityTimeUtil;
   import com.gfp.core.utils.ByteArrayUtil;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import org.taomee.net.SocketEvent;
   
   public class VipAwardManager
   {
      
      private static var _swapIDs:Array;
      
      private static var _swapTimes:uint;
      
      private static var _ed:EventDispatcher;
      
      public static const FESTIVAL_ACTIVITY_ID:uint = 0;
      
      public static const VIP_AWARD_COMPLETE:String = "award_complete";
      
      public static const VIP_AWARD_LEFT:String = "award_left";
      
      public static const VIP_SUIT_UPDATE:String = "vip_suit_update";
      
      private static var _weekIDArr:Array = [28,29,30,31,32,33,398,398,398,398];
      
      private static var _lvlIDArr:Array = [384,385,386,387,388,389,390,2970,2971,2972];
      
      public static var SUIT_EXE:int = 4531;
      
      public function VipAwardManager()
      {
         super();
      }
      
      public static function getSwapTimes() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:Boolean = false;
         var _loc3_:int = 0;
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         if(MainManager.actorInfo.isVip)
         {
            if(MainManager.vipLevel >= 2 && FESTIVAL_ACTIVITY_ID != 0 && ActivityExchangeTimesManager.getTimes(FESTIVAL_ACTIVITY_ID) == 0)
            {
               ActivityTimeUtil.check(99,timeCheckApp,false);
            }
            SocketConnection.addCmdListener(CommandID.DAILY_USE_TIME,onCheckTime);
            _swapIDs = new Array();
            _swapTimes = 0;
            _loc1_ = MainManager.actorInfo.vipLevel;
            _loc2_ = MainManager.actorInfo.isYearVip;
            if(_loc1_ > Constant.VIP_TOP_LVL)
            {
               _loc1_ = Constant.VIP_TOP_LVL;
            }
            if(_loc2_)
            {
               _loc5_ = 681;
            }
            else
            {
               _loc5_ = uint(_weekIDArr[_loc1_ - 1]);
            }
            SocketConnection.send(CommandID.DAILY_USE_TIME,_loc5_);
            _swapIDs.push(_loc5_);
            _loc3_ = 0;
            while(_loc3_ < _loc1_)
            {
               if(_lvlIDArr[_loc3_] < 2000)
               {
                  _swapIDs.push(_lvlIDArr[_loc3_]);
                  SocketConnection.send(CommandID.DAILY_USE_TIME,_lvlIDArr[_loc3_]);
               }
               else
               {
                  update(_lvlIDArr[_loc3_],ActivityExchangeTimesManager.getTimes(_lvlIDArr[_loc3_]));
               }
               _loc3_++;
            }
            if(_loc1_ >= 1)
            {
               SocketConnection.send(CommandID.DAILY_USE_TIME,37);
               _swapIDs.push(37);
            }
            if(_loc1_ >= 3)
            {
               SocketConnection.send(CommandID.DAILY_USE_TIME,36);
               _swapIDs.push(36);
            }
            if(_loc1_ >= 5)
            {
               SocketConnection.send(CommandID.DAILY_USE_TIME,234);
               _swapIDs.push(234);
            }
            if(_loc1_ >= 7)
            {
               _swapIDs.push(3835);
               update(3835,ActivityExchangeTimesManager.getTimes(3835));
            }
            if(_loc2_)
            {
               SocketConnection.send(CommandID.DAILY_USE_TIME,679);
               _swapIDs.push(679);
               SocketConnection.send(CommandID.DAILY_USE_TIME,680);
               _swapIDs.push(680);
            }
            _loc4_ = 2999;
            if(_loc1_ >= 10)
            {
               _swapIDs.push(_loc4_);
               update(_loc4_,ActivityExchangeTimesManager.getTimes(_loc4_));
            }
            update(SUIT_EXE,ActivityExchangeTimesManager.getTimes(SUIT_EXE));
         }
         else
         {
            _swapIDs = [];
            _swapIDs.push(3834);
            update(3834,ActivityExchangeTimesManager.getTimes(3834));
         }
      }
      
      private static function timeCheckApp() : void
      {
         dispatchEvent(new Event(VIP_AWARD_LEFT));
      }
      
      private static function onCheckTime(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = ByteArrayUtil.clone(param1.data as ByteArray);
         _loc2_.position = 0;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:uint = _loc2_.readUnsignedInt();
         var _loc5_:int = _swapIDs.indexOf(_loc3_);
         if(_loc5_ != -1)
         {
            ++_swapTimes;
            if(_loc4_ == 0)
            {
               removeSocketEvent();
               dispatchEvent(new Event(VIP_AWARD_LEFT));
            }
            if(_swapTimes == _swapIDs.length - 1)
            {
               removeSocketEvent();
            }
         }
      }
      
      private static function update(param1:uint, param2:uint) : void
      {
         if(param2 == 0)
         {
            removeSocketEvent();
            dispatchEvent(new Event(VIP_AWARD_LEFT));
         }
      }
      
      public static function removeSocketEvent() : void
      {
         SocketConnection.removeCmdListener(CommandID.DAILY_USE_TIME,onCheckTime);
      }
      
      public static function destory() : void
      {
         _swapIDs = null;
         removeSocketEvent();
      }
      
      public static function addListener(param1:String, param2:Function) : void
      {
         ed.addEventListener(param1,param2);
      }
      
      public static function removeListener(param1:String, param2:Function) : void
      {
         ed.removeEventListener(param1,param2);
      }
      
      public static function dispatchEvent(param1:Event) : void
      {
         ed.dispatchEvent(param1);
      }
      
      private static function get ed() : EventDispatcher
      {
         if(_ed == null)
         {
            _ed = new EventDispatcher();
         }
         return _ed;
      }
   }
}

