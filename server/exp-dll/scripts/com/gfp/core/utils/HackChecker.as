package com.gfp.core.utils
{
   import com.gfp.core.manager.AlertManager;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class HackChecker
   {
      
      private static var timer:Timer;
      
      private static var prevDate:Number;
      
      private static var prevTime:int;
      
      public static const checkInterval:int = 1000;
      
      private static var blur:int = 50;
      
      public static var hackHandler:Function = defaultHackHandler;
      
      public function HackChecker()
      {
         super();
      }
      
      public static function enabledCheckSpeedUp(param1:int = 1000, param2:int = 20) : void
      {
         HackChecker.blur = param2;
         timer = new Timer(param1);
         timer.addEventListener(TimerEvent.TIMER,timeHandler);
         timer.start();
      }
      
      private static function timeHandler(param1:TimerEvent) : void
      {
         var _loc2_:int = getTimer();
         var _loc3_:Number = new Date().getTime();
         var _loc4_:int = _loc2_ - prevTime;
         if(!isNaN(prevDate) && Math.abs(_loc4_ - (_loc3_ - prevDate)) > blur)
         {
            hackHandler();
         }
         prevDate = _loc3_;
         prevTime = _loc2_;
      }
      
      public static function defaultHackHandler() : void
      {
         AlertManager.showSimpleAlarm("小侠士，检测到您可能使用了一些外挂进程。");
      }
   }
}

