package com.gfp.core.manager
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.events.CommEvent;
   import flash.events.EventDispatcher;
   
   public class FunctionManager
   {
      
      public static var disabledMap:Boolean;
      
      public static var disabledTask:Boolean;
      
      public static var disabledNewspaper:Boolean;
      
      public static var disabledActivityPanel:Boolean;
      
      public static var disabledMiniHome:Boolean;
      
      private static var _disabledDemonreCorded:Boolean;
      
      public static var disabledTransfiguration:Boolean;
      
      public static var disabledFightTeam:Boolean;
      
      public static var disabledPickItem:Boolean;
      
      public static var disabledMsg:Boolean;
      
      public static var disabledStorehouse:Boolean;
      
      public static var disabledPvp:Boolean;
      
      public static var disabledTradeHouse:Boolean;
      
      public static var disabledPointTran:Boolean;
      
      public static var disabledMail:Boolean;
      
      public static var disabledGuaranteeTrade:Boolean;
      
      public static var disabledChange:Boolean;
      
      public static var disabledRide:Boolean;
      
      public static var disabledFightAwardPanel:Boolean;
      
      private static var _disabledFightRevive:Boolean;
      
      public static var disabledFightGroup:Boolean;
      
      public static var disabledYiaBiao:Boolean;
      
      public static var disableActivity:Boolean;
      
      public static var disableWulingFengYun:Boolean;
      
      private static var _evtDisptch:EventDispatcher;
      
      public static var disableNewNo1InTheWorld:Boolean;
      
      private static var _disableEveryDayTask:Boolean;
      
      public static const FUNCTION_DISABLED:String = "FUNCTION_DISABLED";
      
      public static var disabledTollgate:Array = [];
      
      public static var allowTollgate:Array = [];
      
      public function FunctionManager()
      {
         super();
      }
      
      public static function get disabledDemonreCorded() : Boolean
      {
         return _disabledDemonreCorded;
      }
      
      public static function set disabledDemonreCorded(param1:Boolean) : void
      {
         _disabledDemonreCorded = param1;
      }
      
      public static function get evtDispatch() : EventDispatcher
      {
         if(!_evtDisptch)
         {
            _evtDisptch = new EventDispatcher();
         }
         return _evtDisptch;
      }
      
      public static function checkDisabled(param1:String) : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc2_:Array = param1.split("/");
         var _loc3_:String = String(_loc2_[_loc2_.length - 1]).split(".")[0];
         switch(_loc3_)
         {
            case "GrowBookNewPanel":
               _loc4_ = disableEveryDayTask;
               break;
            case "MidAutumnFestivalAllInOnePanel":
            case "NewspaperLoadPanel":
               _loc4_ = disableActivity;
               break;
            case "WorldMapPanel":
               _loc4_ = disabledMap;
               break;
            case "TaskBookPanel":
               _loc4_ = disabledTask;
               break;
            case "TaskPanel":
               _loc4_ = disabledTask;
               break;
            case "WulingFengYunYingFenShenPanel":
               _loc4_ = disableWulingFengYun;
               break;
            case "NewNo1InTheWorldPanel":
               _loc4_ = disableNewNo1InTheWorld;
               break;
            case "NewspaperLoadPanel":
               _loc4_ = disabledNewspaper;
               break;
            case "YaBiaoPanel":
               _loc4_ = disabledYiaBiao;
               break;
            case "BossRoadMapPanel":
               _loc4_ = disabledDemonreCorded;
               break;
            case "FightTeamsMemberListPanel":
               _loc4_ = disabledFightTeam;
               break;
            case "StorehousePanel":
               _loc4_ = disabledStorehouse;
               break;
            case "MailSysBox":
               _loc4_ = disabledMail;
         }
         if(_loc4_)
         {
            evtDispatch.dispatchEvent(new CommEvent(FUNCTION_DISABLED,param1));
         }
         return _loc4_;
      }
      
      public static function dispatchDisabledEvt() : void
      {
         evtDispatch.dispatchEvent(new CommEvent(FUNCTION_DISABLED));
      }
      
      public static function get disableEveryDayTask() : Boolean
      {
         return _disableEveryDayTask;
      }
      
      public static function set disableEveryDayTask(param1:Boolean) : void
      {
         _disableEveryDayTask = param1;
         if(_disableEveryDayTask == true)
         {
            ModuleManager.hideModule(ClientConfig.getAppModule("GrowBookNewPanel"));
         }
      }
      
      public static function get disabledFightRevive() : Boolean
      {
         return _disabledFightRevive;
      }
      
      public static function set disabledFightRevive(param1:Boolean) : void
      {
         _disabledFightRevive = param1;
      }
   }
}

