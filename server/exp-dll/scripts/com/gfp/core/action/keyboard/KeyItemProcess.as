package com.gfp.core.action.keyboard
{
   import com.gfp.core.CommandID;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.DailyActivityXMLInfo;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.config.xml.TollgateXMLInfo;
   import com.gfp.core.config.xml.TreasureMapXMLInfo;
   import com.gfp.core.events.ExchangeEvent;
   import com.gfp.core.info.ActivityExchangeAwardInfo;
   import com.gfp.core.info.CDInfo;
   import com.gfp.core.info.DailyActiveAwardInfo;
   import com.gfp.core.info.KeyInfo;
   import com.gfp.core.info.dailyActivity.DailyActivityAward;
   import com.gfp.core.info.dailyActivity.DailyActivityInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.ActivityExchangeCommander;
   import com.gfp.core.manager.AlertManager;
   import com.gfp.core.manager.BatSwapManager;
   import com.gfp.core.manager.CDManager;
   import com.gfp.core.manager.GodManager;
   import com.gfp.core.manager.ItemManager;
   import com.gfp.core.manager.KeyManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.ModuleManager;
   import com.gfp.core.manager.SummonManager;
   import com.gfp.core.manager.TeamsRelationManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.model.SummonModel;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.ui.alert.TextAlert;
   import com.gfp.core.utils.ItemSubType;
   import flash.utils.ByteArray;
   import org.taomee.net.SocketEvent;
   
   public class KeyItemProcess
   {
      
      private static const OUTSTR:String = CoreLanguageDefine.KEYITEMPROCESS_CHARACTER_COLLECTION[0];
      
      private static const LEGEND_EQUIP_POT:Array = [2740545,2740546,2740547,2740548,2740549,2740550,2740551,2740700,2740611,2740612,2740613,2740614,2740615,2740616,2740617,2740703,2740552,2740553,2740554,2740555,2740556,2740557,2740558,2740701,2740646,2740647,2740648,2740649,2740650,2740651,2740652,2740704,2740573,2740574,2740575,2740576,2740577,2740578,2740579,2740702];
      
      public function KeyItemProcess()
      {
         super();
      }
      
      public static function exec(param1:IActionSprite, param2:KeyInfo) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(param2.dataID)
         {
            _loc3_ = ItemXMLInfo.getRoleType(param2.dataID);
            if(_loc3_ > 0 && _loc3_ != MainManager.roleType)
            {
               AlertManager.showSimpleAlarm("不能使用其他职业的物品哦！");
               return;
            }
            _loc4_ = int(ItemXMLInfo.getCatID(param2.dataID));
            if(!isCanUseAndShowInfo(param2))
            {
               return;
            }
            if(isSpecialUse(param2))
            {
               return;
            }
            if(_loc4_ == ItemXMLInfo.MEDICINE_CAT)
            {
               if(!isNeedMedicine(param2))
               {
                  return;
               }
               if(!isCanUseMedic(param2))
               {
                  return;
               }
            }
            if(_loc4_ == ItemXMLInfo.SUMMON_FOOD)
            {
               if(!isSummonNeedMedicine(param2))
               {
                  return;
               }
            }
            if(_loc4_ == ItemXMLInfo.SWAPACTION_ITEM)
            {
               execSwapAction(param2.dataID);
               return;
            }
            if(isTreasureMapItem(param2))
            {
               ModuleManager.turnModule(ClientConfig.getAppModule("TreasureMapPanel"),"",param2.dataID);
               return;
            }
            if(isSummonCatchItem(param2))
            {
               if(!SummonManager.catchtable)
               {
                  TextAlert.show("没有可捕获的仙兽");
                  return;
               }
            }
            useItem(param2);
         }
      }
      
      private static function execSwapAction(param1:uint) : void
      {
         var _loc2_:uint = ItemXMLInfo.getSwapId(param1);
         var _loc3_:uint = ItemXMLInfo.getBatSwapID(param1);
         if(_loc2_ == 0)
         {
            if(_loc3_ > 0)
            {
               BatSwapManager.execSwap(_loc3_);
            }
            return;
         }
         ActivityExchangeCommander.exchange(_loc2_);
      }
      
      private static function isFightTeamExpItem(param1:uint) : Boolean
      {
         return param1 == 1300336 || param1 == 1300338;
      }
      
      private static function useFightTeamExpItem(param1:uint) : void
      {
         ActivityExchangeCommander.addEventListener(ExchangeEvent.EXCHANGE_COMPLETE,onExchangeComplete);
         ActivityExchangeCommander.exchange(ItemXMLInfo.getSwapId(param1));
      }
      
      private static function onExchangeComplete(param1:ExchangeEvent) : void
      {
         ActivityExchangeCommander.removeEventListener(ExchangeEvent.EXCHANGE_COMPLETE,onExchangeComplete);
         var _loc2_:ActivityExchangeAwardInfo = param1.info;
         if(_loc2_.id == 1416)
         {
            if(TeamsRelationManager.instance.fightTeamsMemberInfo)
            {
               TeamsRelationManager.instance.fightTeamsMemberInfo.addTeamExp(10);
               AlertManager.showSimpleAlarm("恭喜你，你的侠士团经验增加10点。");
            }
         }
         if(_loc2_.id == 1427)
         {
            if(TeamsRelationManager.instance.fightTeamsMemberInfo)
            {
               TeamsRelationManager.instance.fightTeamsMemberInfo.addTeamExp(50);
               AlertManager.showSimpleAlarm("恭喜你，你的侠士团经验增加50点。");
            }
         }
      }
      
      private static function isLegendEquipPot(param1:KeyInfo) : Boolean
      {
         return LEGEND_EQUIP_POT.indexOf(param1.dataID) != -1;
      }
      
      private static function isTreasureMapItem(param1:KeyInfo) : Boolean
      {
         var _loc2_:Array = TreasureMapXMLInfo.getTreasures();
         return _loc2_.indexOf(param1.dataID) != -1;
      }
      
      private static function isSummonCatchItem(param1:KeyInfo) : Boolean
      {
         return KeyManager.catchSummonItems.indexOf(param1.dataID) != -1;
      }
      
      public static function useItem(param1:KeyInfo) : void
      {
         var _loc2_:CDInfo = null;
         if(ItemXMLInfo.getCD(param1.dataID) != 0)
         {
            _loc2_ = new CDInfo();
            _loc2_.id = param1.dataID;
            _loc2_.runTime = ItemXMLInfo.getPublicCD(param1.dataID) * 1000;
            _loc2_.cdTime = ItemXMLInfo.getCD(param1.dataID) * 1000;
            CDManager.itemCD.add(_loc2_);
         }
         ItemManager.useItem(param1.dataID);
      }
      
      private static function isItemLevelAvailable(param1:KeyInfo) : Boolean
      {
         var _loc2_:Boolean = false;
         if(MainManager.actorModel.info.lv >= ItemXMLInfo.getUserLevel(param1.dataID))
         {
            _loc2_ = true;
         }
         return _loc2_;
      }
      
      private static function isItemPvpAvailable(param1:KeyInfo) : Boolean
      {
         var _loc2_:Boolean = false;
         if(ItemXMLInfo.getPvpAvailable(param1.dataID))
         {
            _loc2_ = true;
         }
         return _loc2_;
      }
      
      private static function isInPvpMap() : Boolean
      {
         return MapManager.mapInfo.mapType == MapType.PVP;
      }
      
      private static function isVirtualPvP() : Boolean
      {
         var _loc1_:int = int(MapManager.mapInfo.id);
         if(_loc1_ == 1093901 || _loc1_ == 1094101)
         {
            return true;
         }
         return false;
      }
      
      private static function isExpExchangItem(param1:uint) : Boolean
      {
         if(param1 == 1300317 || param1 == 1300318 || param1 == 1300319 || param1 == 1300320 || param1 == 1300321)
         {
            return true;
         }
         return param1 == 1300308 || param1 == 1300309 || param1 == 1300307 || param1 == 1300310 || param1 == 1300311 || param1 == 1300312 || param1 == 1303025 || param1 == 1303026 || param1 == 1300315 || param1 == 1300316;
      }
      
      private static function useExpExchangeItem(param1:uint) : void
      {
         if(MapManager.currentMap.info.mapType == MapType.STAND)
         {
            SocketConnection.addCmdListener(CommandID.DAILY_ACTIVITY,onUseExpExchangeItem);
            useActivityExchangeItem(param1);
         }
         else
         {
            TextAlert.show(CoreLanguageDefine.KEYITEMPROCESS_CHARACTER_COLLECTION[7]);
         }
      }
      
      private static function onUseExpExchangeItem(param1:SocketEvent) : void
      {
         var _loc4_:DailyActivityInfo = null;
         var _loc5_:int = 0;
         var _loc2_:DailyActiveAwardInfo = param1.data as DailyActiveAwardInfo;
         var _loc3_:uint = uint(_loc2_.type);
         if(_loc3_ == DailyActivityXMLInfo.TYPE_EXP || _loc2_.dailyActivityId == 336 || _loc2_.dailyActivityId == 335)
         {
            _loc4_ = DailyActivityXMLInfo.getActivityById(_loc2_.dailyActivityId);
            _loc5_ = _loc4_.costVect[0].id;
            SocketConnection.removeCmdListener(CommandID.DAILY_ACTIVITY,onUseExpExchangeItem);
            DailyActivityAward.addAward(_loc2_);
         }
      }
      
      private static function useMallExchangeItem(param1:uint) : void
      {
         if(MapManager.currentMap.info.mapType == MapType.STAND)
         {
            useActivityExchangeItem(param1);
            SocketConnection.addCmdListener(CommandID.DAILY_ACTIVITY,onUseMallExchangeItem);
         }
         else
         {
            TextAlert.show(CoreLanguageDefine.KEYITEMPROCESS_CHARACTER_COLLECTION[7]);
         }
      }
      
      private static function onUseMallExchangeItem(param1:SocketEvent) : void
      {
         var _loc2_:DailyActiveAwardInfo = param1.data as DailyActiveAwardInfo;
         var _loc3_:uint = uint(_loc2_.type);
         if(_loc3_ == DailyActivityXMLInfo.TYPE_MALL_CHANGE)
         {
            DailyActivityAward.addAward(_loc2_);
            SocketConnection.removeCmdListener(CommandID.DAILY_ACTIVITY,onUseMallExchangeItem);
         }
      }
      
      private static function useBrightElementsBag(param1:uint) : void
      {
         var _loc2_:uint = ItemXMLInfo.getDailyId(param1);
         if(_loc2_ == 0)
         {
            return;
         }
         SocketConnection.addCmdListener(CommandID.DAILY_ACTIVITY,onUseBrightElementsBag);
         SocketConnection.send(CommandID.DAILY_ACTIVITY,_loc2_);
      }
      
      private static function onUseBrightElementsBag(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.DAILY_ACTIVITY,onUseBrightElementsBag);
         var _loc2_:DailyActiveAwardInfo = param1.data as DailyActiveAwardInfo;
         if(_loc2_.dailyActivityId == 382)
         {
            DailyActivityAward.addAward(_loc2_);
         }
      }
      
      private static function usePeachBag(param1:uint) : void
      {
         var _loc2_:uint = ItemXMLInfo.getDailyId(param1);
         if(_loc2_ == 0)
         {
            return;
         }
         SocketConnection.addCmdListener(CommandID.DAILY_ACTIVITY,onUsePeachBag);
         SocketConnection.send(CommandID.DAILY_ACTIVITY,_loc2_);
      }
      
      private static function onUsePeachBag(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.DAILY_ACTIVITY,onUsePeachBag);
         var _loc2_:DailyActiveAwardInfo = param1.data as DailyActiveAwardInfo;
         var _loc3_:uint = uint(_loc2_.type);
         if(_loc3_ == DailyActivityXMLInfo.TYPE_YUANXIAO)
         {
            DailyActivityAward.addAward(_loc2_);
         }
      }
      
      private static function useBless(param1:uint) : void
      {
         var _loc2_:uint = ItemXMLInfo.getDailyId(param1);
         if(_loc2_ == 0)
         {
            return;
         }
         SocketConnection.addCmdListener(CommandID.DAILY_ACTIVITY,onUseBless);
         SocketConnection.send(CommandID.DAILY_ACTIVITY,_loc2_);
      }
      
      private static function onUseBless(param1:SocketEvent) : void
      {
         var _loc2_:DailyActiveAwardInfo = param1.data as DailyActiveAwardInfo;
         var _loc3_:uint = uint(_loc2_.dailyActivityId);
         if(_loc3_ == 217)
         {
            SocketConnection.removeCmdListener(CommandID.DAILY_ACTIVITY,onUseBless);
            DailyActivityAward.addAward(_loc2_);
         }
      }
      
      private static function useExtendsBag(param1:uint) : void
      {
         var _loc2_:uint = ItemXMLInfo.getDailyId(param1);
         if(_loc2_ == 0)
         {
            return;
         }
         var _loc3_:uint = ItemXMLInfo.getUserLevel(param1);
         if(MainManager.actorInfo.lv < _loc3_)
         {
            AlertManager.showSimpleAlarm(CoreLanguageDefine.KEYITEMPROCESS_CHARACTER_COLLECTION[8]);
            return;
         }
         SocketConnection.send(CommandID.DAILY_ACTIVITY,_loc2_);
      }
      
      private static function useAmbassadorAward(param1:uint) : void
      {
         var _loc2_:uint = ItemXMLInfo.getDailyId(param1);
         if(_loc2_ == 0)
         {
            return;
         }
         var _loc3_:uint = ItemXMLInfo.getUserLevel(param1);
         if(MainManager.actorInfo.lv < _loc3_)
         {
            AlertManager.showSimpleAlarm(CoreLanguageDefine.KEYITEMPROCESS_CHARACTER_COLLECTION[9]);
            return;
         }
         SocketConnection.addCmdListener(CommandID.DAILY_ACTIVITY,onAmbassadorUse);
         SocketConnection.send(CommandID.DAILY_ACTIVITY,_loc2_);
      }
      
      private static function onAmbassadorUse(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.DAILY_ACTIVITY,onAmbassadorUse);
         var _loc2_:DailyActiveAwardInfo = param1.data as DailyActiveAwardInfo;
         var _loc3_:uint = uint(_loc2_.type);
         if(_loc3_ == DailyActivityXMLInfo.TYPE_AMBASSADOR_OFF_REWARD)
         {
            DailyActivityAward.addAward(_loc2_);
         }
      }
      
      private static function onQingyaUse(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.DAILY_ACTIVITY,onQingyaUse);
         var _loc2_:DailyActiveAwardInfo = param1.data as DailyActiveAwardInfo;
         var _loc3_:uint = uint(_loc2_.type);
         if(_loc3_ == DailyActivityXMLInfo.TYPE_QINGYA)
         {
            DailyActivityAward.addAward(_loc2_);
         }
      }
      
      private static function showTokenPanel() : void
      {
         ModuleManager.destroy(ClientConfig.getAppModule("BagPanel"));
         ModuleManager.turnModule(ClientConfig.getAppModule("TokenPanel"),CoreLanguageDefine.LOAD_MATTER_COLLECTION[0]);
      }
      
      private static function showSpacePocketPanel(param1:uint) : void
      {
         ModuleManager.destroy(ClientConfig.getAppModule("BagPanel"));
         ModuleManager.turnModule(ClientConfig.getAppModule("SpacePocketUsePanel"),CoreLanguageDefine.LOAD_MATTER_COLLECTION[1],param1);
      }
      
      private static function useExtendsQingya(param1:uint) : void
      {
         var _loc2_:uint = ItemXMLInfo.getDailyId(param1);
         if(_loc2_ == 0)
         {
            return;
         }
         var _loc3_:uint = ItemXMLInfo.getUserLevel(param1);
         if(MainManager.actorInfo.lv < _loc3_)
         {
            AlertManager.showSimpleAlarm(CoreLanguageDefine.KEYITEMPROCESS_CHARACTER_COLLECTION[9]);
            return;
         }
         SocketConnection.addCmdListener(CommandID.DAILY_ACTIVITY,onQingyaUse);
         SocketConnection.send(CommandID.DAILY_ACTIVITY,_loc2_);
      }
      
      private static function isUserEquipNeedToRepair() : Boolean
      {
         var _loc2_:SingleEquipInfo = null;
         var _loc1_:Vector.<SingleEquipInfo> = MainManager.actorInfo.clothes;
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_.duration < ItemXMLInfo.getDuration(_loc2_.itemID) * 50)
            {
               return true;
            }
         }
         return false;
      }
      
      private static function isNewYearPresent(param1:uint) : Boolean
      {
         return param1 == 1700046 || param1 == 1700047;
      }
      
      private static function isMallExchangeItem(param1:uint) : Boolean
      {
         return param1 == 1700049;
      }
      
      private static function isAddSummonExpItem(param1:uint) : Boolean
      {
         return param1 == 1303017 || param1 == 1303018 || param1 == 1303019 || param1 == 1303020 || param1 == 1303021;
      }
      
      private static function useAddSummonExpItem(param1:uint) : void
      {
         SocketConnection.addCmdListener(CommandID.DAILY_ACTIVITY,onAddSummonExp);
         var _loc2_:uint = ItemXMLInfo.getDailyId(param1);
         SocketConnection.send(CommandID.DAILY_ACTIVITY,_loc2_);
      }
      
      private static function onAddSummonExp(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.DAILY_ACTIVITY,onAddSummonExp);
         var _loc2_:DailyActiveAwardInfo = param1.data as DailyActiveAwardInfo;
         var _loc3_:uint = uint(_loc2_.type);
         if(_loc3_ == DailyActivityXMLInfo.TYPE_SUMMONEXP)
         {
            DailyActivityAward.addAward(_loc2_);
         }
      }
      
      private static function userExChangeScore(param1:uint) : void
      {
         var _loc2_:uint = ItemXMLInfo.getScoreExChangeType(param1);
         if(_loc2_ > 0)
         {
            SocketConnection.addCmdListener(CommandID.ITEM_EXCHANGE_SCORE,onItemScoreExChange);
            SocketConnection.send(CommandID.ITEM_EXCHANGE_SCORE,_loc2_,param1,1);
         }
      }
      
      private static function onItemScoreExChange(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.ITEM_EXCHANGE_SCORE,onItemScoreExChange);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:uint = _loc2_.readUnsignedInt();
         var _loc5_:uint = _loc2_.readUnsignedInt();
         var _loc6_:uint = _loc2_.readUnsignedInt();
         var _loc7_:uint = _loc2_.readUnsignedInt();
         var _loc8_:uint = _loc2_.readUnsignedInt();
         MainManager.actorInfo.exp += _loc7_;
         MainManager.actorInfo.coins += _loc8_;
         ItemManager.removeItem(_loc4_,_loc5_);
      }
      
      private static function useActivityExchangeItem(param1:uint) : void
      {
         var _loc2_:uint = ItemXMLInfo.getDailyId(param1);
         if(_loc2_ == 0)
         {
            return;
         }
         SocketConnection.send(CommandID.DAILY_ACTIVITY,_loc2_);
      }
      
      private static function isStoreDecorationExchanger(param1:uint) : Boolean
      {
         return param1 >= 1560000 && param1 <= 1560003;
      }
      
      private static function isSpacePocket(param1:uint) : Boolean
      {
         return param1 == 1700043 || param1 == 1700059 || param1 == 1700057 || param1 == 1700058;
      }
      
      private static function exchangeStoreDecoration(param1:uint) : void
      {
         useActivityExchangeItem(param1);
      }
      
      private static function isCanUseAndShowInfo(param1:KeyInfo) : Boolean
      {
         if(!isItemLevelAvailable(param1))
         {
            TextAlert.show(CoreLanguageDefine.KEYITEMPROCESS_CHARACTER_COLLECTION[6]);
            return false;
         }
         if(ItemManager.getItemCount(param1.dataID) <= 0)
         {
            return false;
         }
         var _loc2_:int = CDManager.itemCD.getCDType(param1.dataID);
         if(_loc2_ == 0 && CDManager.itemCD.hasAddHpCD || _loc2_ == 1 && CDManager.itemCD.hasAddMpCD || _loc2_ == 2 && CDManager.itemCD.hasAddBuffCD)
         {
            TextAlert.show(OUTSTR);
            return false;
         }
         if(CDManager.itemCD.cdContains(param1.dataID))
         {
            TextAlert.show(OUTSTR);
            return false;
         }
         if(isInPvpMap() && !isVirtualPvP() && !isItemPvpAvailable(param1))
         {
            TextAlert.show(CoreLanguageDefine.KEYITEMPROCESS_CHARACTER_COLLECTION[2]);
            return false;
         }
         if(ItemManager.isRepairRobotItem(param1.dataID))
         {
            if(!isUserEquipNeedToRepair())
            {
               TextAlert.show(CoreLanguageDefine.KEYITEMPROCESS_CHARACTER_COLLECTION[1]);
               return false;
            }
         }
         if(ItemXMLInfo.isSubTypeItem(param1.dataID,ItemSubType.ITEM_CHANGE_VIEW))
         {
            if(MainManager.actorInfo.ridedID > 0)
            {
               TextAlert.show(CoreLanguageDefine.KEYITEMPROCESS_CHARACTER_COLLECTION[14]);
               return false;
            }
         }
         return true;
      }
      
      private static function isSpecialUse(param1:KeyInfo) : Boolean
      {
         var _loc2_:uint = 0;
         if(isLegendEquipPot(param1))
         {
            ModuleManager.turnModule(ClientConfig.getAppModule("OpenCansPanel"),"",param1.dataID);
            return true;
         }
         if(isFightTeamExpItem(param1.dataID))
         {
            useFightTeamExpItem(param1.dataID);
            return true;
         }
         if(ItemXMLInfo.isScoreExChangeItem(param1.dataID))
         {
            userExChangeScore(param1.dataID);
            return true;
         }
         if(isNewYearPresent(param1.dataID))
         {
            useActivityExchangeItem(param1.dataID);
            return true;
         }
         if(isStoreDecorationExchanger(param1.dataID))
         {
            exchangeStoreDecoration(param1.dataID);
            return true;
         }
         if(param1.dataID == 1700021)
         {
            ModuleManager.turnModule(ClientConfig.getAppModule("UserNoticeEntryPanel"),"");
            return true;
         }
         if(param1.dataID == 1300322)
         {
            useBrightElementsBag(param1.dataID);
            return true;
         }
         if(param1.dataID == 1300313)
         {
            usePeachBag(param1.dataID);
            return true;
         }
         if(param1.dataID == 1300314)
         {
            useBless(param1.dataID);
            return true;
         }
         if(param1.dataID >= 1700009 && param1.dataID <= 1700039)
         {
            if(param1.dataID != 1700019 && param1.dataID != 1700020)
            {
               useExtendsBag(param1.dataID);
               return true;
            }
         }
         if(param1.dataID >= 1700050 && param1.dataID <= 1700054)
         {
            useAmbassadorAward(param1.dataID);
            return true;
         }
         if(param1.dataID == 1700040 || param1.dataID == 1700041)
         {
            useExtendsBag(param1.dataID);
            return true;
         }
         if(isExpExchangItem(param1.dataID))
         {
            useExpExchangeItem(param1.dataID);
            return true;
         }
         if(param1.dataID == 1700001)
         {
            showTokenPanel();
            return true;
         }
         if(isSpacePocket(param1.dataID))
         {
            showSpacePocketPanel(param1.dataID);
            return true;
         }
         if(param1.dataID == 1703012)
         {
            useExtendsQingya(param1.dataID);
            return true;
         }
         if(isMallExchangeItem(param1.dataID))
         {
            useMallExchangeItem(param1.dataID);
            return true;
         }
         if(isAddSummonExpItem(param1.dataID))
         {
            useAddSummonExpItem(param1.dataID);
            return true;
         }
         if(isSwapExpItem(param1.dataID))
         {
            _loc2_ = ItemXMLInfo.getDailyId(param1.dataID);
            ActivityExchangeCommander.exchange(_loc2_);
            return true;
         }
         if(ItemXMLInfo.getSwapId(param1.dataID) > 0)
         {
            ActivityExchangeCommander.exchange(ItemXMLInfo.getSwapId(param1.dataID));
            return true;
         }
         if(ItemXMLInfo.isCallGodItem(param1.dataID))
         {
            GodManager.instance.callGod(param1.dataID);
            return true;
         }
         return false;
      }
      
      private static function isSwapExpItem(param1:uint) : Boolean
      {
         return param1 == 1300323 || param1 == 1300324 || param1 == 1300325 || param1 == 1300326;
      }
      
      private static function isNeedMedicine(param1:KeyInfo) : Boolean
      {
         var _loc2_:int = int(ItemXMLInfo.getHPRecover(param1.dataID));
         var _loc3_:int = int(ItemXMLInfo.getMPRecover(param1.dataID));
         var _loc4_:int = int(ItemXMLInfo.getHPPerentRecover(param1.dataID));
         var _loc5_:int = int(ItemXMLInfo.getMPPerentRecover(param1.dataID));
         if(_loc2_ > 0 && _loc3_ > 0 || _loc4_ > 0 && _loc5_ > 0)
         {
            if(MainManager.actorModel.getHP() == MainManager.actorModel.getTotalHP() && MainManager.actorModel.getMP() == MainManager.actorModel.getTotalMP())
            {
               TextAlert.show(CoreLanguageDefine.KEYITEMPROCESS_CHARACTER_COLLECTION[3]);
               return false;
            }
         }
         else if(_loc2_ > 0 || _loc4_ > 0)
         {
            if(MainManager.actorModel.getHP() == MainManager.actorModel.getTotalHP())
            {
               TextAlert.show(CoreLanguageDefine.KEYITEMPROCESS_CHARACTER_COLLECTION[4]);
               return false;
            }
         }
         else if(_loc3_ > 0 || _loc5_ > 0)
         {
            if(MainManager.actorModel.getMP() == MainManager.actorModel.getTotalMP())
            {
               TextAlert.show(CoreLanguageDefine.KEYITEMPROCESS_CHARACTER_COLLECTION[5]);
               return false;
            }
         }
         return true;
      }
      
      private static function isCanUseMedic(param1:KeyInfo) : Boolean
      {
         var _loc2_:int = int(param1.dataID);
         if(ItemXMLInfo.isAddHPMedic(_loc2_) && !TollgateXMLInfo.isCanUserAddHp(MainManager.pveTollgateId))
         {
            TextAlert.show("当前关卡无法使用加血道具");
            return false;
         }
         if(ItemXMLInfo.isAddMPMedic(_loc2_) && !TollgateXMLInfo.isCanUserAddMp(MainManager.pveTollgateId))
         {
            TextAlert.show("当前关卡无法使用加MP道具");
            return false;
         }
         return true;
      }
      
      private static function isSummonNeedMedicine(param1:KeyInfo) : Boolean
      {
         var _loc2_:SummonModel = MainManager.actorModel.fightSummonModel;
         if(_loc2_ == null)
         {
            TextAlert.show(CoreLanguageDefine.KEYITEMPROCESS_CHARACTER_COLLECTION[3]);
            return false;
         }
         var _loc3_:int = int(ItemXMLInfo.getHPRecover(param1.dataID));
         var _loc4_:int = int(ItemXMLInfo.getMPRecover(param1.dataID));
         var _loc5_:int = int(ItemXMLInfo.getHPPerentRecover(param1.dataID));
         var _loc6_:int = int(ItemXMLInfo.getMPPerentRecover(param1.dataID));
         if(_loc3_ > 0 && _loc4_ > 0 || _loc5_ > 0 && _loc6_ > 0)
         {
            if(_loc2_.getHP() == _loc2_.getTotalHP() && _loc2_.getMP() == _loc2_.getTotalMP())
            {
               TextAlert.show(CoreLanguageDefine.KEYITEMPROCESS_CHARACTER_COLLECTION[11]);
               return false;
            }
         }
         else if(_loc3_ > 0 || _loc5_ > 0)
         {
            if(_loc2_.getHP() == _loc2_.getTotalHP())
            {
               TextAlert.show(CoreLanguageDefine.KEYITEMPROCESS_CHARACTER_COLLECTION[12]);
               return false;
            }
         }
         else if(_loc4_ > 0 || _loc6_ > 0)
         {
            if(_loc2_.getMP() == _loc2_.getTotalMP())
            {
               TextAlert.show(CoreLanguageDefine.KEYITEMPROCESS_CHARACTER_COLLECTION[13]);
               return false;
            }
         }
         return true;
      }
   }
}

