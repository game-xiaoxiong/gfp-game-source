package com.gfp.core.manager
{
   import com.gfp.core.events.SummonEvent;
   import com.gfp.core.info.SummonInfo;
   import com.gfp.core.info.UserSummonInfos;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.ui.alert.TextAlert;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class SummonMonsterAlertManager
   {
      
      private static var _alertTimer:Timer;
      
      private static const ALERT_FREQUENCY:int = 180000;
      
      public function SummonMonsterAlertManager()
      {
         super();
      }
      
      public static function setup() : void
      {
         initialaze();
         checkSummonFightValue();
      }
      
      public static function initialaze() : void
      {
         SummonManager.addUserListener(SummonEvent.SUMMON_UPDATE,MainManager.actorID,onSummonUse);
         SummonManager.addUserListener(SummonEvent.SUMMON_FOLLOW,MainManager.actorID,onSummonCall);
      }
      
      private static function onSummonCall(param1:SummonEvent) : void
      {
         var _loc2_:Boolean = SummonManager.getUserSummonModel(MainManager.actorInfo.userID) != null;
         if(_loc2_)
         {
            checkSummonFightValue();
         }
         else
         {
            stopShowAlert();
         }
      }
      
      private static function onSummonUse(param1:SummonEvent) : void
      {
         checkSummonFightValue();
      }
      
      public static function checkSummonFightValue() : void
      {
         var _loc1_:UserSummonInfos = SummonManager.getUserSummonInfo(MainManager.actorID);
         var _loc2_:SummonInfo = _loc1_.currentSummonInfo;
         if(Boolean(_loc2_) && _loc2_.mp <= 20)
         {
            startShowAlert();
         }
         else
         {
            stopShowAlert();
         }
      }
      
      private static function startShowAlert() : void
      {
         if(_alertTimer == null)
         {
            _alertTimer = new Timer(ALERT_FREQUENCY);
            _alertTimer.addEventListener(TimerEvent.TIMER,onAlertTimer);
            _alertTimer.start();
         }
      }
      
      private static function onAlertTimer(param1:TimerEvent) : void
      {
         var _loc2_:UserSummonInfos = SummonManager.getUserSummonInfo(MainManager.actorID);
         var _loc3_:SummonInfo = _loc2_.currentSummonInfo;
         if(Boolean(_loc3_) && _loc3_.mp <= 20)
         {
            if(MapManager.isFightMap && _loc3_.mp == 10)
            {
               TextAlert.show(CoreLanguageDefine.SUMMONMONSTERALERT_CHARACTER_COLLECTION[0]);
            }
            else
            {
               TextAlert.show(CoreLanguageDefine.SUMMONMONSTERALERT_CHARACTER_COLLECTION[1]);
            }
         }
         else
         {
            stopShowAlert();
         }
      }
      
      private static function stopShowAlert() : void
      {
         if(_alertTimer)
         {
            _alertTimer.removeEventListener(TimerEvent.TIMER,onAlertTimer);
            _alertTimer.stop();
            _alertTimer = null;
         }
      }
   }
}

