package com.gfp.core.manager
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.events.UserEvent;
   import com.gfp.core.info.SummonInfo;
   import com.gfp.core.info.SysMsgInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.ui.alert.TextAlert;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.TimerEvent;
   import flash.utils.ByteArray;
   import flash.utils.Timer;
   
   public class EquipDurabilityAlertManager
   {
      
      private static var _lowDurabilityEquipArr:Array;
      
      private static var _alertTimer:Timer;
      
      private static var _ed:EventDispatcher;
      
      public static const DURABILITY_ALERT_START:String = "Durability_Alert_start";
      
      private static const STATUS_50:int = 50;
      
      private static const STATUS_70:int = 70;
      
      private static const STATUS_80:int = 80;
      
      private static const STATUS_100:int = 100;
      
      private static const EQUIP_DURABILITY_FACTOR:int = 50;
      
      private static const ALERT_FREQUENCY:int = 180000;
      
      public function EquipDurabilityAlertManager()
      {
         super();
      }
      
      public static function setup() : void
      {
         initialize();
         checkActorCloths();
      }
      
      private static function checkActorCloths() : void
      {
         var _loc2_:SingleEquipInfo = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         _lowDurabilityEquipArr = new Array();
         var _loc1_:Vector.<SingleEquipInfo> = MainManager.actorInfo.clothes;
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = int(_loc2_.duration);
            _loc4_ = ItemXMLInfo.getDuration(_loc2_.itemID) * EQUIP_DURABILITY_FACTOR;
            _loc5_ = _loc4_ - _loc3_;
            if(_loc5_ / _loc4_ * 100 > STATUS_50)
            {
               _lowDurabilityEquipArr.push(_loc2_);
            }
         }
         if(_lowDurabilityEquipArr.length == 0)
         {
            stopShowAlert();
         }
         else
         {
            startShowAlert();
         }
      }
      
      private static function updateEquipDurability(param1:uint, param2:uint) : void
      {
         var _loc4_:SingleEquipInfo = null;
         var _loc3_:Vector.<SingleEquipInfo> = MainManager.actorInfo.clothes;
         for each(_loc4_ in _loc3_)
         {
            if(_loc4_.leftTime == param1)
            {
               _loc4_.duration = param2;
            }
         }
      }
      
      private static function initialize() : void
      {
         MainManager.actorModel.addEventListener(UserEvent.CLOTH_CHANGE,onUserClothChange);
      }
      
      private static function onUserClothChange(param1:UserEvent) : void
      {
         checkActorCloths();
      }
      
      public static function addEquipData(param1:ByteArray) : void
      {
         var _loc2_:Boolean = param1.readUnsignedInt() == 1;
         var _loc3_:int = int(param1.readUnsignedInt());
         var _loc4_:int = int(param1.readUnsignedInt());
         var _loc5_:int = int(param1.readUnsignedInt());
         if(_loc2_)
         {
            updateSummonEquipDurability(_loc3_,_loc4_);
         }
         else
         {
            alertZeroDurability(_loc3_,_loc4_);
            updateEquipDurability(_loc3_,_loc4_);
            checkActorCloths();
         }
      }
      
      private static function updateSummonEquipDurability(param1:int, param2:int) : void
      {
         var _loc4_:Vector.<SingleEquipInfo> = null;
         var _loc5_:SingleEquipInfo = null;
         var _loc3_:SummonInfo = SummonManager.getActorSummonInfo().currentSummonInfo;
         if(Boolean(_loc3_) && Boolean(_loc3_.equips) && _loc3_.equips.length > 0)
         {
            _loc4_ = _loc3_.equips;
            for each(_loc5_ in _loc4_)
            {
               if(_loc5_.leftTime == param1)
               {
                  _loc5_.duration = param2;
               }
            }
         }
      }
      
      private static function alertZeroDurability(param1:int, param2:int) : void
      {
         if(param2 > 0)
         {
            return;
         }
         var _loc3_:SysMsgInfo = new SysMsgInfo();
         _loc3_.npcID = 9999;
         _loc3_.msg = CoreLanguageDefine.EQUIPDURABILITY_CHARACTER_COLLECTION[0] + findEquipNameByUniqueId(param1) + CoreLanguageDefine.EQUIPDURABILITY_CHARACTER_COLLECTION[1];
         SystemMessageManager.addInfo(_loc3_);
         dispatchEvent(new Event(DURABILITY_ALERT_START));
      }
      
      private static function findEquipNameByUniqueId(param1:uint) : String
      {
         var _loc4_:SingleEquipInfo = null;
         var _loc2_:String = "";
         var _loc3_:Vector.<SingleEquipInfo> = MainManager.actorInfo.clothes;
         for each(_loc4_ in _loc3_)
         {
            if(_loc4_.leftTime == param1)
            {
               _loc2_ = ItemXMLInfo.getName(_loc4_.itemID);
               break;
            }
         }
         return _loc2_;
      }
      
      private static function startShowAlert() : void
      {
         if(_alertTimer == null && _lowDurabilityEquipArr.length > 0)
         {
            _alertTimer = new Timer(ALERT_FREQUENCY);
            _alertTimer.addEventListener(TimerEvent.TIMER,onAlertTimer);
            _alertTimer.start();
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
      
      private static function onAlertTimer(param1:TimerEvent) : void
      {
         TextAlert.show(CoreLanguageDefine.EQUIPDURABILITY_CHARACTER_COLLECTION[2]);
      }
      
      public static function stopAlert() : void
      {
         stopShowAlert();
      }
      
      public static function addEventListener(param1:String, param2:Function) : void
      {
         ed.addEventListener(param1,param2);
      }
      
      public static function removeEventListener(param1:String, param2:Function) : void
      {
         ed.removeEventListener(param1,param2);
      }
      
      public static function dispatchEvent(param1:Event) : Boolean
      {
         return ed.dispatchEvent(param1);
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

