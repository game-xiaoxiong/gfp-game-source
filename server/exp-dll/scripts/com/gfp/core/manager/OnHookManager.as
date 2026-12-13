package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.info.OnHookInfo;
   import com.gfp.core.net.SocketConnection;
   import flash.utils.ByteArray;
   import org.taomee.net.SocketEvent;
   
   public class OnHookManager
   {
      
      private static var _hookInfo:OnHookInfo;
      
      public static const MAX_SAVE_COIN:int = 10000000;
      
      public static const MAX_SAVE_HUNTPOINT:int = 10000;
      
      public static const DEFAULT_ACTIVITY:uint = 0;
      
      public static const SNOW_ACTIVITY:uint = 10;
      
      public function OnHookManager()
      {
         super();
      }
      
      public static function setup() : void
      {
         SocketConnection.addCmdListener(CommandID.GET_ON_HOOK_INFO,onHookInfoSocket);
         SocketConnection.send(CommandID.GET_ON_HOOK_INFO);
      }
      
      private static function onHookInfoSocket(param1:SocketEvent) : void
      {
         _hookInfo = param1.data as OnHookInfo;
         if(isOnHookIng())
         {
            ModuleManager.turnAppModule("OnHookPanel","加载伏魔阵。。。");
         }
      }
      
      public static function isOnHookIng() : Boolean
      {
         if(_hookInfo.actorStartTime != 0)
         {
            return true;
         }
         return false;
      }
      
      public static function updateCoins(param1:int, param2:int) : void
      {
         _hookInfo.leftCoins += param1;
         _hookInfo.leftHuntPoint += param2;
      }
      
      public static function get hookInfo() : OnHookInfo
      {
         return _hookInfo;
      }
      
      public static function isActorHookIng() : Boolean
      {
         return hookInfo.actorStartTime > 0;
      }
      
      public static function isSummonHookIng() : Boolean
      {
         return hookInfo.summonStartTime > 0;
      }
      
      public static function startHook(param1:Boolean, param2:uint) : void
      {
         if(param1)
         {
            hookInfo.summonStartTime = param2;
         }
         else
         {
            hookInfo.actorStartTime = param2;
         }
      }
      
      public static function endActorOnHook(param1:uint) : void
      {
         hookInfo.actorStartTime = 0;
         hookInfo.leftCoins = param1;
      }
      
      public static function endSummonOnHook(param1:uint) : void
      {
         hookInfo.summonStartTime = 0;
         hookInfo.hookSummonUniqId = 0;
         hookInfo.leftHuntPoint = param1;
      }
      
      public static function addSnowCmd() : void
      {
         removeSnowCmd();
         SocketConnection.addCmdListener(CommandID.TOP_UP_CONIN,onTopUpSocket);
         SocketConnection.send(CommandID.TOP_UP_CONIN,SNOW_ACTIVITY,1000000,1000);
      }
      
      private static function onTopUpSocket(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.TOP_UP_CONIN,onTopUpSocket);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:int = int(_loc2_.readUnsignedInt());
         var _loc5_:int = int(_loc2_.readUnsignedInt());
         updateCoins(_loc4_,_loc5_);
         AlertManager.showSimpleAlarm("小侠士，恭喜你在伏魔阵中存入了" + _loc4_ + "功夫豆，" + _loc5_ + "点伏魔点");
      }
      
      public static function removeSnowCmd() : void
      {
         SocketConnection.removeCmdListener(CommandID.TOP_UP_CONIN,onTopUpSocket);
      }
   }
}

