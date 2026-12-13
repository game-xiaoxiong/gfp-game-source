package com.gfp.core.manager
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.config.xml.TollgateXMLInfo;
   import com.gfp.core.info.StageInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.info.subCareer.SubCareerType;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.language.ModuleLanguageDefine;
   import com.gfp.core.manager.alert.AlertInfo;
   import com.gfp.core.manager.alert.AlertType;
   import com.gfp.core.ui.alert.Alarm;
   import com.gfp.core.ui.alert.Alert;
   import com.gfp.core.ui.alert.Answer;
   import com.gfp.core.ui.alert.ApplyPharmAnswer;
   import com.gfp.core.ui.alert.BecameYearVipAlert;
   import com.gfp.core.ui.alert.EquipTipAlert;
   import com.gfp.core.ui.alert.GfCardNoticeAlert;
   import com.gfp.core.ui.alert.IAlert;
   import com.gfp.core.ui.alert.InputNumAlert;
   import com.gfp.core.ui.alert.ItemAlarm;
   import com.gfp.core.ui.alert.ItemAlarmFly;
   import com.gfp.core.ui.alert.ItemAlert;
   import com.gfp.core.ui.alert.ItemCountAlert;
   import com.gfp.core.ui.alert.ItemDiamondBox;
   import com.gfp.core.ui.alert.ItemTipAlert;
   import com.gfp.core.ui.alert.NeedItemAlert;
   import com.gfp.core.ui.alert.NumSelectAlert;
   import com.gfp.core.ui.alert.PreventAddictedAlarm;
   import com.gfp.core.ui.alert.PveAlert;
   import com.gfp.core.ui.alert.PvpAlert;
   import com.gfp.core.ui.alert.RelationshipAnswer;
   import com.gfp.core.ui.alert.SetPayPasswordAlert;
   import com.gfp.core.ui.alert.StageLogoMoreAlert;
   import com.gfp.core.ui.alert.SystemMessageAlert;
   import com.gfp.core.ui.alert.TaskReciveAlarm;
   import com.gfp.core.ui.alert.TowerEntryAlert;
   import com.gfp.core.ui.alert.VipNoticeAlert;
   import com.gfp.core.utils.TextFormatUtil;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   
   public class AlertManager
   {
      
      private static var _currAlert:IAlert;
      
      public static var isInited:Boolean = false;
      
      private static var _list:Array = [];
      
      private static var _blockAlert:Boolean = false;
      
      public function AlertManager()
      {
         super();
      }
      
      public static function show(param1:String, param2:String, param3:String = "", param4:DisplayObjectContainer = null, param5:Function = null, param6:Function = null, param7:Function = null, param8:Boolean = true, param9:Boolean = true, param10:Boolean = false, param11:Object = null, param12:Boolean = false, param13:Class = null) : void
      {
         var _loc14_:AlertInfo = null;
         _loc14_ = new AlertInfo();
         _loc14_.type = param1;
         _loc14_.str = param2;
         _loc14_.iconURL = param3;
         _loc14_.parant = param4;
         _loc14_.applyFun = param5;
         _loc14_.cancelFun = param6;
         _loc14_.linkFun = param7;
         _loc14_.disMouse = param8;
         _loc14_.isGC = param9;
         _loc14_.isBreak = param10;
         _loc14_.data = param11;
         _loc14_.isNextNotShow = param12;
         _loc14_.classItem = param13;
         _list.push(_loc14_);
         _list.sortOn("priority",Array.NUMERIC | Array.DESCENDING);
         nextShow();
      }
      
      public static function showSimpleAlarm(param1:String, param2:Function = null) : void
      {
         show(AlertType.ALARM,param1,"",null,param2);
      }
      
      public static function showSimpleAlert(param1:String, param2:Function = null, param3:Function = null, param4:Boolean = false, param5:Class = null) : void
      {
         show(AlertType.ALERT,param1,"",null,param2,param3,null,true,true,false,null,param4,param5);
      }
      
      public static function showSimpleAnswer(param1:String, param2:Function = null, param3:Function = null) : void
      {
         show(AlertType.ANSWER,param1,"",null,param2,param3);
      }
      
      public static function showApplySubCareerAnswer(param1:int) : void
      {
         if(param1 == SubCareerType.TYPE_PHARM)
         {
            show(AlertType.APPLY_PHARM_STUDENT,CoreLanguageDefine.ALERTMANAGER_CHARACTER_COLLECTION[0]);
         }
         else if(param1 == SubCareerType.TYPE_COMPOSE)
         {
            show(AlertType.APPLY_COMPOSE_STUDENT,CoreLanguageDefine.ALERTMANAGER_CHARACTER_COLLECTION[2]);
         }
         else if(param1 == SubCareerType.TYPE_NEW_COMPOSE)
         {
            show(AlertType.APPLY_NEW_COMPOSE_STUDENT,CoreLanguageDefine.ALERTMANAGER_CHARACTER_COLLECTION[3]);
         }
      }
      
      public static function showSimpleItemAlert(param1:String, param2:String, param3:Function = null, param4:Function = null) : void
      {
         show(AlertType.ITEM_BUY_ALERT,param1,param2,null,param3,param4);
      }
      
      public static function showSimpleItemAlarm(param1:String, param2:String, param3:Function = null) : void
      {
         show(AlertType.ITEM_GET_ALARM,param1,param2,null,param3);
      }
      
      public static function showDiamondBox(param1:String, param2:String, param3:Object = null, param4:Function = null) : void
      {
         var _loc5_:AlertInfo = new AlertInfo();
         _loc5_.type = AlertType.ITEM_DIAMOND_BOX_FLY;
         _loc5_.str = param1;
         _loc5_.iconURL = param2;
         _loc5_.parant = null;
         _loc5_.data = param3;
         _loc5_.applyFun = param4;
         _loc5_.cancelFun = null;
         _loc5_.linkFun = null;
         _loc5_.disMouse = true;
         _loc5_.isGC = true;
         _loc5_.isBreak = false;
         _list.push(_loc5_);
         nextShow();
      }
      
      public static function showSimpleItemAlarmFly(param1:String, param2:String, param3:Object = null, param4:Function = null) : void
      {
         var _loc5_:AlertInfo = new AlertInfo();
         _loc5_.type = AlertType.ITEM_GET_ALARM_FLY;
         _loc5_.str = param1;
         _loc5_.iconURL = param2;
         _loc5_.parant = null;
         _loc5_.data = param3;
         _loc5_.applyFun = param4;
         _loc5_.cancelFun = null;
         _loc5_.linkFun = null;
         _loc5_.disMouse = true;
         _loc5_.isGC = true;
         _loc5_.isBreak = false;
         _list.push(_loc5_);
         nextShow();
      }
      
      public static function showSimpleItemTipAlert(param1:String, param2:String, param3:Function = null, param4:Function = null) : void
      {
         show(AlertType.ITEMTIP_BUY_ALERT,param1,param2,null,param3);
      }
      
      public static function showSimpleEquipTipAlert(param1:String, param2:SingleEquipInfo, param3:Function = null, param4:Function = null) : void
      {
         var _loc5_:AlertInfo = new AlertInfo();
         _loc5_.type = AlertType.EQUIPTIP_BUY_ALERT;
         _loc5_.str = param1;
         _loc5_.applyFun = param3;
         _loc5_.cancelFun = param4;
         _loc5_.data = param2;
         _list.push(_loc5_);
         nextShow();
      }
      
      public static function showItemCountAlert(param1:String, param2:String, param3:Function = null, param4:Function = null) : void
      {
         show(AlertType.ITEM_BUY_COUNT_ALERT,param1,param2,null,param3);
      }
      
      public static function showTaskReciveAlarm(param1:String, param2:String, param3:Function = null) : void
      {
         show(AlertType.TASK_RECIVE_ALARM,param1,param2,null,param3);
      }
      
      public static function showStageEnterAlert(param1:uint, param2:Function = null, param3:Function = null) : void
      {
         var _loc4_:StageInfo = new StageInfo();
         _loc4_.stageID = param1;
         _loc4_.stageLevel = TollgateXMLInfo.getMinLv(param1) + "-" + TollgateXMLInfo.getMaxLv(param1) + CoreLanguageDefine.SPECIAL_CHARACTER[1];
         _loc4_.stageName = TollgateXMLInfo.getName(param1);
         _loc4_.stageMonster = TollgateXMLInfo.getMonsters(param1);
         _loc4_.stageDesc = TollgateXMLInfo.getDesc(param1);
         _loc4_.stageStar = TollgateXMLInfo.getStar(param1);
         _loc4_.userLv = TollgateXMLInfo.getUserLv(param1);
         var _loc5_:AlertInfo = new AlertInfo();
         _loc5_.type = AlertType.STAGE_ENTER_ALERT;
         _loc5_.str = _loc4_.stageName;
         _loc5_.applyFun = param2;
         _loc5_.cancelFun = param3;
         _loc5_.data = _loc4_;
         _list.push(_loc5_);
         nextShow();
      }
      
      public static function showTowerEnterAlert(param1:Function = null, param2:Function = null) : void
      {
         var _loc3_:AlertInfo = new AlertInfo();
         _loc3_.type = AlertType.TOWER_ENTER_ALERT;
         _loc3_.str = CoreLanguageDefine.SPECIAL_CHARACTER[2];
         _loc3_.applyFun = param1;
         _loc3_.cancelFun = param2;
         _list.push(_loc3_);
         nextShow();
      }
      
      public static function showForInfo(param1:AlertInfo) : void
      {
         _list.push(param1);
         nextShow();
      }
      
      public static function showTradeMapUnavailableAlarm() : void
      {
         showSimpleAlarm(CoreLanguageDefine.ALERTMANAGER_CHARACTER_COLLECTION[1]);
      }
      
      public static function showForInputNum(param1:uint = 0, param2:Function = null, param3:Function = null) : void
      {
         var _loc4_:AlertInfo = new AlertInfo();
         _loc4_.type = AlertType.INPUT_NUM_ALERT;
         _loc4_.str = "";
         _loc4_.applyFun = param2;
         _loc4_.cancelFun = param3;
         _loc4_.maxInputChar = param1;
         _loc4_.isNumberInput = true;
         _list.push(_loc4_);
         nextShow();
      }
      
      public static function showForNumSelectAlert(param1:Function = null, param2:Function = null, param3:* = null, param4:uint = 6, param5:int = 0, param6:Boolean = false) : void
      {
         var _loc7_:AlertInfo = new AlertInfo();
         _loc7_.type = AlertType.NUM_SELECT_ALERT;
         _loc7_.str = "";
         _loc7_.applyFun = param1;
         _loc7_.cancelFun = param2;
         _loc7_.maxInputChar = param4;
         _loc7_.data = param3;
         _loc7_.isNumberInput = true;
         _loc7_.forceMaxCount = param5;
         _loc7_.enableAjust = param6;
         _list.push(_loc7_);
         nextShow();
      }
      
      public static function showForInputString(param1:uint = 0, param2:Function = null, param3:Function = null) : void
      {
         var _loc4_:AlertInfo = new AlertInfo();
         _loc4_.type = AlertType.INPUT_NUM_ALERT;
         _loc4_.str = "";
         _loc4_.applyFun = param2;
         _loc4_.cancelFun = param3;
         _loc4_.maxInputChar = param1;
         _loc4_.isNumberInput = false;
         _list.push(_loc4_);
         nextShow();
      }
      
      public static function showItemGetAlert(param1:uint, param2:uint, param3:Function = null, param4:Function = null) : void
      {
         var _loc5_:String = ItemXMLInfo.getName(param1);
         var _loc6_:String = ClientConfig.getItemIcon(param1);
         var _loc7_:String = "获得 " + TextFormatUtil.getRedText(param2.toString()) + " 个" + TextFormatUtil.getRedText(_loc5_);
         showSimpleItemAlarm(_loc7_,_loc6_,param3);
      }
      
      public static function nextShow() : void
      {
         var _loc1_:AlertInfo = null;
         if(!isInited)
         {
            return;
         }
         if(_blockAlert)
         {
            return;
         }
         if(_list.length == 0)
         {
            return;
         }
         if(_currAlert == null)
         {
            _loc1_ = _list.shift() as AlertInfo;
            switch(_loc1_.type)
            {
               case AlertType.ALARM:
                  _currAlert = new Alarm(_loc1_);
                  break;
               case AlertType.ALERT:
                  _currAlert = new Alert(_loc1_);
                  break;
               case AlertType.ANSWER:
                  _currAlert = new Answer(_loc1_);
                  break;
               case AlertType.APPLY_PHARM_STUDENT:
                  _currAlert = new ApplyPharmAnswer(_loc1_);
                  break;
               case AlertType.APPLY_COMPOSE_STUDENT:
                  _currAlert = new ApplyPharmAnswer(_loc1_);
                  break;
               case AlertType.APPLY_NEW_COMPOSE_STUDENT:
                  _currAlert = new ApplyPharmAnswer(_loc1_);
                  break;
               case AlertType.ITEM_BUY_ALERT:
                  _currAlert = new ItemAlert(_loc1_);
                  break;
               case AlertType.ITEM_GET_ALARM:
                  _currAlert = new ItemAlarm(_loc1_);
                  break;
               case AlertType.ITEM_GET_ALARM_FLY:
                  _currAlert = new ItemAlarmFly(_loc1_);
                  break;
               case AlertType.ITEM_DIAMOND_BOX_FLY:
                  _currAlert = new ItemDiamondBox(_loc1_);
                  break;
               case AlertType.ITEMTIP_BUY_ALERT:
                  _currAlert = new ItemTipAlert(_loc1_);
                  break;
               case AlertType.EQUIPTIP_BUY_ALERT:
                  _currAlert = new EquipTipAlert(_loc1_);
                  break;
               case AlertType.ITEM_BUY_COUNT_ALERT:
                  _currAlert = new ItemCountAlert(_loc1_);
                  break;
               case AlertType.TASK_RECIVE_ALARM:
                  _currAlert = new TaskReciveAlarm(_loc1_);
                  break;
               case AlertType.STAGE_ENTER_ALERT:
                  _currAlert = new StageLogoMoreAlert(_loc1_);
                  break;
               case AlertType.TOWER_ENTER_ALERT:
                  _currAlert = new TowerEntryAlert(_loc1_);
                  break;
               case AlertType.RELATIONSHIP_ANSWER:
                  _currAlert = new RelationshipAnswer(_loc1_);
                  break;
               case AlertType.SYSTEM_MESSAGE_ALERT:
                  _currAlert = new SystemMessageAlert(_loc1_);
                  break;
               case AlertType.PREVENT_ADDICTED_ALARM:
                  _currAlert = new PreventAddictedAlarm(_loc1_);
                  break;
               case AlertType.START_PVP:
                  _currAlert = new PvpAlert(_loc1_);
                  break;
               case AlertType.START_PVE:
                  _currAlert = new PveAlert(_loc1_);
                  break;
               case AlertType.VIP_NOTICE:
                  _currAlert = new VipNoticeAlert(_loc1_);
                  break;
               case AlertType.BECAME_YEAR_VIP:
                  _currAlert = new BecameYearVipAlert(_loc1_);
                  break;
               case AlertType.GF_CARD_NOTICE:
                  _currAlert = new GfCardNoticeAlert(_loc1_);
                  break;
               case AlertType.INPUT_NUM_ALERT:
                  _currAlert = new InputNumAlert(_loc1_);
                  break;
               case AlertType.NUM_SELECT_ALERT:
                  _currAlert = new NumSelectAlert(_loc1_);
                  break;
               case AlertType.SET_PAY_PWD:
                  _currAlert = new SetPayPasswordAlert(_loc1_);
                  break;
               case AlertType.NEED_ITEM_ALERT:
                  _currAlert = new NeedItemAlert(_loc1_);
                  break;
               default:
                  return;
            }
            _currAlert.addEventListener(Event.CLOSE,onClose);
            _currAlert.show();
         }
         else if(Boolean(_currAlert.info) && _currAlert.info.priority < AlertInfo(_list[0]).priority)
         {
            _currAlert.hide();
         }
      }
      
      public static function closeCurrentAlert() : void
      {
         if(_currAlert)
         {
            _currAlert.removeEventListener(Event.CLOSE,onClose);
            _currAlert.destroy();
            _currAlert = null;
         }
      }
      
      public static function destroy() : void
      {
         if(_currAlert)
         {
            if(_currAlert.info.isGC)
            {
               _currAlert.removeEventListener(Event.CLOSE,onClose);
               _currAlert.destroy();
               _currAlert = null;
            }
         }
         _list = _list.filter(function(param1:AlertInfo, param2:int, param3:Array):Boolean
         {
            if(param1.isGC)
            {
               return false;
            }
            return true;
         });
      }
      
      public static function showBagFull() : void
      {
         showSimpleAlarm(ModuleLanguageDefine.BAG_FULL);
      }
      
      public static function showEquiBagFull() : void
      {
         showSimpleAlarm(ModuleLanguageDefine.EQUI_BAG_FULL);
      }
      
      public static function showSimpleSubAlarm(param1:String, param2:Function = null, ... rest) : void
      {
         var _loc4_:String = TextFormatUtil.substitute(param1,rest);
         showSimpleAlarm(_loc4_,param2);
      }
      
      public static function showSetPayPasswordAlarm(param1:String, param2:Function = null) : void
      {
         show(AlertType.SET_PAY_PWD,param1,"",null,param2);
      }
      
      public static function showNeedItemAlert(param1:String, param2:int, param3:Function = null, param4:Function = null, param5:Function = null) : void
      {
         show(AlertType.NEED_ITEM_ALERT,param1,"",null,param3,param4,null,true,true,false,{
            "itemID":param2,
            "buyCallback":param5
         });
      }
      
      private static function onClose(param1:Event) : void
      {
         var _loc2_:Boolean = _currAlert.info.isBreak;
         _currAlert.removeEventListener(Event.CLOSE,onClose);
         _currAlert.destroy();
         _currAlert = null;
         if(!_loc2_)
         {
            nextShow();
         }
      }
      
      public static function hasAlert() : Boolean
      {
         return _currAlert != null;
      }
      
      public static function set blockAlert(param1:Boolean) : void
      {
         if(_blockAlert != param1)
         {
            _blockAlert = param1;
            if(param1 == false && _currAlert == null)
            {
               nextShow();
            }
         }
      }
   }
}

