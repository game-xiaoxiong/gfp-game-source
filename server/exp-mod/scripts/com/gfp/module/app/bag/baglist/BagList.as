package com.gfp.module.app.bag.baglist
{
   import com.gfp.app.bag.BagEvent;
   import com.gfp.app.cartoon.DailyActivityAward;
   import com.gfp.app.toolBar.chat.MultiChatPanel;
   import com.gfp.core.CommandID;
   import com.gfp.core.action.keyboard.KeyItemProcess;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.DailyActivityXMLInfo;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.events.CommEvent;
   import com.gfp.core.info.DailyActiveAwardInfo;
   import com.gfp.core.info.KeyInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.info.item.SingleItemInfo;
   import com.gfp.core.language.AppLanguageDefine;
   import com.gfp.core.manager.ActivityExchangeCommander;
   import com.gfp.core.manager.AlertManager;
   import com.gfp.core.manager.BatSwapManager;
   import com.gfp.core.manager.ItemManager;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.ModuleManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.ui.ItemInfoTip;
   import com.gfp.core.utils.KeyCodeType;
   import com.gfp.module.app.bag.BagDataManager;
   import com.gfp.module.app.bag.BagTabType;
   import com.gfp.module.app.bag.BatchUseSelNumPanel;
   import com.gfp.module.app.bag.ItemMenu;
   import com.gfp.module.app.bag.events.BagTypeEvent;
   import com.gfp.module.app.bag.events.ChangeClothEvent;
   import com.gfp.module.app.bag.typelist.BagDropList;
   import com.gfp.module.app.util.PageInfo;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import org.taomee.core.DragSource;
   import org.taomee.manager.DragManager;
   import org.taomee.manager.PopUpManager;
   import org.taomee.net.SocketEvent;
   import org.taomee.utils.DisplayUtil;
   
   public class BagList extends Sprite
   {
      
      public static const CHANGE_DROP_LIST:String = "change_drop_list";
      
      public static const BAG_MAX_PAGE:uint = 20;
      
      public var enabledDrag:Boolean = false;
      
      private const CONTAIN_SIZE:uint = 25;
      
      private var _listContainer:Sprite;
      
      private var _bagItemList:Vector.<BagListItem>;
      
      private var _tabType:uint;
      
      private var _pageInfo:PageInfo = new PageInfo();
      
      private var _itemMenu:ItemMenu = new ItemMenu();
      
      private var _currentArr:Array;
      
      private var _lockMc:Vector.<MovieClip>;
      
      private var _dropList:BagDropList;
      
      private var _sortArr:Array = new Array();
      
      private var _vipMask:UI_BagPanel_VipMask;
      
      private var _goBtn:SimpleButton;
      
      private var batchUsePanel:BatchUseSelNumPanel;
      
      private var _grid:Function;
      
      private var _vipContentPanel:MovieClip;
      
      public function BagList()
      {
         super();
         this._pageInfo.currentPage = 1;
         this._pageInfo.totalPage = BAG_MAX_PAGE;
         this._pageInfo.currentAvailableTotalPageNum = Math.max(1,Math.ceil(ItemManager.itemCapacity / this.CONTAIN_SIZE));
         this._listContainer = new Sprite();
         this._listContainer.x = 414;
         this._listContainer.y = 99;
         addChild(this._listContainer);
         this.addVipMask();
         this._dropList = new BagDropList();
         this._dropList.x = 493;
         this._dropList.y = 59;
         addChild(this._dropList);
         this._dropList.addEventListener(BagTypeEvent.SUMMON_EQUIP_SELECT,this.onSummonEquipSort);
         this._dropList.addEventListener(BagTypeEvent.EQUIP_SELECT,this.onEquipSort);
         this._dropList.addEventListener(BagTypeEvent.ITEM_SELECT,this.onItemSort);
         this._dropList.addEventListener(BagTypeEvent.MATERIALS_SELECT,this.onMaterialsSort);
         this._dropList.addEventListener(BagTypeEvent.FASHION_SELECT,this.onFashionSort);
         this._itemMenu.addEventListener(ItemMenu.SEL_BATCH_USE,this.batchUseHandler);
         this.createItemPanel();
         this.addStoreDecorationExchangeListener();
         this.batchUsePanel = new BatchUseSelNumPanel();
         this.batchUsePanel.x = 335;
         this.batchUsePanel.y = 200;
         addChild(this.batchUsePanel);
      }
      
      public function showTab(tab:uint, resetToAll:Boolean = true) : void
      {
         var pageNum:uint = 0;
         var data:Array = null;
         var length:int = 0;
         var i:int = 0;
         var info:SingleEquipInfo = null;
         var part:uint = 0;
         this._tabType = tab;
         switch(this._tabType)
         {
            case BagTabType.CLOTH:
               this._grid = ItemManager.getEquipAvailableCapacity;
               this._currentArr = BagDataManager.clothData;
               this._pageInfo.totalPage = BAG_MAX_PAGE;
               this.updatePagination();
               this._dropList.init(BagDropList.MAINTYPE_EQUIP);
               this._dropList.showCategory(this._sortArr);
               this._itemMenu.hide();
               break;
            case BagTabType.COLLECTION:
               this._grid = ItemManager.getItemAvailableCapacity;
               this._currentArr = BagDataManager.itemData;
               this._pageInfo.totalPage = BAG_MAX_PAGE;
               this.updatePagination();
               this._dropList.init(BagDropList.MAINTYPE_ITEM);
               this._dropList.showCategory(this._sortArr);
               this._itemMenu.hide();
               break;
            case BagTabType.FASHION:
               this._grid = ItemManager.getEquipAvailableCapacity;
               this._currentArr = BagDataManager.fashionData;
               this._pageInfo.totalPage = BAG_MAX_PAGE;
               this.updatePagination();
               this._dropList.init(BagDropList.MAINTYPE_FASHION);
               this._dropList.showCategory(this._sortArr);
               this._itemMenu.hide();
               break;
            case BagTabType.MATERIALS:
               this._grid = this.getMaterialAvailableCapacity;
               this._currentArr = BagDataManager.materialsData;
               pageNum = Math.ceil(this._currentArr.length / this.CONTAIN_SIZE);
               this._pageInfo.totalPage = pageNum < 3 ? 3 : pageNum;
               this.updatePagination();
               this._dropList.init(BagDropList.MAINTYPE_MATERIALS);
               this._dropList.showCategory(this._sortArr);
               this._itemMenu.hide();
               break;
            case BagTabType.LIBAO:
               this._grid = ItemManager.getItemAvailableCapacity;
               this._currentArr = BagDataManager.itemData;
               this._pageInfo.totalPage = BAG_MAX_PAGE;
               this.updatePagination();
               this._dropList.init(BagDropList.LIBAO);
               this._dropList.showCategory(this._sortArr);
               this._itemMenu.hide();
               break;
            case BagTabType.TASK:
               this._grid = ItemManager.getItemAvailableCapacity;
               this._currentArr = BagDataManager.itemData;
               this._pageInfo.totalPage = BAG_MAX_PAGE;
               this.updatePagination();
               this._dropList.init(BagDropList.TASK);
               this._dropList.showCategory(this._sortArr);
               this._itemMenu.hide();
               break;
            case BagTabType.OTHER:
               this._grid = ItemManager.getItemAvailableCapacity;
               this._currentArr = BagDataManager.itemData;
               this._pageInfo.totalPage = BAG_MAX_PAGE;
               this.updatePagination();
               this._dropList.init(BagDropList.OTHER);
               this._dropList.showCategory(this._sortArr);
               this._itemMenu.hide();
               break;
            case BagTabType.SUMMON_EQUIP:
               this._grid = ItemManager.getEquipAvailableCapacity;
               this._currentArr = [];
               data = ItemManager.getPropertyEquipList();
               length = int(data.length);
               for(i = 0; i < length; i++)
               {
                  info = data[i] as SingleEquipInfo;
                  part = uint(ItemXMLInfo.getCatID(info.itemID));
                  if(part == 40)
                  {
                     this._currentArr.push(info);
                  }
               }
               this._pageInfo.totalPage = BAG_MAX_PAGE;
               this.updatePagination();
               this._dropList.init(BagDropList.SUMMON_EQUIP);
               this._dropList.showCategory(this._currentArr);
               this._itemMenu.hide();
         }
      }
      
      private function getMaterialAvailableCapacity() : int
      {
         return 3 * this.CONTAIN_SIZE - BagDataManager.materialsData.length;
      }
      
      public function nextPage() : void
      {
         if(this._pageInfo.currentPage < this._pageInfo.totalPage)
         {
            ++this._pageInfo.currentPage;
            this.updatePagination();
            this.showItemPage(this._pageInfo.currentPage - 1);
         }
      }
      
      public function prevPage() : void
      {
         if(this._pageInfo.currentPage > 1)
         {
            --this._pageInfo.currentPage;
            this.updatePagination();
            this.showItemPage(this._pageInfo.currentPage - 1);
         }
      }
      
      private function showItemPage(pageIndex:int) : void
      {
         this.updateShowItem(this._currentArr.slice(pageIndex * this.CONTAIN_SIZE));
         this.updateLock();
      }
      
      private function updateLock() : void
      {
         var grid:int = this._grid == null ? 0 : int(this._grid());
         var showNum:int = this.pageInfo.currentPage * this.CONTAIN_SIZE - grid - this._currentArr.length;
         for(var i:int = 0; i < this.CONTAIN_SIZE; i++)
         {
            if(this.CONTAIN_SIZE - i <= showNum)
            {
               this._lockMc[i].visible = true;
            }
            else
            {
               this._lockMc[i].visible = false;
            }
         }
      }
      
      public function get pageInfo() : PageInfo
      {
         return this._pageInfo;
      }
      
      public function resetPagination() : void
      {
         this._pageInfo.currentPage = 1;
      }
      
      private function createItemPanel() : void
      {
         var item:BagListItem = null;
         this._bagItemList = new Vector.<BagListItem>(this.CONTAIN_SIZE,true);
         for(var i:int = 0; i < this.CONTAIN_SIZE; i++)
         {
            item = new BagListItem(true);
            item.x = (item.width + 6.25) * int(i % 5);
            item.y = (item.height + 14.4) * int(i / 5);
            this._listContainer.addChild(item);
            this._bagItemList[i] = item;
         }
      }
      
      private function addVipMask() : void
      {
         this._vipMask = new UI_BagPanel_VipMask();
         this._vipMask.mouseEnabled = false;
         this._vipMask.visible = false;
         this._vipMask.x = 413;
         this._vipMask.y = 94;
         this._goBtn = this._vipMask["goBtn"];
         addChild(this._vipMask);
      }
      
      private function gotoURL(event:MouseEvent) : void
      {
         ModuleManager.turnAppModule("VIPPrivilegeContentPanel",AppLanguageDefine.LOAD_MATTER_COLLECTION[2],this);
      }
      
      public function initContent(content:MovieClip) : void
      {
         this._vipContentPanel = content;
         this._vipContentPanel.gotoAndStop(14);
         this._vipContentPanel.x = (LayerManager.stageWidth - 1200) / 2 + 215;
         this._vipContentPanel.y = (LayerManager.stageHeight - 660) / 2 + 140;
         this._vipContentPanel.addEventListener(MouseEvent.CLICK,this.onContentClick);
         LayerManager.topLevel.addChild(this._vipContentPanel);
      }
      
      protected function onContentClick(event:MouseEvent) : void
      {
         var name:String = event.target.name;
         if(name.indexOf("closeContentBtn") != -1)
         {
            this._vipContentPanel.removeEventListener(MouseEvent.CLICK,this.onContentClick);
            DisplayUtil.removeForParent(this._vipContentPanel);
            this._vipContentPanel = null;
            ModuleManager.destroy(ClientConfig.getAppModule("VIPPrivilegeContentPanel"));
         }
      }
      
      private function showVipMask() : void
      {
         this._vipMask.visible = true;
         if(MainManager.actorInfo.isVip)
         {
            this._vipMask.gotoAndStop(2);
         }
         else
         {
            this._vipMask.gotoAndStop(1);
         }
         this._goBtn.addEventListener(MouseEvent.CLICK,this.gotoURL);
      }
      
      private function hideVipMask() : void
      {
         this._vipMask.visible = false;
         this._goBtn.removeEventListener(MouseEvent.CLICK,this.gotoURL);
      }
      
      private function updatePagination() : void
      {
         dispatchEvent(new BagEvent(BagEvent.PAGE_CHANGE));
      }
      
      public function getItemByIndex(index:int) : BagListItem
      {
         return this._bagItemList[index];
      }
      
      private function updateShowItem(data:Array) : void
      {
         var i:int = 0;
         var info:* = undefined;
         var item:BagListItem = null;
         this.clearItemPanel();
         if(data == null)
         {
            return;
         }
         var len:int = Math.min(this._bagItemList.length,data.length);
         for(i = 0; i < len; i++)
         {
            info = data[i];
            item = this._bagItemList[i];
            if(info is SingleEquipInfo)
            {
               item.setEquipInfo(info);
               item.buttonMode = true;
            }
            else if(info is SingleItemInfo)
            {
               item.buttonMode = true;
               item.setItemInfo(info);
               item.addEventListener(MouseEvent.MOUSE_DOWN,this.onItemMouseDown);
            }
            item.addEventListener(MouseEvent.ROLL_OVER,this.onShowItemInfo);
            item.addEventListener(MouseEvent.ROLL_OUT,this.onHideItemInfo);
            item.addEventListener(MouseEvent.CLICK,this.onItemClick);
         }
         this.checkVipMask();
         dispatchEvent(new BagTypeEvent(BagTypeEvent.BAG_DATA_UPDATE,""));
      }
      
      private function checkVipMask() : void
      {
         if(this._pageInfo.currentPage > this._pageInfo.currentAvailableTotalPageNum && this._tabType != BagTabType.MATERIALS)
         {
            this.showVipMask();
         }
         else
         {
            this.hideVipMask();
         }
      }
      
      private function clearItemPanel() : void
      {
         var item:BagListItem = null;
         var len:int = int(this._bagItemList.length);
         for(var i:int = 0; i < len; i++)
         {
            item = this._bagItemList[i];
            item.clear();
            if(item.hasEventListener(MouseEvent.MOUSE_DOWN))
            {
               item.removeEventListener(MouseEvent.MOUSE_DOWN,this.onItemMouseDown);
            }
            item.removeEventListener(MouseEvent.CLICK,this.onItemClick);
            item.removeEventListener(MouseEvent.ROLL_OVER,this.onShowItemInfo);
            item.removeEventListener(MouseEvent.ROLL_OUT,this.onHideItemInfo);
            item.buttonMode = false;
            this._lockMc[i].visible = false;
         }
      }
      
      private function onItemClick(event:MouseEvent) : void
      {
         var itemInfo:SingleItemInfo = null;
         var itemCatlogId:uint = 0;
         var item:BagListItem = event.currentTarget as BagListItem;
         if(item.info == null)
         {
            return;
         }
         var curPoint:Point = item.localToGlobal(new Point(0,0));
         this._itemMenu.x = curPoint.x - this._itemMenu.width / 2 + item.width / 2 - 2;
         this._itemMenu.y = curPoint.y - this._itemMenu.height / 2 + item.height / 2;
         if(event.shiftKey)
         {
            MultiChatPanel.addLink(item.info.itemID);
            return;
         }
         if(item.getRemainCDTime() > 0)
         {
            return;
         }
         ItemInfoTip.hide();
         if(item.info is SingleEquipInfo)
         {
            if(!MapManager.isFightMap && !MapManager.curMapIsTradMap())
            {
               dispatchEvent(new ChangeClothEvent(ChangeClothEvent.PUT_ON,item.info));
            }
            else
            {
               this._itemMenu.setEquipTarget(item.info);
               PopUpManager.container.addChild(this._itemMenu);
            }
         }
         else if(item.info is SingleItemInfo)
         {
            itemInfo = item.info as SingleItemInfo;
            itemCatlogId = uint(ItemXMLInfo.getCatID(itemInfo.itemID));
            if(itemCatlogId != ItemXMLInfo.TASK_CAT || Boolean(ItemXMLInfo.isCanDestory(itemInfo.itemID)))
            {
               if(ItemXMLInfo.isStrengthenMaterial(item.info.itemID))
               {
                  this._itemMenu.setStrengthenMaterialTarget(item.info);
               }
               else
               {
                  this._itemMenu.setItemTarget(item.info);
               }
               PopUpManager.container.addChild(this._itemMenu);
            }
            else
            {
               this._itemMenu.hide();
            }
         }
      }
      
      private function onShowItemInfo(event:MouseEvent) : void
      {
         var wearInfo:SingleEquipInfo = null;
         var wears:Vector.<SingleEquipInfo> = null;
         var info:SingleEquipInfo = null;
         var item:BagListItem = event.currentTarget as BagListItem;
         if(item.info == null)
         {
            return;
         }
         if(item.info is SingleEquipInfo)
         {
            wears = new Vector.<SingleEquipInfo>();
            for each(info in BagDataManager.wearClothData)
            {
               if(info.part == SingleEquipInfo(item.info).part)
               {
                  wears.push(info);
               }
            }
            if(wears.length == 1)
            {
               wearInfo = wears[0];
            }
            else
            {
               while(Boolean(wears.length))
               {
                  info = wears.pop();
                  if(ItemXMLInfo.isMagicWeapon(info.itemID) == false)
                  {
                     wearInfo = info;
                  }
               }
            }
            if(Boolean(wearInfo))
            {
               ItemInfoTip.showEquipCompare(wearInfo,item.info);
            }
            else
            {
               ItemInfoTip.showEquip(item.info);
            }
         }
         else if(item.info is SingleItemInfo)
         {
            ItemInfoTip.setItemIntervalTip(item.info);
         }
         item.overFilter = true;
      }
      
      private function onHideItemInfo(event:MouseEvent) : void
      {
         var item:BagListItem = event.currentTarget as BagListItem;
         ItemInfoTip.hide();
         item.overFilter = false;
      }
      
      private function onItemMouseDown(e:MouseEvent) : void
      {
         var itemInfo:SingleItemInfo = null;
         var bmd:BitmapData = null;
         var data:DragSource = null;
         var keyInfo:KeyInfo = null;
         ItemInfoTip.hide();
         var item:BagListItem = e.currentTarget as BagListItem;
         if(item.info == null)
         {
            return;
         }
         if(this.enabledDrag)
         {
            itemInfo = item.info;
            if(Boolean(itemInfo))
            {
               if(itemInfo.itemID > 0)
               {
                  if(Boolean(item.icon))
                  {
                     bmd = DisplayUtil.copyDisplayAsBmp(item.icon).bitmapData;
                  }
                  data = new DragSource();
                  keyInfo = new KeyInfo();
                  keyInfo.dataID = itemInfo.itemID;
                  keyInfo.lv = ItemXMLInfo.getUserLevel(itemInfo.itemID);
                  keyInfo.type = KeyCodeType.ITEM;
                  data.addData(keyInfo,"ItemInfo");
                  DragManager.doDrag(item,data,bmd);
               }
            }
            return;
         }
      }
      
      private function onEquipSort(e:BagTypeEvent) : void
      {
         var info:SingleEquipInfo = null;
         var part:uint = 0;
         dispatchEvent(new Event(CHANGE_DROP_LIST));
         this._sortArr = e.sorts.split("|");
         if(this._sortArr[0] == "18" || this._sortArr[0] == "19")
         {
            this.myEquipOrNotMyEquip(this._sortArr);
            return;
         }
         var arr:Array = new Array();
         var len:int = int(BagDataManager.clothData.length);
         for(var i:int = 0; i < len; i++)
         {
            info = BagDataManager.clothData[i] as SingleEquipInfo;
            if(int(this._sortArr[0]) == 12)
            {
               if(ItemXMLInfo.getCatID(info.itemID) == ItemXMLInfo.CAT_MAGIC_WEAPON && ItemManager.isAttachedMagicWeapon(info.leftTime) == false)
               {
                  arr.push(info);
               }
            }
            else
            {
               part = uint(ItemXMLInfo.getEquipPart(info.itemID));
               if(this._sortArr.indexOf(part.toString()) != -1)
               {
                  if(ItemXMLInfo.getCatID(info.itemID) != 40 && (ItemXMLInfo.getCatID(info.itemID) != ItemXMLInfo.CAT_MAGIC_WEAPON || ItemManager.isAttachedMagicWeapon(info.leftTime) == false))
                  {
                     arr.push(info);
                  }
               }
            }
         }
         this._currentArr = arr;
         this.adjustPage(arr);
         this.showItemPage(this._pageInfo.currentPage - 1);
         this.updatePagination();
      }
      
      private function onSummonEquipSort(e:BagTypeEvent) : void
      {
         var info:SingleEquipInfo = null;
         var part:uint = 0;
         dispatchEvent(new Event(CHANGE_DROP_LIST));
         var arr:Array = new Array();
         var len:int = int(BagDataManager.clothData.length);
         for(var i:int = 0; i < len; i++)
         {
            info = BagDataManager.clothData[i] as SingleEquipInfo;
            part = uint(ItemXMLInfo.getCatID(info.itemID));
            if(part == 40)
            {
               arr.push(info);
            }
         }
         this._currentArr = arr;
         this.adjustPage(arr);
         this.showItemPage(this._pageInfo.currentPage - 1);
         this.updatePagination();
      }
      
      private function myEquipOrNotMyEquip(sortArr:Array) : void
      {
         var info:SingleEquipInfo = null;
         var role:uint = 0;
         var part:uint = 0;
         this._sortArr = sortArr;
         var myEquip:Array = new Array();
         var notMyEquip:Array = new Array();
         var len:int = int(BagDataManager.clothData.length);
         for(var i:int = 0; i < len; i++)
         {
            info = BagDataManager.clothData[i] as SingleEquipInfo;
            role = uint(ItemXMLInfo.getEquipRole(info.itemID));
            part = uint(ItemXMLInfo.getEquipPart(info.itemID));
            if(MainManager.actorInfo.roleType == role || part == 2 || part == 5 || part == 10)
            {
               myEquip.push(info);
            }
            else if(ItemXMLInfo.getCatID(info.itemID) != 40)
            {
               notMyEquip.push(info);
            }
         }
         if(this._sortArr[0] == "18")
         {
            this._currentArr = myEquip;
            this.adjustPage(myEquip);
         }
         else
         {
            this._currentArr = notMyEquip;
            this.adjustPage(notMyEquip);
         }
         this.showItemPage(this._pageInfo.currentPage - 1);
         this.updatePagination();
      }
      
      private function onItemSort(e:BagTypeEvent) : void
      {
         dispatchEvent(new Event(CHANGE_DROP_LIST));
         this._sortArr = e.sorts.split("|");
         this.showItemSort(this._sortArr);
      }
      
      private function showItemSort(sortArr:Array) : void
      {
         var info:SingleItemInfo = null;
         var part:uint = 0;
         this._sortArr = sortArr;
         var arr:Array = new Array();
         var len:int = int(BagDataManager.itemData.length);
         for(var i:int = 0; i < len; i++)
         {
            info = BagDataManager.itemData[i] as SingleItemInfo;
            part = uint(ItemXMLInfo.getCatID(info.itemID));
            if(this._sortArr.indexOf(part.toString()) != -1)
            {
               arr.push(info);
            }
         }
         this._currentArr = arr;
         this.adjustPage(arr);
         this.showItemPage(this._pageInfo.currentPage - 1);
         this.updatePagination();
      }
      
      private function onMaterialsSort(e:BagTypeEvent) : void
      {
         var info:SingleItemInfo = null;
         var part:uint = 0;
         dispatchEvent(new Event(CHANGE_DROP_LIST));
         this._sortArr = e.sorts.split("|");
         var arr:Array = new Array();
         var len:int = int(BagDataManager.materialsData.length);
         for(var i:int = 0; i < len; i++)
         {
            info = BagDataManager.materialsData[i] as SingleItemInfo;
            part = uint(ItemXMLInfo.getCatID(info.itemID));
            if(this._sortArr.indexOf(part.toString()) != -1)
            {
               arr.push(info);
            }
         }
         this._currentArr = arr;
         this.adjustPage(arr);
         this.showItemPage(this._pageInfo.currentPage - 1);
         this.updatePagination();
      }
      
      private function onFashionSort(event:BagTypeEvent) : void
      {
         var info:SingleEquipInfo = null;
         var part:uint = 0;
         dispatchEvent(new Event(CHANGE_DROP_LIST));
         this._sortArr = event.sorts.split("|");
         if(this._sortArr[0] == "18" || this._sortArr[0] == "19")
         {
            this.myFashionOrNot(this._sortArr);
            return;
         }
         var arr:Array = new Array();
         var len:int = int(BagDataManager.fashionData.length);
         for(var i:int = 0; i < len; i++)
         {
            info = BagDataManager.fashionData[i] as SingleEquipInfo;
            part = uint(ItemXMLInfo.getEquipPart(info.itemID));
            if(this._sortArr.indexOf(part.toString()) != -1)
            {
               arr.push(info);
            }
         }
         this._currentArr = arr;
         this.adjustPage(arr);
         this.showItemPage(this._pageInfo.currentPage - 1);
         this.updatePagination();
      }
      
      private function myFashionOrNot(sortArr:Array) : void
      {
         var info:SingleEquipInfo = null;
         var role:uint = 0;
         var part:uint = 0;
         this._sortArr = sortArr;
         var myEquip:Array = new Array();
         var notMyEquip:Array = new Array();
         var len:int = int(BagDataManager.fashionData.length);
         for(var i:int = 0; i < len; i++)
         {
            info = BagDataManager.fashionData[i] as SingleEquipInfo;
            role = uint(ItemXMLInfo.getEquipRole(info.itemID));
            part = uint(ItemXMLInfo.getEquipPart(info.itemID));
            if(MainManager.actorInfo.roleType == role)
            {
               myEquip.push(info);
            }
            else
            {
               notMyEquip.push(info);
            }
         }
         if(this._sortArr[0] == "18")
         {
            this._currentArr = myEquip;
            this.adjustPage(myEquip);
         }
         else
         {
            this._currentArr = notMyEquip;
            this.adjustPage(notMyEquip);
         }
         this.showItemPage(this._pageInfo.currentPage - 1);
         this.updatePagination();
      }
      
      public function showSearchItems(filterStr:String) : void
      {
         this._currentArr = this.searchItems(filterStr);
         this.adjustPage(this._currentArr);
         this.showItemPage(this._pageInfo.currentPage - 1);
         this.updatePagination();
      }
      
      private function adjustPage(filteredArr:Array) : void
      {
         var len:int = int(filteredArr.length);
         var lastHasItemPageIndex:int = len / this.CONTAIN_SIZE;
         while(this._pageInfo.currentPage - 1 > lastHasItemPageIndex)
         {
            --this._pageInfo.currentPage;
         }
      }
      
      private function addStoreDecorationExchangeListener() : void
      {
         SocketConnection.addCmdListener(CommandID.DAILY_ACTIVITY,this.onActivityExchange);
      }
      
      private function onActivityExchange(evt:SocketEvent) : void
      {
         var awardInfo:DailyActiveAwardInfo = evt.data as DailyActiveAwardInfo;
         var type:uint = uint(awardInfo.type);
         if(type == DailyActivityXMLInfo.TYPE_STORE_DECORATION || type == DailyActivityXMLInfo.TYPE_NEW_YEAR_PRESENT)
         {
            DailyActivityAward.addAward(awardInfo);
         }
      }
      
      private function batchUseHandler(evt:CommEvent) : void
      {
         var info:SingleItemInfo = evt.data as SingleItemInfo;
         AlertManager.showForNumSelectAlert(this.execBatSwap,null,info.itemID);
      }
      
      private function execBatSwap(num:uint, itemID:uint) : void
      {
         var i:int = 0;
         var dummyKeyInfo:KeyInfo = null;
         var batSwapID:uint = 0;
         if(itemID == 2740013)
         {
            if(ItemManager.getItemCount(1700137) < num)
            {
               AlertManager.showSimpleAlert("青铜宝盒钥匙不足，不能开启，可去商城购买哦！",function():void
               {
                  ModuleManager.turnAppModule("ItemBuyPanel","正在加载...",1700137);
               });
               return;
            }
         }
         if(itemID == 2500007)
         {
            for(i = 0; i < num; i++)
            {
               ActivityExchangeCommander.exchange(1219);
            }
            return;
         }
         if(Boolean(ItemManager.BAT_ITEM[itemID]))
         {
            for(i = 0; i < num; i++)
            {
               dummyKeyInfo = new KeyInfo();
               dummyKeyInfo.dataID = itemID;
               KeyItemProcess.exec(MainManager.actorModel,dummyKeyInfo);
            }
         }
         else
         {
            batSwapID = uint(ItemXMLInfo.getBatSwapID(itemID));
            BatSwapManager.execSwap(batSwapID,num);
         }
      }
      
      public function hide() : void
      {
         this.batchUsePanel.visible = false;
         if(Boolean(this._vipContentPanel))
         {
            this._vipContentPanel.removeEventListener(MouseEvent.CLICK,this.onContentClick);
            DisplayUtil.removeForParent(this._vipContentPanel);
            this._vipContentPanel = null;
            ModuleManager.destroy(ClientConfig.getAppModule("VIPPrivilegeContentPanel"));
         }
      }
      
      private function searchItems(filterStr:String) : Array
      {
         var i:int = 0;
         var info:SingleItemInfo = null;
         var eqInfo:SingleEquipInfo = null;
         var itemArr:Array = [];
         var cloths:Array = BagDataManager.clothData.concat(BagDataManager.fashionData);
         var len:int = int(cloths.length);
         for(i = 0; i < len; i++)
         {
            eqInfo = cloths[i] as SingleEquipInfo;
            if(ItemXMLInfo.getName(eqInfo.itemID).indexOf(filterStr) != -1 && ItemManager.isAttachedMagicWeapon(eqInfo.leftTime) == false)
            {
               itemArr.push(eqInfo);
            }
         }
         BagDataManager.requestBagItems();
         len = int(BagDataManager.itemData.length);
         for(i = 0; i < len; i++)
         {
            info = BagDataManager.itemData[i] as SingleItemInfo;
            if(ItemXMLInfo.getName(info.itemID).indexOf(filterStr) != -1)
            {
               itemArr.push(info);
            }
         }
         BagDataManager.requestBagMaterials();
         len = int(BagDataManager.materialsData.length);
         for(i = 0; i < len; i++)
         {
            info = BagDataManager.materialsData[i] as SingleItemInfo;
            if(ItemXMLInfo.getName(info.itemID).indexOf(filterStr) != -1)
            {
               itemArr.push(info);
            }
         }
         BagDataManager.requestBagItems();
         return itemArr;
      }
      
      public function setLockMc(mc:MovieClip) : void
      {
         var lockMc:MovieClip = null;
         this._lockMc = new Vector.<MovieClip>(this.CONTAIN_SIZE,true);
         for(var i:int = 0; i < this.CONTAIN_SIZE; i++)
         {
            lockMc = mc["lock_" + i];
            lockMc.cacheAsBitmap = true;
            lockMc.visible = false;
            this._lockMc[i] = lockMc;
         }
      }
   }
}

