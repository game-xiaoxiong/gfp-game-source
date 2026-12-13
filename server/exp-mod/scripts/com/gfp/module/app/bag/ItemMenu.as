package com.gfp.module.app.bag
{
   import com.gfp.core.action.keyboard.KeyItemProcess;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.config.xml.TreasureMapXMLInfo;
   import com.gfp.core.events.CommEvent;
   import com.gfp.core.info.KeyInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.info.item.SingleItemInfo;
   import com.gfp.core.manager.ActivityExchangeCommander;
   import com.gfp.core.manager.AlertManager;
   import com.gfp.core.manager.BatSwapManager;
   import com.gfp.core.manager.ItemManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.ModuleManager;
   import com.gfp.core.manager.PayPasswordManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.utils.ItemSubType;
   import com.gfp.core.utils.KeyCodeType;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import org.taomee.manager.DepthManager;
   import org.taomee.manager.PopUpManager;
   import org.taomee.manager.TaomeeManager;
   import org.taomee.manager.ToolTipManager;
   import org.taomee.utils.DisplayUtil;
   
   public class ItemMenu extends Sprite
   {
      
      public static const SEL_BATCH_USE:String = "SEL_BATCH_USE";
      
      private var _mainUI:UI_BagPanel_ItemMenu;
      
      private var _itemInfo:SingleItemInfo;
      
      private var _equipInfo:SingleEquipInfo;
      
      public function ItemMenu()
      {
         super();
         this._mainUI = new UI_BagPanel_ItemMenu();
         addChild(this._mainUI);
      }
      
      public function setItemTarget(itemInfo:SingleItemInfo) : void
      {
         this._itemInfo = itemInfo;
         this.resetView();
         this.configBtnAccordingToMap();
         this.configBtnAccordingToType();
         DepthManager.bringToTop(this._mainUI.btn_use);
         this.addEvent();
      }
      
      public function setEquipTarget(equipInfo:SingleEquipInfo) : void
      {
         this._equipInfo = equipInfo;
         this.resetView();
         this.configBtnForEquip();
         this.addEvent();
      }
      
      public function setStrengthenMaterialTarget(itemInfo:SingleItemInfo) : void
      {
         this._itemInfo = itemInfo;
         this.resetView();
         this._mainUI.btn_shortcut.visible = false;
         if(itemInfo.itemID == 1540011 || itemInfo.itemID == 1540012 || itemInfo.itemID == 1540013 || itemInfo.itemID == 1540009 || itemInfo.itemID == 1540010)
         {
            this._mainUI.btn_useAll.visible = true;
            this._mainUI.btn_use.visible = true;
            this._mainUI.btn_strengthen.visible = false;
         }
         else
         {
            this._mainUI.btn_strengthen.visible = true;
            this._mainUI.btn_use.visible = false;
            this._mainUI.btn_useAll.visible = false;
         }
         DepthManager.bringToTop(this._mainUI.btn_strengthen);
         this.addEvent();
      }
      
      private function resetView() : void
      {
         this._mainUI.btn_use.visible = true;
         this._mainUI.btn_shortcut.visible = true;
         this._mainUI.btn_destroy.visible = true;
         this._mainUI.btn_strengthen.visible = true;
         this._mainUI.btn_useAll.visible = true;
      }
      
      private function configBtnAccordingToMap() : void
      {
         var mapType:int = int(MapManager.mapInfo.mapType);
         if(mapType == MapType.PVE || mapType == MapType.PVP)
         {
            if(ItemXMLInfo.getCatID(this._itemInfo.itemID) == ItemXMLInfo.SKILLBOOK_CAT)
            {
               this._mainUI.btn_use.visible = false;
            }
         }
      }
      
      private function configBtnAccordingToType() : void
      {
         this._mainUI.btn_strengthen.visible = false;
         var itemCatId:int = int(ItemXMLInfo.getCatID(this._itemInfo.itemID));
         if(itemCatId == ItemXMLInfo.SKILLBOOK_CAT)
         {
            this._mainUI.btn_shortcut.visible = false;
            this._mainUI.btn_destroy.visible = false;
         }
         else if(itemCatId == ItemXMLInfo.SUNDRIES_CAT)
         {
            this._mainUI.btn_use.visible = false;
            this._mainUI.btn_shortcut.visible = false;
            if(ItemXMLInfo.getCurrentMapAvailable(this._itemInfo.itemID) == true || Boolean(ItemXMLInfo.isCanUse(this._itemInfo.itemID)))
            {
               this._mainUI.btn_use.visible = true;
            }
            if(ItemXMLInfo.isEscortItem(this._itemInfo.itemID))
            {
               this._mainUI.btn_destroy.visible = false;
            }
         }
         else if(itemCatId == ItemXMLInfo.SUMMON_FOOD)
         {
            this._mainUI.btn_use.visible = false;
            this._mainUI.btn_shortcut.visible = true;
         }
         else if(itemCatId == ItemXMLInfo.SUMMON_GROW_CAT)
         {
            this._mainUI.btn_use.visible = false;
            this._mainUI.btn_shortcut.visible = false;
            this._mainUI.btn_destroy.visible = false;
         }
         else if(itemCatId == ItemXMLInfo.DOUBLE_EXP_BUFF)
         {
            this._mainUI.btn_shortcut.visible = false;
            this._mainUI.btn_destroy.visible = false;
            if(ItemXMLInfo.getShortcutable(this._itemInfo.itemID) == true)
            {
               this._mainUI.btn_shortcut.visible = true;
            }
            if(ItemXMLInfo.getCurrentMapAvailable(this._itemInfo.itemID) == true)
            {
               this._mainUI.btn_use.visible = true;
            }
            else
            {
               this._mainUI.btn_use.visible = false;
            }
         }
         else if(itemCatId == ItemXMLInfo.MEDICINE_CAT)
         {
            if(ItemXMLInfo.getShortcutable(this._itemInfo.itemID) == false)
            {
               this._mainUI.btn_shortcut.visible = false;
            }
            if(ItemXMLInfo.getCurrentMapAvailable(this._itemInfo.itemID) == false)
            {
               this._mainUI.btn_use.visible = false;
            }
            if(ItemXMLInfo.isSubTypeItem(this._itemInfo.itemID,ItemSubType.ITEM_CHANGE_VIEW))
            {
               this._mainUI.btn_shortcut.visible = true;
            }
            if(this._itemInfo.itemID == 1302000 || this._itemInfo.itemID == 1302001 || this._itemInfo.itemID == 1300837)
            {
               this._mainUI.btn_use.visible = false;
            }
         }
         else if(itemCatId == ItemXMLInfo.TASK_CAT)
         {
            this._mainUI.btn_use.visible = false;
            this._mainUI.btn_shortcut.visible = false;
            this._mainUI.btn_destroy.visible = false;
            if(ItemXMLInfo.isCanDestory(this._itemInfo.itemID))
            {
               this._mainUI.btn_destroy.visible = true;
            }
         }
         else if(itemCatId == ItemXMLInfo.CARD_CAT)
         {
            this._mainUI.btn_use.visible = false;
            this._mainUI.btn_shortcut.visible = false;
         }
         else if(itemCatId == ItemXMLInfo.PLANTS_SEED_CAT)
         {
            this._mainUI.btn_use.visible = false;
            this._mainUI.btn_shortcut.visible = false;
         }
         else if(itemCatId == ItemXMLInfo.SUMMON_SKILL_CAT)
         {
            this._mainUI.btn_use.visible = false;
            this._mainUI.btn_shortcut.visible = false;
         }
         else if(itemCatId == ItemXMLInfo.CAREER_ADD_ITEM)
         {
            this._mainUI.btn_use.visible = false;
            this._mainUI.btn_shortcut.visible = false;
         }
         else if(itemCatId == ItemXMLInfo.SWAPACTION_ITEM)
         {
            this._mainUI.btn_use.visible = true;
            this._mainUI.btn_shortcut.visible = false;
         }
         else if(itemCatId == ItemXMLInfo.CAT_GOD_SKILL)
         {
            this._mainUI.btn_use.visible = false;
            this._mainUI.btn_shortcut.visible = false;
         }
         else if(itemCatId == ItemXMLInfo.CAT_USER_SKILL_SCROLL)
         {
            this._mainUI.btn_use.visible = false;
            this._mainUI.btn_shortcut.visible = false;
            if(ItemXMLInfo.isReserve(this._itemInfo.itemID))
            {
               this._mainUI.btn_destroy.visible = false;
            }
            if(ItemXMLInfo.isCanUse(this._itemInfo.itemID))
            {
               this._mainUI.btn_use.visible = true;
            }
         }
         if(ItemXMLInfo.getUnDrop(this._itemInfo.itemID) == true)
         {
            this._mainUI.btn_destroy.visible = false;
         }
         if(ItemXMLInfo.isMallItem(this._itemInfo.itemID))
         {
            this._mainUI.btn_destroy.visible = false;
         }
         if(this.checkTreasureItem())
         {
            this._mainUI.btn_use.visible = true;
            this._mainUI.btn_shortcut.visible = false;
            this._mainUI.btn_destroy.visible = false;
         }
         if(ItemXMLInfo.isSecretLetter(this._itemInfo.itemID))
         {
            this._mainUI.btn_use.visible = true;
            this._mainUI.btn_shortcut.visible = false;
            this._mainUI.btn_destroy.visible = true;
         }
         if(ItemXMLInfo.getSwapId(this._itemInfo.itemID) > 0)
         {
            this._mainUI.btn_use.visible = true;
            this._mainUI.btn_shortcut.visible = false;
            this._mainUI.btn_destroy.visible = true;
         }
         if(ItemXMLInfo.getBatSwapID(this._itemInfo.itemID) > 0 || Boolean(ItemManager.BAT_ITEM[this._itemInfo.itemID]))
         {
            this._mainUI.btn_use.visible = true;
            this._mainUI.btn_useAll.visible = true;
            this._mainUI.btn_shortcut.visible = false;
            this._mainUI.btn_destroy.visible = true;
         }
         if(ItemXMLInfo.isSubTypeItem(this._itemInfo.itemID,ItemSubType.ITEM_CITY_USE))
         {
            this._mainUI.btn_shortcut.visible = true;
         }
         if(ItemXMLInfo.isCanNotUse(this._itemInfo.itemID))
         {
            this._mainUI.btn_use.visible = false;
         }
         this._mainUI.btn_useAll.visible = this._mainUI.btn_use.visible && this._itemInfo.itemNum > 1 && (Boolean(ItemXMLInfo.isBatSwapItem(this._itemInfo.itemID)) || Boolean(ItemManager.BAT_ITEM[this._itemInfo.itemID]));
      }
      
      private function checkTreasureItem() : Boolean
      {
         var data:Array = TreasureMapXMLInfo.getTreasures();
         return data.indexOf(this._itemInfo.itemID) != -1;
      }
      
      public function hide() : void
      {
         this.removeEvent();
         this._itemInfo = null;
         this._equipInfo = null;
         DisplayUtil.removeForParent(this);
      }
      
      private function addEvent() : void
      {
         ToolTipManager.add(this._mainUI.btn_use,"使用");
         ToolTipManager.add(this._mainUI.btn_shortcut,"快键");
         ToolTipManager.add(this._mainUI.btn_destroy,"丢弃");
         ToolTipManager.add(this._mainUI.btn_strengthen,"强化");
         ToolTipManager.add(this._mainUI.btn_useAll,"批量使用");
         this._mainUI.btn_use.addEventListener(MouseEvent.CLICK,this.itemUseHandler);
         this._mainUI.btn_shortcut.addEventListener(MouseEvent.CLICK,this.itemShortCutHandler);
         this._mainUI.btn_destroy.addEventListener(MouseEvent.CLICK,this.itemDestroyHandler);
         this._mainUI.btn_strengthen.addEventListener(MouseEvent.MOUSE_DOWN,this.itemStrengthenHandler);
         this._mainUI.btn_useAll.addEventListener(MouseEvent.CLICK,this.useAllHandler);
         TaomeeManager.stage.addEventListener(MouseEvent.MOUSE_DOWN,this.removeItemMenuHandler);
      }
      
      private function removeEvent() : void
      {
         ToolTipManager.remove(this._mainUI.btn_use);
         ToolTipManager.remove(this._mainUI.btn_shortcut);
         ToolTipManager.remove(this._mainUI.btn_destroy);
         ToolTipManager.remove(this._mainUI.btn_useAll);
         ToolTipManager.remove(this._mainUI.btn_strengthen);
         this._mainUI.btn_use.removeEventListener(MouseEvent.CLICK,this.itemUseHandler);
         this._mainUI.btn_shortcut.removeEventListener(MouseEvent.CLICK,this.itemShortCutHandler);
         this._mainUI.btn_destroy.removeEventListener(MouseEvent.CLICK,this.itemDestroyHandler);
         this._mainUI.btn_strengthen.removeEventListener(MouseEvent.CLICK,this.itemStrengthenHandler);
         this._mainUI.btn_useAll.removeEventListener(MouseEvent.CLICK,this.useAllHandler);
         TaomeeManager.stage.removeEventListener(MouseEvent.MOUSE_DOWN,this.removeItemMenuHandler);
      }
      
      private function removeItemMenuHandler(evt:MouseEvent) : void
      {
         switch(evt.target)
         {
            case this._mainUI.btn_use:
            case this._mainUI.btn_shortcut:
            case this._mainUI.btn_destroy:
            case this._mainUI.btn_useAll:
               break;
            default:
               TaomeeManager.stage.removeEventListener(MouseEvent.MOUSE_DOWN,this.removeItemMenuHandler);
               DisplayUtil.removeForParent(this,false);
         }
      }
      
      private function itemUseHandler(e:MouseEvent) : void
      {
         var batSwapID:uint = 0;
         var dummyKeyInfo:KeyInfo = null;
         if(Boolean(this._itemInfo))
         {
            if(ItemXMLInfo.isProduction(this._itemInfo.itemID))
            {
               this.openProductionPanel();
               return;
            }
            if(this._itemInfo.itemID == 2740013)
            {
               AlertManager.showSimpleAlert("宝盒构造奇特，不可强行开启，需要消耗1个宝盒钥匙开启，小侠士确定开启吗？",this.useQingTongBox);
               return;
            }
            if(this._itemInfo.itemID == 1500914 && MainManager.actorInfo.isTurnBack == false)
            {
               AlertManager.showSimpleAlarm("只有转生后才能够使用魔魂获得技能经验，小侠士加油吧。");
               return;
            }
            if(this._itemInfo.itemID == 2500007)
            {
               ActivityExchangeCommander.exchange(1219);
               return;
            }
            batSwapID = uint(ItemXMLInfo.getBatSwapID(this._itemInfo.itemID));
            if(batSwapID > 0 && !ItemManager.BAT_ITEM[this._itemInfo.itemID])
            {
               BatSwapManager.execSwap(batSwapID,1);
            }
            else
            {
               dummyKeyInfo = new KeyInfo();
               dummyKeyInfo.dataID = this._itemInfo.itemID;
               KeyItemProcess.exec(MainManager.actorModel,dummyKeyInfo);
            }
         }
         this.hide();
      }
      
      private function useQingTongBox() : void
      {
         var batSwapID:uint;
         var dummyKeyInfo:KeyInfo = null;
         if(ItemManager.getItemCount(1700137) < 1)
         {
            AlertManager.showSimpleAlert("青铜宝盒钥匙不足，不能开启，可去商城购买哦！",function():void
            {
               ModuleManager.turnAppModule("ItemBuyPanel","正在加载...",1700137);
            });
            return;
         }
         batSwapID = uint(ItemXMLInfo.getBatSwapID(this._itemInfo.itemID));
         if(batSwapID > 0)
         {
            BatSwapManager.execSwap(batSwapID,1);
         }
         else
         {
            dummyKeyInfo = new KeyInfo();
            dummyKeyInfo.dataID = this._itemInfo.itemID;
            KeyItemProcess.exec(MainManager.actorModel,dummyKeyInfo);
         }
      }
      
      private function itemShortCutHandler(e:MouseEvent) : void
      {
         var keyInfo:KeyInfo = null;
         if(Boolean(this._itemInfo))
         {
            keyInfo = new KeyInfo();
            keyInfo.dataID = this._itemInfo.itemID;
            keyInfo.lv = ItemXMLInfo.getUserLevel(this._itemInfo.itemID);
            keyInfo.type = KeyCodeType.ITEM;
            ItemQuickBar.getInstance().setTarget(keyInfo);
            PopUpManager.showForMouse(ItemQuickBar.getInstance());
         }
         this.hide();
      }
      
      private function itemDestroyHandler(e:MouseEvent) : void
      {
         if(PayPasswordManager.instance.isChecking)
         {
            this.itemDestroy();
         }
         else
         {
            PayPasswordManager.instance.showPasswordCheckPanel(this.itemDestroy);
         }
      }
      
      private function itemDestroy() : void
      {
         if(Boolean(this._itemInfo))
         {
            ItemManager.destroyItem(this._itemInfo.itemID,true,this._itemInfo.itemNum);
         }
         if(Boolean(this._equipInfo))
         {
            ItemManager.destroyEquip(this._equipInfo,true,this._equipInfo.leftTime);
         }
         this.hide();
      }
      
      private function itemStrengthenHandler(ev:MouseEvent) : void
      {
         ModuleManager.hideModule(ClientConfig.getAppModule("BagPanel"));
         ModuleManager.turnModule(ClientConfig.getAppModule("EquipCastingPanel"),"加载装备强化面板",1);
      }
      
      private function openProductionPanel() : void
      {
         ModuleManager.hideModule(ClientConfig.getAppModule("BagPanel"));
         ModuleManager.turnModule(ClientConfig.getAppModule("EquipCastingPanel"),"加载装备合成面板",3);
      }
      
      private function useAllHandler(evt:MouseEvent) : void
      {
         if(this._itemInfo.itemID == 1500914 && MainManager.actorInfo.isTurnBack == false)
         {
            AlertManager.showSimpleAlarm("只有转生后才能够使用魔魂获得技能经验，小侠士加油吧。");
            return;
         }
         if(this._itemInfo.itemID == 2740013)
         {
            AlertManager.showSimpleAlert("宝盒构造奇特，不可强行开启，每个宝盒需要消耗1个宝盒钥匙开启，小侠士确定开启吗？",function():void
            {
               dispatchEvent(new CommEvent(SEL_BATCH_USE,_itemInfo));
               hide();
            });
            return;
         }
         dispatchEvent(new CommEvent(SEL_BATCH_USE,this._itemInfo));
         this.hide();
      }
      
      private function enchantedHandle(event:MouseEvent) : void
      {
         ModuleManager.hideModule(ClientConfig.getAppModule("BagPanel"));
         ModuleManager.turnAppModule("EquipCastingPanel","正在加载...",2);
      }
      
      private function configBtnForEquip() : void
      {
         this._mainUI.btn_strengthen.visible = false;
         this._mainUI.btn_use.visible = false;
         this._mainUI.btn_shortcut.visible = false;
         this._mainUI.btn_useAll.visible = false;
      }
   }
}

