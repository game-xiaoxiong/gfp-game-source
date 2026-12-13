package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.Constant;
   import com.gfp.core.buff.BuffInfo;
   import com.gfp.core.buff.movie.MovieBuff;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.ComposeXMLInfo;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.config.xml.JewelrySystemXMLInfo;
   import com.gfp.core.config.xml.NewComposeXMLInfo;
   import com.gfp.core.config.xml.SummonXMLInfo;
   import com.gfp.core.events.DonateGfCoin;
   import com.gfp.core.events.ItemLinkEvent;
   import com.gfp.core.events.PickItemEvent;
   import com.gfp.core.events.ResEvent;
   import com.gfp.core.events.StrengthenEvent;
   import com.gfp.core.events.TaskActionEvent;
   import com.gfp.core.events.UserEvent;
   import com.gfp.core.events.UserItemEvent;
   import com.gfp.core.info.EquipAdditionInfo;
   import com.gfp.core.info.ItemFallInfo;
   import com.gfp.core.info.JewelryInfo;
   import com.gfp.core.info.SummonInfo;
   import com.gfp.core.info.TradeItemInfo;
   import com.gfp.core.info.item.EquipListInfo;
   import com.gfp.core.info.item.ItemListInfo;
   import com.gfp.core.info.item.ItemNorInfo;
   import com.gfp.core.info.item.MaterialsListInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.info.item.SingleItemInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.model.AppModel;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.model.ItemDropModel;
   import com.gfp.core.model.SummonModel;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.ui.alert.TextAlert;
   import com.gfp.core.utils.ActivityManagerUtil;
   import com.gfp.core.utils.ArrayUtilGFP;
   import com.gfp.core.utils.ByteArrayUtil;
   import com.gfp.core.utils.EquipPart;
   import com.gfp.core.utils.Logger;
   import com.gfp.core.utils.StrengthenNumUtil;
   import com.gfp.core.utils.strength.StrengthWeaponSubJoinAddUtil;
   import com.greensock.TweenLite;
   import com.greensock.easing.Circ;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   import flash.utils.ByteArray;
   import org.taomee.ds.HashMap;
   import org.taomee.net.SocketEvent;
   import org.taomee.utils.AlignType;
   
   public class ItemManager
   {
      
      private static var _equipCapacity:int;
      
      private static var _itemCapacity:int;
      
      private static var _warCloth:Array;
      
      private static var _buyApp:AppModel;
      
      public static const FLAG_IN_BAG:uint = 0;
      
      public static const FLAG_ON_BODY:uint = 1;
      
      public static const FLAG_ALL:uint = 2;
      
      public static const BUY_TYPE_COIN:uint = 0;
      
      public static const BUY_TYPE_BADGE:uint = 1;
      
      public static const EQUIPCAT_MAX:uint = 11;
      
      public static const EVENT_ITEMREFLASH:String = "itemReflash";
      
      public static const EVENT_EQUIPREFLASH:String = "equipReflash";
      
      public static const EVENT_ITEM_READY:String = "itemReady";
      
      public static const EVENT_EQUIPT_STENGTHEN:String = "equiptStengthen";
      
      public static const EVENT_DONATE_GFCOIN:String = "donateHundredGfcoin";
      
      public static const BUY_MUILTY:String = "buyMuilty";
      
      public static const GF_CHANGE:String = "gf_change";
      
      public static const ATTACH_MAGIC_WEAPON:String = "attach_magic_weapon";
      
      public static const ENABLED_MAGIC_WEAPON:String = "enabled_magic_weapon";
      
      private static var _equipList:Array = new Array();
      
      private static var _itemList:Array = new Array();
      
      private static var _materialsList:Array = new Array();
      
      private static var _dropList:HashMap = new HashMap();
      
      public static const BAT_ITEM:Object = {
         1700151:true,
         2740066:true,
         2740067:true,
         2740068:true,
         2740069:true,
         2740070:true,
         2740071:true,
         2740072:true,
         2740073:true,
         2740074:true,
         2740075:true
      };
      
      private static var _dispatcher:EventDispatcher = new EventDispatcher();
      
      private static const RECORED_ATTACH_MAGIC_WEAPON:Array = [12425,12426,12427,12428,12429,12430];
      
      private static const RECORED_ENABLED_MAGIC_WEAPON_ID:int = 12431;
      
      public function ItemManager()
      {
         super();
      }
      
      public static function get materialsList() : Array
      {
         return _materialsList;
      }
      
      public static function listItem(param1:uint = 100001, param2:uint = 101001, param3:uint = 2) : void
      {
      }
      
      public static function showBuyPanel(param1:uint) : void
      {
         if(!_buyApp)
         {
            _buyApp = new AppModel(ClientConfig.getAppModule("BuyItemTipPanel"),CoreLanguageDefine.LOAD_MATTER_COLLECTION[2]);
            _buyApp.setup();
         }
         _buyApp.init(param1);
         _buyApp.show();
      }
      
      public static function desBuyPanel() : void
      {
         if(_buyApp)
         {
            _buyApp.destroy();
            _buyApp = null;
         }
      }
      
      private static function showCapacityUnavailableAlarm() : void
      {
         AlertManager.showSimpleAlarm(CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[0]);
      }
      
      public static function buyItem(param1:uint, param2:Boolean = true, param3:uint = 1, param4:uint = 99999) : void
      {
         var price:uint;
         var name:String;
         var str:String;
         var id:uint = param1;
         var isTip:Boolean = param2;
         var count:uint = param3;
         var shop:uint = param4;
         if(isAvailableForItem(id) == false)
         {
            showCapacityUnavailableAlarm();
            return;
         }
         if(!isTip)
         {
            SocketConnection.send(CommandID.BAG_BUYITEM,shop,id,count);
            return;
         }
         price = ItemXMLInfo.getPrice(id);
         name = ItemXMLInfo.getName(id);
         str = "";
         if(count > 1)
         {
            str += count + "个";
         }
         if(price > 0)
         {
            str += "<font color=\'#ff0000\'>" + name + CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[1] + price * count + CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[2] + CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[3] + MainManager.actorInfo.coins + CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[4];
         }
         else
         {
            str += "<font color=\'#ff0000\'>" + name + CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[5];
         }
         AlertManager.showSimpleItemAlert(str,ClientConfig.getItemIcon(id),function():void
         {
            SocketConnection.send(CommandID.BAG_BUYITEM,shop,id,count);
         });
      }
      
      public static function buyEquip(param1:Array, param2:Boolean = true, param3:uint = 1, param4:uint = 0, param5:uint = 99999) : void
      {
         var cash:int;
         var i:int;
         var alertStr:String;
         var applyFun:Function;
         var cancelFun:Function;
         var len:int = 0;
         var itemID:uint = 0;
         var j:int = 0;
         var arr:Array = param1;
         var isTip:Boolean = param2;
         var count:uint = param3;
         var type:uint = param4;
         var shopID:uint = param5;
         if(getEquipAvailableCapacity() < arr.length)
         {
            showCapacityUnavailableAlarm();
            return;
         }
         cash = 0;
         len = int(arr.length);
         i = 0;
         while(i < len)
         {
            if(type == BUY_TYPE_COIN)
            {
               cash += ItemXMLInfo.getPrice(SingleEquipInfo(arr[i]).itemID);
            }
            else if(type == BUY_TYPE_BADGE)
            {
               cash += ItemXMLInfo.getExploitValue(SingleEquipInfo(arr[i]).itemID);
            }
            i++;
         }
         alertStr = "";
         applyFun = function():void
         {
            var _loc1_:ByteArray = new ByteArray();
            _loc1_.writeByte(type);
            _loc1_.writeUnsignedInt(len);
            var _loc2_:int = 0;
            while(_loc2_ < len)
            {
               _loc1_.writeUnsignedInt(SingleEquipInfo(arr[_loc2_]).itemID);
               _loc2_++;
            }
            SocketConnection.send(CommandID.BAG_BUYEQUIP,shopID,_loc1_);
            LayerManager.openMouseEvent();
         };
         cancelFun = function():void
         {
            LayerManager.openMouseEvent();
         };
         if(len == 1)
         {
            itemID = SingleEquipInfo(arr[0]).itemID;
            if(type == BUY_TYPE_COIN)
            {
               alertStr = "<font color=\'#ff0000\'>" + ItemXMLInfo.getName(itemID) + CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[6] + cash.toString() + CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[7] + MainManager.actorInfo.coins.toString() + CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[8];
            }
            AlertManager.showSimpleItemAlert(alertStr,ClientConfig.getItemIcon(itemID),applyFun,cancelFun);
         }
         else
         {
            alertStr = "<font color=\'#ff0000\'>";
            j = 0;
            while(j < len)
            {
               if(j < len - 1)
               {
                  alertStr += ItemXMLInfo.getName(SingleEquipInfo(arr[j]).itemID) + ",";
               }
               else
               {
                  alertStr += ItemXMLInfo.getName(SingleEquipInfo(arr[j]).itemID) + "\n";
               }
               j++;
            }
            if(type == BUY_TYPE_COIN)
            {
               alertStr += CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[11] + cash.toString() + CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[7] + MainManager.actorInfo.coins.toString() + CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[8];
            }
            AlertManager.showSimpleAlert(alertStr,applyFun,cancelFun);
         }
         LayerManager.closeMouseEvent();
      }
      
      public static function setup() : void
      {
         requestItemList();
         requestEquipList();
         requestMaterialsList();
         SocketConnection.addCmdListener(CommandID.ATTACH_MAGIC_WEAPON,responseMagicAttach);
         SocketConnection.addCmdListener(CommandID.ENABLED_MAGIC_WEAPON,responseEnabledMagicAttach);
         SocketConnection.addCmdListener(CommandID.EQUIP_SYNC,equipChangeHandler);
      }
      
      public static function addListener(param1:String, param2:Function) : void
      {
         _dispatcher.addEventListener(param1,param2);
      }
      
      public static function removeListener(param1:String, param2:Function) : void
      {
         _dispatcher.removeEventListener(param1,param2);
      }
      
      public static function get dispatcher() : EventDispatcher
      {
         return _dispatcher;
      }
      
      public static function requestItemList() : void
      {
         SocketConnection.addCmdListener(CommandID.BAG_GETITEM,onGetItems);
         SocketConnection.send(CommandID.BAG_GETITEM);
      }
      
      public static function addItem(param1:uint, param2:uint) : void
      {
         if(ItemXMLInfo.isStrengthenMaterial(param1))
         {
            addItemPrv(param1,param2,_materialsList);
         }
         else
         {
            addItemPrv(param1,param2,_itemList);
         }
      }
      
      private static function addItemPrv(param1:uint, param2:uint, param3:Array) : void
      {
         var _loc7_:SingleItemInfo = null;
         if(param1 == 1)
         {
            MainManager.actorInfo.coins += param2;
            _dispatcher.dispatchEvent(new UserItemEvent(UserItemEvent.ITEM_ADD,[param1,param2]));
            return;
         }
         var _loc4_:int = int(param3.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc7_ = param3[_loc5_] as SingleItemInfo;
            if(_loc7_.itemID == param1)
            {
               _loc7_.itemNum += param2;
               TasksManager.dispatchActionEvent(TaskActionEvent.TASK_COLLECT,param1.toString());
               _dispatcher.dispatchEvent(new Event(EVENT_ITEMREFLASH));
               _dispatcher.dispatchEvent(new UserItemEvent(UserItemEvent.ITEM_ADD,[param1,param2]));
               SightManager.refreshTaskSign();
               return;
            }
            _loc5_++;
         }
         var _loc6_:SingleItemInfo = new SingleItemInfo();
         _loc6_.itemID = param1;
         _loc6_.itemNum = param2;
         param3.push(_loc6_);
         sortItem();
         TasksManager.dispatchActionEvent(TaskActionEvent.TASK_COLLECT,param1.toString());
         _dispatcher.dispatchEvent(new Event(EVENT_ITEMREFLASH));
         _dispatcher.dispatchEvent(new UserItemEvent(UserItemEvent.SORT_ITEM_GET,ItemXMLInfo.getCatID(param1)));
         _dispatcher.dispatchEvent(new UserItemEvent(UserItemEvent.ITEM_ADD,[param1,param2]));
         SightManager.refreshTaskSign();
      }
      
      private static function sortItem() : void
      {
         _itemList.sortOn("itemID");
      }
      
      public static function removeItem(param1:uint, param2:uint) : void
      {
         if(ItemXMLInfo.isStrengthenMaterial(param1))
         {
            removeItemPrv(param1,param2,_materialsList);
         }
         else
         {
            removeItemPrv(param1,param2,_itemList);
         }
      }
      
      private static function removeItemPrv(param1:uint, param2:uint, param3:Array) : void
      {
         var _loc6_:SingleItemInfo = null;
         if(param1 == 1)
         {
            MainManager.actorInfo.coins -= param2;
            _dispatcher.dispatchEvent(new UserItemEvent(UserItemEvent.ITEM_REMOVE,[param1,param2]));
            return;
         }
         var _loc4_:int = int(param3.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = param3[_loc5_] as SingleItemInfo;
            if(_loc6_.itemID == param1)
            {
               _loc6_.itemNum -= param2;
               if(_loc6_.itemNum <= 0)
               {
                  param3.splice(_loc5_,1);
               }
               _dispatcher.dispatchEvent(new Event(EVENT_ITEMREFLASH));
               _dispatcher.dispatchEvent(new UserItemEvent(UserItemEvent.ITEM_REMOVE,[param1,param2]));
               SightManager.refreshTaskSign();
               return;
            }
            _loc5_++;
         }
         Logger.error(null,CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[12] + " itemiD:" + param1);
      }
      
      public static function destroyItem(param1:uint, param2:Boolean, param3:uint) : void
      {
         var alertStr:String;
         var applyFun:Function;
         var itemID:uint = param1;
         var isTip:Boolean = param2;
         var count:uint = param3;
         if([1400229,1400230,1400231,1400232].indexOf(itemID) != -1)
         {
            AlertManager.showSimpleAlarm("小侠士，陆半仙的礼品不可以丢弃哦！");
            return;
         }
         alertStr = CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[13] + ItemXMLInfo.getName(itemID) + CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[14];
         applyFun = function():void
         {
            SocketConnection.addCmdListener(CommandID.BAG_DESTROYITEM,onItemDestroy);
            SocketConnection.send(CommandID.BAG_DESTROYITEM,itemID,count);
         };
         if(isTip)
         {
            AlertManager.showSimpleItemTipAlert(alertStr,ClientConfig.getItemIcon(itemID),applyFun);
         }
         else
         {
            applyFun();
         }
      }
      
      private static function onItemDestroy(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.BAG_DESTROYITEM,onItemDestroy);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:uint = _loc2_.readUnsignedInt();
         removeItem(_loc3_,_loc4_);
         UserManager.dispatchEvent(new UserEvent(UserEvent.DELETE_ITEM,{
            "id":_loc3_,
            "num":_loc4_
         }));
      }
      
      public static function destroyEquip(param1:SingleEquipInfo, param2:Boolean, param3:uint) : void
      {
         var equipInfo:SingleEquipInfo = param1;
         var isTip:Boolean = param2;
         var uniqueID:uint = param3;
         var alertStr:String = CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[15] + ItemXMLInfo.getName(equipInfo.itemID) + CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[14];
         var applyFun:Function = function():void
         {
            SocketConnection.addCmdListener(CommandID.BAG_DESTROYEQUIP,onEquipDestroy);
            SocketConnection.send(CommandID.BAG_DESTROYEQUIP,equipInfo.itemID,uniqueID);
         };
         if(isTip)
         {
            AlertManager.showSimpleEquipTipAlert(alertStr,equipInfo,applyFun);
         }
         else
         {
            applyFun();
         }
      }
      
      private static function onEquipDestroy(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:uint = _loc2_.readUnsignedInt();
         removeEquipByuniqueId(_loc4_);
      }
      
      private static function onGetItems(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.BAG_GETITEM,onGetItems);
         var _loc2_:ItemListInfo = param1.data as ItemListInfo;
         _itemCapacity = _loc2_.capacity;
         _itemList = _loc2_.list;
         TasksManager.dispatchActionEvent(TaskActionEvent.TASK_COLLECT,"");
         _dispatcher.dispatchEvent(new Event(EVENT_ITEM_READY));
      }
      
      public static function updateEquipDurability() : void
      {
         SocketConnection.addCmdListener(CommandID.BAG_QUESTDURATION,onUpdateEquipDurability);
         SocketConnection.send(CommandID.BAG_QUESTDURATION);
      }
      
      private static function onUpdateEquipDurability(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.BAG_QUESTDURATION,onUpdateEquipDurability);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:Vector.<SingleEquipInfo> = MainManager.actorInfo.clothes.concat(MainManager.actorInfo.fashionClothes);
         updateCloths(_loc3_,_loc2_);
         var _loc4_:SummonInfo = SummonManager.getActorSummonInfo().currentSummonInfo;
         if((Boolean(_loc4_)) && Boolean(_loc4_.equips))
         {
            updateCloths(_loc4_.equips,_loc2_);
         }
      }
      
      private static function updateCloths(param1:Vector.<SingleEquipInfo>, param2:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:SingleEquipInfo = null;
         var _loc8_:SingleEquipInfo = null;
         var _loc3_:int = int(param2.readUnsignedInt());
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = int(param2.readUnsignedInt());
            _loc6_ = int(param2.readUnsignedInt());
            for each(_loc7_ in _equipList)
            {
               if(_loc7_.leftTime == _loc5_)
               {
                  _loc7_.duration = _loc6_;
                  break;
               }
            }
            for each(_loc8_ in param1)
            {
               if(_loc8_.leftTime == _loc5_)
               {
                  _loc8_.duration = _loc6_;
               }
            }
            _loc4_++;
         }
      }
      
      public static function useMedicineItem(param1:uint) : void
      {
         SocketConnection.addCmdListener(CommandID.BAG_USEMEDICINE,onMedicineUse);
         SocketConnection.send(CommandID.BAG_USEMEDICINE,param1);
      }
      
      public static function useItem(param1:uint) : void
      {
         var summonModel:SummonModel = null;
         var itemID:uint = param1;
         if(isSkillPointResetItem(itemID))
         {
            SocketConnection.addCmdListener(CommandID.BAG_USEMEDICINE,onMedicineUse);
            SocketConnection.send(CommandID.BAG_USEMEDICINE,itemID);
         }
         else if(isBombPeach(itemID))
         {
            SocketConnection.addCmdListener(CommandID.BAG_USEMEDICINE,onMedicineUse);
            SocketConnection.send(CommandID.BAG_USEMEDICINE,itemID);
         }
         else if(isExpDoubleItem(itemID))
         {
            SocketConnection.addCmdListener(CommandID.BAG_USEMEDICINE,onMedicineUse);
            SocketConnection.send(CommandID.BAG_USEMEDICINE,itemID);
         }
         else if(isRepairRobotItem(itemID))
         {
            SocketConnection.addCmdListener(CommandID.BAG_USEMEDICINE,onMedicineUse);
            SocketConnection.send(CommandID.BAG_USEMEDICINE,itemID);
         }
         else if(ItemXMLInfo.getCatID(itemID) == ItemXMLInfo.SKILLBOOK_CAT)
         {
            if(ItemXMLInfo.getSkillRole(itemID) == MainManager.roleType)
            {
               SocketConnection.addCmdListener(CommandID.BAG_USESKILLBOOK,onSkillBookUse);
               SocketConnection.send(CommandID.BAG_USESKILLBOOK,itemID);
            }
         }
         else if(ItemXMLInfo.getCatID(itemID) == ItemXMLInfo.SUMMON_FOOD)
         {
            summonModel = MainManager.actorModel.fightSummonModel;
            if(summonModel)
            {
               SocketConnection.addCmdListener(CommandID.BAG_USEMEDICINE,onMedicineUse);
               SocketConnection.send(CommandID.BAG_USEMEDICINE,itemID);
            }
         }
         else if(ItemXMLInfo.getCatID(itemID) == ItemXMLInfo.MEDICINE_CAT)
         {
            if(itemID == 1303027)
            {
               if(MapManager.currentMap.info.mapType == MapType.TRADE)
               {
                  ModuleManager.turnAppModule("BigWanBoHaoJiaoSendPanel");
               }
               else
               {
                  AlertManager.showSimpleAlarm("小侠士，该物品必须在交易地图使用。");
               }
               return;
            }
            if(itemID == 1303031 || itemID == 1301212)
            {
               ModuleManager.turnAppModule("WorldLaBaSendPanel");
               return;
            }
            SocketConnection.addCmdListener(CommandID.BAG_USEMEDICINE,onMedicineUse);
            SocketConnection.send(CommandID.BAG_USEMEDICINE,itemID);
         }
         else if(isCatchSummonItem(itemID))
         {
            SummonManager.catchSummmon(itemID);
         }
         else if(isCatchGhostItem(itemID) || itemID == 2740088)
         {
            _dispatcher.dispatchEvent(new UserItemEvent(UserItemEvent.USE_ACTIVITY_ITEM,{"itemID":itemID}));
         }
         else if(itemID == 1581007)
         {
            if(ActivityExchangeTimesManager.getTimes(2621) >= 5)
            {
               AlertManager.showSimpleAlarm("小侠士，你今天已经使用过5次无字天书了，请明天再来吧！");
               return;
            }
            ModuleManager.closeAllModule();
            ActivityManagerUtil.getManagerInstance("EscortManager").selectEscortType(2621,5);
         }
         else if(itemID == 1581006)
         {
            activeNineTurn(itemID);
         }
         else if(ItemXMLInfo.ITEM_TURN_BACKS.indexOf(itemID) != -1)
         {
            if(!MainManager.actorInfo.isTurnBack)
            {
               AlertManager.showSimpleAlarm("小侠士，你还没有转生过，转生一次后才能使用！");
               return;
            }
            if(MainManager.actorInfo.clothes.length > 0 || MainManager.actorInfo.fashionClothes.length > 0)
            {
               AlertManager.showSimpleAlarm("请小侠士先脱下装备和时装吧!");
               return;
            }
            AlertManager.showSimpleAlert("你确定要选择其他职业吗？现有的装备将无法使用，技能也将恢复成1级?",function():void
            {
               ModuleManager.closeAllModule();
               ModuleManager.turnAppModule("TurnBackRePanel","正在加载...",{"item":itemID});
            });
         }
         else
         {
            if(itemID == 2740798)
            {
               SocketConnection.send(CommandID.ZHENG_GU_CMD,MainManager.actorInfo.userID);
               ModuleManager.closeAllModule();
               return;
            }
            if(itemID == 1700588)
            {
               if(MainManager.actorInfo.secondTurnBackType == 0)
               {
                  AlertManager.showSimpleAlarm("只有二转的小侠士才能使用哦！");
               }
               else
               {
                  AlertManager.showSimpleAlert("小侠士，你确定要使用<font color=\'#FF0000\'>仙职转换单</font>转职成为<font color=\'#FF0000\'>" + Constant.SECOND_TURNBACK_ROLE_NAME[MainManager.roleType - 1][MainManager.actorInfo.secondTurnBackType == 1 ? 1 : 0] + "</font>吗？",function():void
                  {
                     ActivityExchangeCommander.exchange(13135);
                  });
               }
               return;
            }
            SocketConnection.addCmdListener(CommandID.BAG_USEMEDICINE,onMedicineUse);
            SocketConnection.send(CommandID.BAG_USEMEDICINE,itemID);
         }
      }
      
      private static function activeNineTurn(param1:int) : void
      {
         if(!TasksManager.isAccepted(5015) && TasksManager.getTaskCount() > TasksManager.MAX_TASK_ACCEPT_NUM - 2)
         {
            AlertManager.showSimpleAlarm("小侠士，当前所接任务已满，无法开启九转天机。");
         }
         else
         {
            _dispatcher.dispatchEvent(new UserItemEvent(UserItemEvent.USE_ACTIVITY_ITEM,{"itemID":param1}));
         }
      }
      
      public static function get itemList() : Array
      {
         return _itemList;
      }
      
      public static function getItemAvailableCapacity() : int
      {
         return _itemCapacity - _itemList.length;
      }
      
      public static function isAvailableForItem(param1:int) : Boolean
      {
         return getItemAvailableCapacity() > 0 || getItemCount(param1) > 0;
      }
      
      public static function get itemCapacity() : int
      {
         return _itemCapacity;
      }
      
      private static function onSkillBookUse(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.BAG_USESKILLBOOK,onSkillBookUse);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         removeItem(_loc3_,1);
         var _loc4_:uint = _loc2_.readUnsignedInt();
         MainManager.actorInfo.skillPoint = _loc4_;
         TasksManager.dispatchActionEvent(TaskActionEvent.TASK_ITEMUSE,_loc3_.toString());
         _dispatcher.dispatchEvent(new ResEvent(ResEvent.USE_SKILLBOOK,_loc3_));
      }
      
      private static function onMedicineUse(param1:SocketEvent) : void
      {
         var _loc5_:BuffInfo = null;
         SocketConnection.removeCmdListener(CommandID.BAG_USEMEDICINE,onMedicineUse);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         removeItem(_loc3_,1);
         if(_loc3_ == 1300428)
         {
            ActivityExchangeTimesManager.updataTimesByOnce(2687);
         }
         var _loc4_:uint = ItemXMLInfo.getUsedEffect(_loc3_);
         if(_loc4_ != 0)
         {
            _loc5_ = new BuffInfo();
            _loc5_.id = _loc4_;
            if(isRepairRobotItem(_loc3_))
            {
               _loc5_.duration = 2830;
            }
            else
            {
               _loc5_.duration = 1600;
            }
            _loc5_.layer = 999;
            _loc5_.align = AlignType.BOTTOM_CENTER;
            MainManager.actorModel.execBuff(new MovieBuff(_loc5_,false));
         }
         if(isExpDoubleItem(_loc3_))
         {
            switch(_loc3_)
            {
               case 1703002:
                  TextAlert.show(CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[16]);
                  break;
               case 1700019:
                  TextAlert.show(CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[17]);
                  break;
               case 1700020:
                  TextAlert.show(CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[18]);
                  break;
               case 1703004:
                  TextAlert.show(CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[19]);
                  break;
               case 1700904:
                  TextAlert.show(CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[19]);
                  break;
               case 1700906:
                  TextAlert.show(CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[20]);
                  break;
               case 1703005:
                  TextAlert.show(CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[21]);
                  break;
               case 1703006:
                  TextAlert.show(CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[22]);
                  break;
               case 1703008:
               case 1703009:
                  TextAlert.show(CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[27]);
                  break;
               case 1703010:
               case 1703013:
                  TextAlert.show(CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[28]);
                  break;
               case 1703011:
               case 1703014:
                  TextAlert.show(CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[29]);
                  break;
               case 1702508:
                  TextAlert.show(CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[30]);
            }
         }
         if(isRepairRobotItem(_loc3_))
         {
            repairSuccess();
         }
         if(isSkillPointResetItem(_loc3_))
         {
            SkillManager.resetSkill();
         }
         _dispatcher.dispatchEvent(new UserItemEvent(UserItemEvent.USE_MEDICINE,_loc3_));
         TasksManager.dispatchActionEvent(TaskActionEvent.TASK_ITEMUSE,_loc3_.toString());
      }
      
      private static function onFeedSummon(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.SUMMON_FEED,onFeedSummon);
         var _loc2_:ByteArray = ByteArrayUtil.clone(param1.data as ByteArray);
         var _loc3_:uint = _loc2_.readUnsignedInt();
         ItemManager.removeItem(_loc3_,1);
      }
      
      public static function getItemCount(param1:uint) : uint
      {
         var _loc2_:uint = 0;
         if(param1 == 1)
         {
            return MainManager.actorInfo.coins;
         }
         if(ItemXMLInfo.isEquipt(param1))
         {
            _loc2_ = uint(getEquipCount(param1));
         }
         else if(ItemXMLInfo.isStrengthenMaterial(param1))
         {
            _loc2_ = getItemCountPrv(param1,_materialsList);
         }
         else
         {
            _loc2_ = getItemCountPrv(param1,_itemList);
         }
         return _loc2_;
      }
      
      public static function getRonglianItemCount(param1:uint) : uint
      {
         var _loc3_:uint = 0;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc2_:HashMap = new HashMap();
         _loc2_.add(1500973,[2741246]);
         _loc2_.add(1500974,[2741247]);
         _loc2_.add(1500975,[2741248]);
         _loc2_.add(1500976,[2741249]);
         _loc2_.add(1500566,[2741250]);
         _loc2_.add(1500978,[2741251]);
         _loc2_.add(1500579,[2741252]);
         _loc2_.add(1500637,[2741253]);
         _loc2_.add(1700579,[2741254,2741190]);
         if(_loc2_.getValue(param1) != null)
         {
            _loc3_ = getItemCount(param1);
            _loc4_ = _loc2_.getValue(param1);
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc3_ += getItemCount(_loc4_[_loc5_]);
               _loc5_++;
            }
         }
         else
         {
            _loc3_ = getItemCount(param1);
         }
         return _loc3_;
      }
      
      private static function getItemCountPrv(param1:uint, param2:Array) : uint
      {
         var _loc5_:SingleItemInfo = null;
         var _loc3_:int = int(param2.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = param2[_loc4_] as SingleItemInfo;
            if(_loc5_.itemID == param1)
            {
               return _loc5_.itemNum;
            }
            _loc4_++;
         }
         return 0;
      }
      
      public static function getItemsByCatID(param1:uint) : Array
      {
         var _loc5_:SingleItemInfo = null;
         var _loc2_:Array = new Array();
         var _loc3_:int = int(_itemList.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _itemList[_loc4_] as SingleItemInfo;
            if(ItemXMLInfo.getCatID(_loc5_.itemID) == param1)
            {
               _loc2_.push(_loc5_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public static function getItemsBySubType(param1:int) : Array
      {
         var _loc5_:SingleItemInfo = null;
         var _loc2_:Array = new Array();
         var _loc3_:int = int(_itemList.length);
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _itemList[_loc4_] as SingleItemInfo;
            if(ItemXMLInfo.isSubTypeItem(_loc5_.itemID,param1) && _loc5_.itemNum > 0)
            {
               _loc2_.push(_loc5_);
            }
            _loc4_++;
         }
         _loc3_ = int(_materialsList.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _materialsList[_loc4_] as SingleItemInfo;
            if(ItemXMLInfo.isSubTypeItem(_loc5_.itemID,param1) && _loc5_.itemNum > 0)
            {
               _loc2_.push(_loc5_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public static function requestEquipList() : void
      {
         SocketConnection.addCmdListener(CommandID.BAG_GETEQUIP,onGetEquips);
         SocketConnection.send(CommandID.BAG_GETEQUIP);
      }
      
      public static function addEquip(param1:SingleEquipInfo, param2:Boolean = true) : void
      {
         if(hasEquipWithSameUId(param1))
         {
            return;
         }
         _addEquip(param1,param2);
         _dispatcher.dispatchEvent(new Event(EVENT_EQUIPREFLASH));
      }
      
      private static function hasEquipWithSameUId(param1:SingleEquipInfo) : Boolean
      {
         var _loc2_:SingleEquipInfo = null;
         for each(_loc2_ in _equipList)
         {
            if(_loc2_.leftTime == param1.leftTime)
            {
               return true;
            }
         }
         return false;
      }
      
      public static function addEquips(param1:Array) : void
      {
         var _loc4_:SingleEquipInfo = null;
         var _loc2_:int = int(param1.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = param1[_loc3_] as SingleEquipInfo;
            _addEquip(_loc4_);
            _loc3_++;
         }
         _dispatcher.dispatchEvent(new Event(EVENT_EQUIPREFLASH));
      }
      
      private static function _addEquip(param1:SingleEquipInfo, param2:Boolean = true) : void
      {
         if(!ItemXMLInfo.isRideEquip(param1.itemID))
         {
            if(param1.part == 0)
            {
               param1.part = ItemXMLInfo.getEquipPart(param1.itemID);
            }
            _equipList.push(param1);
            TasksManager.dispatchActionEvent(TaskActionEvent.TASK_EQUIPCOLLECT,param1.itemID.toString());
         }
         if(param2)
         {
            _dispatcher.dispatchEvent(new UserItemEvent(UserItemEvent.EQUIP_ADD,param1));
         }
      }
      
      public static function removeEquip(param1:SingleEquipInfo) : void
      {
         removeEquipByuniqueId(param1.leftTime);
      }
      
      public static function removeEquipByIdOnce(param1:uint) : void
      {
         var _loc4_:SingleEquipInfo = null;
         var _loc2_:int = int(_equipList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _equipList[_loc3_] as SingleEquipInfo;
            if(_loc4_.itemID == param1)
            {
               _equipList.splice(_loc3_,1);
               _dispatcher.dispatchEvent(new Event(EVENT_EQUIPREFLASH));
               return;
            }
            _loc3_++;
         }
         Logger.error(null,CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[23] + "itemid:" + param1);
      }
      
      public static function removeEquipByuniqueId(param1:uint) : void
      {
         var _loc4_:SingleEquipInfo = null;
         var _loc2_:int = int(_equipList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _equipList[_loc3_] as SingleEquipInfo;
            if(_loc4_.leftTime == param1)
            {
               _equipList.splice(_loc3_,1);
               _dispatcher.dispatchEvent(new Event(EVENT_EQUIPREFLASH));
               return;
            }
            _loc3_++;
         }
      }
      
      private static function onGetEquips(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.BAG_GETEQUIP,onGetEquips);
         var _loc2_:EquipListInfo = param1.data as EquipListInfo;
         _equipList = _loc2_.list;
         _equipCapacity = _loc2_.capacity;
         updateActorClothes();
      }
      
      public static function updateActorClothes() : void
      {
         var _loc3_:SingleEquipInfo = null;
         var _loc4_:int = 0;
         var _loc5_:SingleEquipInfo = null;
         var _loc1_:Vector.<SingleEquipInfo> = MainManager.actorInfo.clothes;
         var _loc2_:Array = ItemManager.equipList;
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc1_.length)
            {
               _loc5_ = _loc1_[_loc4_];
               if(_loc3_.leftTime == _loc5_.leftTime)
               {
                  _loc1_[_loc4_] = _loc3_;
               }
               _loc4_++;
            }
         }
      }
      
      public static function hasEquip(param1:uint) : Boolean
      {
         var _loc2_:int = int(_equipList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(SingleEquipInfo(_equipList[_loc3_]).itemID == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public static function get equipList() : Array
      {
         return getPropertyEquipList();
      }
      
      public static function getPropertyEquipList() : Array
      {
         var equipArr:Array = _equipList.filter(function(param1:SingleEquipInfo, param2:int, param3:Array):Boolean
         {
            if(param1.part >= EquipPart.HEAD && param1.part <= EquipPart.RIDE)
            {
               return true;
            }
            return false;
         });
         return equipArr;
      }
      
      public static function getFashionEquipList() : Array
      {
         var equipArr:Array = _equipList.filter(function(param1:SingleEquipInfo, param2:int, param3:Array):Boolean
         {
            if(param1.part >= EquipPart.FASHION_HEAD && param1.part <= EquipPart.FASHION_BACKGROUND)
            {
               return true;
            }
            return false;
         });
         return equipArr;
      }
      
      public static function get equipInBagList() : Array
      {
         var _loc1_:Array = [];
         var _loc2_:Vector.<SingleEquipInfo> = MainManager.actorInfo.clothes;
         var _loc3_:int = 0;
         while(_loc3_ < equipList.length)
         {
            if(!isWearedEquip(equipList[_loc3_]))
            {
               _loc1_.push(equipList[_loc3_]);
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public static function getMaxPowerEquipByType(param1:int) : SingleEquipInfo
      {
         var _loc2_:SingleEquipInfo = null;
         var _loc4_:SingleEquipInfo = null;
         var _loc3_:Array = getCanWearEquipInBagList();
         for each(_loc4_ in _loc3_)
         {
            if(_loc4_.part == param1)
            {
               if(_loc2_ == null)
               {
                  _loc2_ = _loc4_;
               }
               else if(_loc2_.level < _loc4_.level)
               {
                  _loc2_ = _loc4_;
               }
               else if(_loc2_.level == _loc4_.level && _loc2_.qualityLevel < _loc4_.qualityLevel)
               {
                  _loc2_ = _loc4_;
               }
            }
         }
         return _loc2_;
      }
      
      public static function getCanWearEquipInBagList() : Array
      {
         var _loc3_:SingleEquipInfo = null;
         var _loc4_:int = 0;
         var _loc1_:Array = [];
         var _loc2_:Array = equipInBagList;
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = int(ItemXMLInfo.getEquipRole(_loc3_.itemID));
            if(MainManager.actorInfo.roleType == _loc4_)
            {
               if(_loc3_.level <= MainManager.actorInfo.lv)
               {
                  _loc1_.push(_loc3_);
               }
            }
         }
         return _loc1_;
      }
      
      public static function isWearedEquip(param1:SingleEquipInfo) : Boolean
      {
         return isWearedEquipByUniqueID(param1.leftTime);
      }
      
      public static function isWearedEquipByUniqueID(param1:int) : Boolean
      {
         var _loc3_:SingleEquipInfo = null;
         var _loc2_:Vector.<SingleEquipInfo> = MainManager.actorInfo.clothes;
         for each(_loc3_ in _loc2_)
         {
            if(param1 == _loc3_.leftTime)
            {
               return true;
            }
         }
         return false;
      }
      
      public static function getWeaponList() : Array
      {
         var equips:Array = equipList.concat();
         return equips.filter(function(param1:SingleEquipInfo, param2:int, param3:Array):Boolean
         {
            if(ItemXMLInfo.getEquipPart(param1.itemID) == EquipPart.WEAPON)
            {
               return true;
            }
            return false;
         });
      }
      
      public static function getStrengthAbleEquips() : Array
      {
         var _loc3_:SingleEquipInfo = null;
         var _loc4_:uint = 0;
         var _loc1_:Array = [];
         var _loc2_:Array = equipInBagList;
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = _loc3_.itemID % 100000;
            if(ItemXMLInfo.getCatID(_loc3_.itemID) != 40)
            {
               if(!(_loc3_.endTimeInSecond > 0 || _loc4_ >= 930 && _loc4_ <= 936))
               {
                  if(_loc3_.part != EquipPart.NECKLACK && _loc3_.part != EquipPart.RING && _loc3_.part != EquipPart.DECORA && _loc3_.part != EquipPart.RIDE)
                  {
                     _loc1_.push(_loc3_);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      public static function getStrengthEquips() : Array
      {
         var _loc3_:SingleEquipInfo = null;
         var _loc1_:Array = [];
         var _loc2_:Array = equipInBagList;
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_.strengthenLV > 0)
            {
               _loc1_.push(_loc3_);
            }
         }
         return _loc1_;
      }
      
      public static function getExchangeEquips() : Array
      {
         var _loc3_:SingleEquipInfo = null;
         var _loc1_:Array = [];
         var _loc2_:Array = equipInBagList;
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_.part != EquipPart.NECKLACK && _loc3_.part != EquipPart.RING && _loc3_.part != EquipPart.DECORA && _loc3_.part != EquipPart.RIDE)
            {
               if(_loc3_.level >= 30 && _loc3_.level <= 60)
               {
                  _loc1_.push(_loc3_);
               }
            }
         }
         return _loc1_;
      }
      
      public static function getEquipByleftTime(param1:uint) : SingleEquipInfo
      {
         var _loc3_:SingleEquipInfo = null;
         var _loc2_:Array = equipList.concat(getFashionEquipList());
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_.leftTime == param1)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      public static function getEquipLeftTime(param1:uint) : uint
      {
         var _loc2_:SingleEquipInfo = null;
         for each(_loc2_ in equipList)
         {
            if(_loc2_.itemID == param1)
            {
               return _loc2_.leftTime;
            }
         }
         return 0;
      }
      
      public static function removeFromTrade(param1:Array) : void
      {
         var _loc2_:TradeItemInfo = null;
         for each(_loc2_ in param1)
         {
            if(_loc2_.type == TradeItemInfo.EQUIP)
            {
               removeEquipByuniqueId(_loc2_.uniqueID);
            }
            else
            {
               removeItem(_loc2_.id,_loc2_.num);
            }
         }
      }
      
      public static function addFromTrade(param1:Array) : void
      {
         var _loc2_:TradeItemInfo = null;
         for each(_loc2_ in param1)
         {
            if(_loc2_.type == TradeItemInfo.EQUIP)
            {
               addEquip(_loc2_.info);
            }
            else
            {
               addItem(_loc2_.id,_loc2_.num);
            }
         }
      }
      
      public static function getEquipAvailableCapacity() : int
      {
         return _equipCapacity - (_equipList.length - MainManager.actorInfo.clothes.length);
      }
      
      public static function get equipCapacity() : int
      {
         return _equipCapacity;
      }
      
      public static function requestMaterialsList() : void
      {
         SocketConnection.addCmdListener(CommandID.BAG_MATERIALS,onMaterials);
         SocketConnection.send(CommandID.BAG_MATERIALS);
      }
      
      private static function initTestList() : void
      {
         _materialsList = new MaterialsListInfo().list;
      }
      
      public static function onMaterials(param1:SocketEvent) : void
      {
         _materialsList = (param1.data as MaterialsListInfo).list;
         TasksManager.dispatchActionEvent(TaskActionEvent.TASK_COLLECT,"");
      }
      
      public static function monsterDrop(param1:ItemDropModel) : void
      {
         _dropList.add(param1.info.onlyID,param1);
         _dispatcher.dispatchEvent(new UserItemEvent(UserItemEvent.ITEM_DROP,param1.info));
      }
      
      public static function containsDrop(param1:uint) : Boolean
      {
         return _dropList.containsKey(param1);
      }
      
      public static function getAllDrops() : Array
      {
         return _dropList.getValues();
      }
      
      public static function clearDrops() : void
      {
         _dropList.eachValue(function(param1:ItemDropModel):void
         {
            param1.destroy();
         });
         _dropList.clear();
      }
      
      public static function getNearDrop(param1:IActionSprite) : ItemFallInfo
      {
         var model:IActionSprite = param1;
         var item:ItemFallInfo = null;
         _dropList.some(function(param1:uint, param2:ItemDropModel):Boolean
         {
            var _loc3_:Number = model.pos.x - param2.info.posX;
            var _loc4_:Number = model.pos.y - param2.info.posY;
            if(_loc3_ * _loc3_ + _loc4_ * _loc4_ < 3600)
            {
               item = param2.info;
               return true;
            }
            return false;
         });
         return item;
      }
      
      public static function pickupItem(param1:uint, param2:uint, param3:uint) : uint
      {
         var isItemFly:Boolean;
         var itemID:uint;
         var item:ItemDropModel = null;
         var equipInfo:SingleEquipInfo = null;
         var flyEndFunc:Function = null;
         var dropOnlyID:uint = param1;
         var userID:uint = param2;
         var itemOnlyID:uint = param3;
         if(_dropList.getValue(dropOnlyID) == null)
         {
            return 0;
         }
         item = _dropList.getValue(dropOnlyID) as ItemDropModel;
         _dropList.remove(dropOnlyID);
         isItemFly = false;
         if(userID == MainManager.actorID)
         {
            if(ItemXMLInfo.getCatID(item.info.itemID) <= EQUIPCAT_MAX)
            {
               equipInfo = new SingleEquipInfo();
               equipInfo.itemID = item.info.itemID;
               equipInfo.leftTime = itemOnlyID;
               equipInfo.duration = ItemXMLInfo.getDuration(equipInfo.itemID) * 50;
               addEquip(equipInfo);
            }
            else
            {
               addItem(item.info.itemID,1);
            }
            if(Point.distance(item.pos,MainManager.actorModel.pos) >= 60)
            {
               isItemFly = true;
            }
         }
         itemID = item.info.itemID;
         _dispatcher.dispatchEvent(new PickItemEvent(PickItemEvent.PICK_UP_ITEM,itemID));
         if(isItemFly)
         {
            flyEndFunc = function():void
            {
               item.destroy();
            };
            TweenLite.to(item,0.5,{
               "x":MainManager.actorModel.x,
               "y":MainManager.actorModel.y,
               "ease":Circ.easeOut,
               "onComplete":flyEndFunc
            });
         }
         else
         {
            item.destroy();
         }
         return itemID;
      }
      
      public static function getSummonFoodArr() : Array
      {
         var _loc4_:SingleItemInfo = null;
         var _loc1_:Array = new Array();
         var _loc2_:int = int(_itemList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _itemList[_loc3_] as SingleItemInfo;
            if(ItemXMLInfo.getCatID(_loc4_.itemID) == ItemXMLInfo.SUMMON_FOOD)
            {
               _loc1_.push(_loc4_);
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public static function getSummonHatchItems() : Array
      {
         var _loc5_:SingleItemInfo = null;
         var _loc6_:uint = 0;
         var _loc1_:Array = new Array();
         var _loc2_:int = int(_itemList.length);
         var _loc3_:Array = SummonXMLInfo.getHatchItems();
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = _itemList[_loc4_] as SingleItemInfo;
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               if(_loc5_.itemID == _loc3_[_loc6_])
               {
                  _loc1_.push(_loc5_);
                  break;
               }
               _loc6_++;
            }
            _loc4_++;
         }
         return _loc1_;
      }
      
      private static function isExpDoubleItem(param1:uint) : Boolean
      {
         return param1 == 1702508 || param1 == 1703002 || param1 == 1700019 || param1 == 1700020 || param1 == 1703004 || param1 == 1700904 || param1 == 1700906 || param1 == 1703005 || param1 == 1703006 || param1 == 1703008 || param1 == 1703009 || param1 == 1703010 || param1 == 1703011 || param1 == 1703013 || param1 == 1703014 || param1 == 1700401 || param1 == 1700907 || param1 == 1700008;
      }
      
      public static function isSkillPointResetItem(param1:uint) : Boolean
      {
         return param1 == 1703001 || param1 == 1500387;
      }
      
      private static function isBombPeach(param1:uint) : Boolean
      {
         return param1 == 1700065 || param1 == 1700066;
      }
      
      public static function isRepairRobotItem(param1:uint) : Boolean
      {
         return param1 == 1703003 || param1 == 2740405;
      }
      
      private static function isCatchSummonItem(param1:uint) : Boolean
      {
         return KeyManager.catchSummonItems.indexOf(param1) != -1;
      }
      
      private static function isCatchGhostItem(param1:uint) : Boolean
      {
         return [1500726,1500727,1500728,1500729,1500730,1500731,1500732,1500733,1500734,1500735].indexOf(param1) != -1;
      }
      
      private static function repairSuccess() : void
      {
         TextAlert.show(CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[24]);
         updateEquipDurability();
         EquipDurabilityAlertManager.stopAlert();
      }
      
      public static function getSingleEquipInfo(param1:int, param2:int) : SingleEquipInfo
      {
         var _loc5_:SingleEquipInfo = null;
         var _loc3_:int = int(equipList.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = equipList[_loc4_];
            if(_loc5_.itemID == param1 && _loc5_.leftTime == param2)
            {
               return _loc5_;
            }
            _loc4_++;
         }
         return null;
      }
      
      public static function getEquipVec(param1:int) : Vector.<SingleEquipInfo>
      {
         var _loc5_:SingleEquipInfo = null;
         var _loc2_:Vector.<SingleEquipInfo> = new Vector.<SingleEquipInfo>();
         var _loc3_:int = int(equipList.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = equipList[_loc4_];
            if(_loc5_.itemID == param1)
            {
               _loc2_.push(_loc5_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public static function getFashionEquipVec(param1:int) : Vector.<SingleEquipInfo>
      {
         var _loc6_:SingleEquipInfo = null;
         var _loc2_:Vector.<SingleEquipInfo> = new Vector.<SingleEquipInfo>();
         var _loc3_:Array = getFashionEquipList();
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = _loc3_[_loc5_];
            if(_loc6_.itemID == param1)
            {
               _loc2_.push(_loc6_);
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      public static function getEquipCount(param1:int) : int
      {
         var _loc3_:SingleEquipInfo = null;
         var _loc2_:int = 0;
         for each(_loc3_ in equipInBagList)
         {
            if(_loc3_.itemID == param1)
            {
               _loc2_++;
            }
         }
         return _loc2_;
      }
      
      public static function getAllEquipCount(param1:uint) : int
      {
         var _loc3_:SingleEquipInfo = null;
         var _loc2_:int = 0;
         for each(_loc3_ in equipList)
         {
            if(_loc3_.itemID == param1)
            {
               _loc2_++;
            }
         }
         return _loc2_;
      }
      
      public static function dispathEquiptStengthen(param1:SingleEquipInfo, param2:int = -1) : void
      {
         _dispatcher.dispatchEvent(new StrengthenEvent(StrengthenEvent.EQUIPT_STRENGTHEN,param1,param2));
      }
      
      public static function dispathEquiptExtraCareer(param1:*) : void
      {
         _dispatcher.dispatchEvent(new StrengthenEvent(StrengthenEvent.EQUIPT_ExtraCareer,param1));
      }
      
      public static function dispathDonateGfCoin(param1:int) : void
      {
         _dispatcher.dispatchEvent(new DonateGfCoin(DonateGfCoin.DONATECOIN,param1));
      }
      
      public static function canGetHatchItem(param1:uint) : Boolean
      {
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc2_:uint = ItemXMLInfo.getSummonID(param1);
         if(_loc2_ != 0)
         {
            if(param1 == 1500362)
            {
               _loc4_ = 1;
               while(_loc4_ < 7)
               {
                  _loc3_ = uint(_loc2_ / 10) * 10 + _loc4_;
                  if(SummonManager.getActorSummonInfo().contains(_loc3_))
                  {
                     return false;
                  }
                  _loc4_++;
               }
            }
            else
            {
               if(ItemManager.getItemCount(param1) > 0)
               {
                  return false;
               }
               _loc4_ = 1;
               while(_loc4_ < 7)
               {
                  _loc3_ = uint(_loc2_ / 10) * 10 + _loc4_;
                  if(SummonManager.getActorSummonInfo().contains(_loc3_))
                  {
                     return false;
                  }
                  _loc4_++;
               }
            }
         }
         return true;
      }
      
      public static function getReceiveNum() : int
      {
         return getItemCount(ItemXMLInfo.REVIVE_ITEMID) + getItemCount(ItemXMLInfo.REVIVE_FREE_ITEMID);
      }
      
      public static function getFlowerCount() : int
      {
         return getItemCount(ItemXMLInfo.FLOWER_ITEMID) + getItemCount(ItemXMLInfo.FLOWER_FREE_ITEMID);
      }
      
      public static function get warCloth() : Array
      {
         var _loc3_:SingleEquipInfo = null;
         var _loc4_:SingleEquipInfo = null;
         _warCloth = [];
         var _loc1_:Vector.<SingleEquipInfo> = MainManager.actorInfo.clothes;
         var _loc2_:Array = ItemManager.equipList;
         for each(_loc3_ in _loc2_)
         {
            for each(_loc4_ in _loc1_)
            {
               if(_loc3_.leftTime == _loc4_.leftTime)
               {
                  _warCloth.push(_loc3_);
               }
            }
         }
         return _warCloth;
      }
      
      public static function checkWearItems(param1:Array, param2:Boolean = true) : Boolean
      {
         var _loc6_:uint = 0;
         var _loc7_:SingleEquipInfo = null;
         var _loc3_:Array = warCloth;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         while(_loc5_ < param1.length)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               _loc7_ = _loc3_[_loc6_] as SingleEquipInfo;
               if(_loc7_.itemID == param1[_loc5_])
               {
                  _loc4_++;
               }
               _loc6_++;
            }
            _loc5_++;
         }
         if(param2)
         {
            return param1.length == _loc4_;
         }
         return _loc4_ >= 1;
      }
      
      public static function dispatchItemLink(param1:int, param2:int) : void
      {
         _dispatcher.dispatchEvent(new ItemLinkEvent(ItemLinkEvent.ITEM_LINK,param1,param2));
      }
      
      public static function getUserYpCnt() : uint
      {
         return getItemCount(1500586);
      }
      
      public static function getEquiptDetail(param1:int) : void
      {
         SocketConnection.send(CommandID.ITEM_DETAIL,param1);
         SocketConnection.addCmdListener(CommandID.ITEM_DETAIL,responseItemDetail);
      }
      
      public static function getJewelrysProp(param1:SingleEquipInfo) : Object
      {
         var _loc6_:JewelryInfo = null;
         var _loc7_:String = null;
         var _loc2_:Object = {
            "hp":0,
            "atk":0,
            "mp":0,
            "def":0,
            "hit":0,
            "dodge":0,
            "crit":0
         };
         var _loc3_:Array = ["atk","def","dodge","crit","hp","mp","hit"];
         var _loc4_:int = int(param1.jewelrys.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            if(param1.jewelrys[_loc5_] > 0)
            {
               _loc6_ = JewelrySystemXMLInfo.getValue(param1.jewelrys[_loc5_]);
               if((Boolean(_loc6_)) && _loc6_.propertyType != 0)
               {
                  _loc7_ = _loc3_[_loc6_.propertyType - 1];
                  _loc2_[_loc7_] += _loc6_.propertyValue;
               }
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      private static function responseItemDetail(param1:SocketEvent) : void
      {
         var _loc5_:SingleEquipInfo = null;
         var _loc6_:uint = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         _loc5_ = new SingleEquipInfo();
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:int = int(_loc2_.readUnsignedInt());
         _loc5_ = getEquipByleftTime(_loc4_);
         if(_loc5_)
         {
            _loc5_.duration = _loc2_.readUnsignedInt();
            _loc5_.strengthenLV = _loc2_.readUnsignedInt();
            _loc6_ = ItemXMLInfo.getEquipPart(_loc5_.itemID);
            if(_loc6_ == 2 || _loc6_ == 5 || _loc6_ == 10 || _loc6_ == 11)
            {
               _loc5_.strengthenLV = 0;
            }
            _loc5_.jewelrys = [];
            _loc7_ = 0;
            while(_loc7_ < 5)
            {
               _loc8_ = int(_loc2_.readUnsignedInt());
               _loc5_.jewelrys.push(_loc8_);
               _loc7_++;
            }
            _loc5_.gotTimeInSecond = _loc2_.readUnsignedInt();
            _loc5_.endTimeInSecond = _loc2_.readUnsignedInt();
            _loc5_.skillID = _loc2_.readUnsignedInt();
            _loc5_.skillRate = _loc2_.readUnsignedInt();
            _loc5_.isEquiped = _loc2_.readByte() == 1;
            _loc5_.level = ItemXMLInfo.getUserLevel(_loc5_.itemID);
            _loc5_.qualityLevel = ItemXMLInfo.getQualityLevel(_loc5_.itemID);
            _loc5_.part = _loc6_;
            _loc5_.legendValue1 = _loc2_.readUnsignedInt();
            _loc5_.legendValue2 = _loc2_.readUnsignedInt();
            _loc5_.legendValue3 = _loc2_.readUnsignedInt();
            _loc5_.classType = _loc2_.readUnsignedInt();
            _loc5_.classValue = _loc2_.readUnsignedInt();
            _loc5_.ronglianMode = _loc2_.readUnsignedInt();
            _loc5_.tradeMode = _loc2_.readUnsignedInt();
            _loc7_ = 0;
            while(_loc7_ < 6)
            {
               _loc2_.readUnsignedInt();
               _loc7_++;
            }
            _loc5_.enabledMagicWeaponID = _loc2_.readUnsignedInt();
            _dispatcher.dispatchEvent(new UserItemEvent(UserItemEvent.ITEM_DETAIL,_loc5_));
         }
      }
      
      public static function attachMagicWeapon(param1:SingleEquipInfo) : void
      {
         SocketConnection.send(CommandID.ATTACH_MAGIC_WEAPON,param1.leftTime,param1.itemID,0);
      }
      
      private static function responseMagicAttach(param1:SocketEvent) : void
      {
         var _loc6_:int = 0;
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:int = int(_loc2_.readUnsignedInt());
         var _loc5_:int = ItemXMLInfo.getClassId(_loc4_);
         if(_loc5_ > 0)
         {
            _loc6_ = int(ActivityExchangeTimesManager.getTimes(RECORED_ATTACH_MAGIC_WEAPON[_loc5_ - 1]));
            if(_loc6_ > 0)
            {
               if(ActivityExchangeTimesManager.getTimes(RECORED_ENABLED_MAGIC_WEAPON_ID) == _loc6_)
               {
                  ActivityExchangeTimesManager.updataTimes(RECORED_ENABLED_MAGIC_WEAPON_ID,0);
               }
               ItemManager.removeEquipByuniqueId(_loc6_);
            }
            ActivityExchangeTimesManager.updataTimes(RECORED_ATTACH_MAGIC_WEAPON[_loc5_ - 1],_loc3_);
         }
         dispatcher.dispatchEvent(new Event(ATTACH_MAGIC_WEAPON));
      }
      
      public static function enabledMagicWeapon(param1:SingleEquipInfo) : void
      {
         SocketConnection.send(CommandID.ENABLED_MAGIC_WEAPON,param1.leftTime,param1.itemID,0);
      }
      
      private static function responseEnabledMagicAttach(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:int = int(_loc2_.readUnsignedInt());
         ActivityExchangeTimesManager.updataTimes(RECORED_ENABLED_MAGIC_WEAPON_ID,_loc4_);
         dispatcher.dispatchEvent(new Event(ENABLED_MAGIC_WEAPON));
      }
      
      private static function equipChangeHandler(param1:SocketEvent) : void
      {
         var _loc8_:SingleEquipInfo = null;
         var _loc9_:SingleEquipInfo = null;
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:int = int(_loc2_.readUnsignedInt());
         var _loc5_:int = int(_loc2_.readUnsignedInt());
         var _loc6_:int = int(_loc2_.readUnsignedInt());
         var _loc7_:int = int(_loc2_.readUnsignedInt());
         for each(_loc9_ in _equipList)
         {
            if(_loc9_.leftTime == _loc3_)
            {
               _loc8_ = _loc9_;
               break;
            }
         }
         if(_loc8_ == null)
         {
            return;
         }
         _loc8_.itemID = _loc4_;
         _loc8_.ronglianMode = _loc6_;
         _loc8_.tradeMode = _loc5_;
         _loc8_.level = ItemXMLInfo.getUserLevel(_loc4_);
         _loc8_.qualityLevel = ItemXMLInfo.getQualityLevel(_loc4_);
         _loc8_.strengthenLV = _loc7_;
         _loc8_.endTimeInSecond = _loc2_.readUnsignedInt();
         _dispatcher.dispatchEvent(new UserItemEvent(UserItemEvent.EQUIP_SYNC,_loc8_));
      }
      
      public static function isAttachedMagicWeapon(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         while(_loc2_ < RECORED_ATTACH_MAGIC_WEAPON.length)
         {
            if(ActivityExchangeTimesManager.getTimes(RECORED_ATTACH_MAGIC_WEAPON[_loc2_]) == param1)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public static function hasShopCoin() : Boolean
      {
         if(ItemManager.getItemCount(1700124) > 0 || ItemManager.getItemCount(1700125) > 0 || ItemManager.getItemCount(1700126) > 0)
         {
            return true;
         }
         return false;
      }
      
      public static function isShopCoin(param1:int) : Boolean
      {
         if([1700124,1700125,1700126].indexOf(param1) != -1)
         {
            return true;
         }
         return false;
      }
      
      public static function calcEquipScore(param1:SingleEquipInfo) : int
      {
         var _loc2_:EquipAdditionInfo = new EquipAdditionInfo();
         _loc2_.updateInfo(Vector.<SingleEquipInfo>([param1]));
         var _loc3_:int = _loc2_.hp / 280 + _loc2_.mp / 80 + _loc2_.attack / 20 + _loc2_.defense / 80 + _loc2_.hitRate / 40 + _loc2_.dodge / 40 + _loc2_.crit / 40 + _loc2_.strength / 20 + _loc2_.bodyQuality / 250 * 22 + _loc2_.agility / 40 + _loc2_.stamina / 9;
         return _loc3_ + 1;
      }
      
      public static function calucEqpBv(param1:SingleEquipInfo, param2:Boolean = true, param3:Boolean = true) : int
      {
         var _loc9_:JewelryInfo = null;
         var _loc10_:int = 0;
         if(param1 == null)
         {
            return 0;
         }
         var _loc4_:HashMap = StrengthWeaponSubJoinAddUtil.getWeaponSubjoinAdd(param1.itemID,12);
         var _loc5_:int = 0;
         var _loc6_:ItemNorInfo = ItemXMLInfo.getItemInfo(param1.itemID);
         var _loc7_:Number = int(_loc6_.strength) * 1 + int(_loc6_.stamina) * (9 / 4) + int(_loc6_.agility) * (1 / 2) + _loc6_.bodyQuality * (25 / 14) + int(_loc6_.def.split(" ").pop()) * (1 / 4) + int(_loc6_.hpAdtion.split(" ").pop()) * (1 / 14) + int(_loc6_.mpAdtion.split(" ").pop()) * (1 / 4) + int(_loc6_.crit) * (1 / 2) + int(_loc6_.dodge) * (1 / 2) + int(_loc6_.hit) * (1 / 2) + _loc6_.addHp * 1 + _loc6_.addMp * 1 + int(_loc6_.atk.split(" ").pop()) * 1;
         var _loc8_:int = param1.strengthenLV + 1 > 15 ? 15 : int(param1.strengthenLV + 1);
         if(param2)
         {
            _loc7_ += StrengthenNumUtil.getEquipStrengthenAtkAddByLevel(param1.itemID,param1.strengthenLV) * 1;
            if(param1.strengthenLV >= 4)
            {
               _loc7_ += _loc4_.getValue("agility") * (1 / 2);
            }
            if(param1.strengthenLV >= 8)
            {
               _loc7_ += _loc4_.getValue("strength") * 1;
            }
            if(param1.strengthenLV >= 12)
            {
               _loc7_ += _loc4_.getValue("hit") * (1 / 2);
            }
         }
         if(param3)
         {
            _loc10_ = 0;
            for(; _loc10_ < param1.jewelrys.length; _loc10_++)
            {
               if(param1.jewelrys[_loc10_] == 0)
               {
                  continue;
               }
               _loc9_ = JewelrySystemXMLInfo.getValue(param1.jewelrys[_loc10_]);
               switch(_loc9_.propertyType)
               {
                  case 1:
                     _loc7_ += _loc9_.propertyValue * 1;
                     break;
                  case 2:
                     _loc7_ += _loc9_.propertyValue * (1 / 4);
                     break;
                  case 3:
                     _loc7_ += _loc9_.propertyValue * (1 / 2);
                     break;
                  case 4:
                     _loc7_ += _loc9_.propertyValue * (1 / 2);
                     break;
                  case 5:
                     _loc7_ += _loc9_.propertyValue * (1 / 14);
                     break;
                  case 6:
                     _loc7_ += _loc9_.propertyValue * (1 / 4);
                     break;
                  case 7:
                     _loc7_ += _loc9_.propertyValue * (1 / 2);
               }
            }
         }
         return int(_loc5_ + Math.floor(_loc7_));
      }
      
      public static function getReincCastEquipRestriction(param1:int) : Array
      {
         var result:Array;
         var forgeList:Array;
         var castList:Array;
         var itemInfo:ItemNorInfo = null;
         var itemId:int = 0;
         var roleId:int = param1;
         if(roleId <= 0)
         {
            return null;
         }
         result = [];
         forgeList = ComposeXMLInfo.rongLianList[roleId - 1];
         ArrayUtilGFP.flatten(forgeList,result,function(param1:*):Boolean
         {
            return param1 != 0;
         });
         castList = NewComposeXMLInfo.getUpgradeAttires();
         for each(itemId in castList)
         {
            itemInfo = ItemXMLInfo.getItemInfo(itemId);
            if(itemInfo.qualityLevel >= 4 && itemInfo.isTurnBack && itemInfo.calcRoleById() == roleId)
            {
               result.push(itemId);
            }
         }
         return result;
      }
      
      public static function getRebornableDecorations(param1:int = 0) : Array
      {
         var _loc4_:ItemNorInfo = null;
         var _loc5_:SingleEquipInfo = null;
         var _loc2_:Array = equipInBagList;
         if(_loc2_ == null || _loc2_.length == 0)
         {
            return [];
         }
         var _loc3_:Array = [];
         for each(_loc5_ in _loc2_)
         {
            if(_loc5_.part == 2 || _loc5_.part == 5 || _loc5_.part == 10)
            {
               _loc4_ = ItemXMLInfo.getItemInfo(_loc5_.itemID);
               if((Boolean(_loc4_)) && Boolean(_loc4_.role > 0) && (param1 == 0 || _loc4_.role != param1))
               {
                  _loc3_.push(_loc5_);
               }
            }
         }
         return _loc3_;
      }
      
      public static function checkFashionRebornable(param1:int, param2:int) : Boolean
      {
         var _loc3_:int = parseInt(param2 + param1.toString().substr(1));
         if(param1 == _loc3_)
         {
            return false;
         }
         return ItemXMLInfo.getItemInfo(_loc3_) != null;
      }
      
      public static function getRebornableFashions(param1:int) : Array
      {
         var _loc5_:Boolean = false;
         var _loc6_:SingleEquipInfo = null;
         var _loc7_:SingleEquipInfo = null;
         var _loc2_:Array = getFashionEquipList();
         if(_loc2_ == null || _loc2_.length == 0)
         {
            return [];
         }
         var _loc3_:Array = [];
         var _loc4_:Vector.<SingleEquipInfo> = MainManager.actorInfo.fashionClothes;
         for each(_loc6_ in _loc2_)
         {
            _loc5_ = false;
            for each(_loc7_ in _loc4_)
            {
               if(_loc6_.leftTime == _loc7_.leftTime)
               {
                  _loc5_ = true;
                  break;
               }
            }
            if(!_loc5_ && checkFashionRebornable(_loc6_.itemID,param1))
            {
               _loc3_.push(_loc6_);
            }
         }
         return _loc3_;
      }
   }
}

