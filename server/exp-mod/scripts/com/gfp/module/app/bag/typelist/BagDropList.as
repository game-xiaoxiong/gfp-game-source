package com.gfp.module.app.bag.typelist
{
   import com.gfp.module.app.bag.events.BagTypeEvent;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import org.taomee.utils.DisplayUtil;
   
   public class BagDropList extends Sprite
   {
      
      public static const MAINTYPE_EQUIP:uint = 1;
      
      public static const MAINTYPE_ITEM:uint = 2;
      
      public static const MAINTYPE_MATERIALS:uint = 4;
      
      public static const MAINTYPE_FASHION:uint = 5;
      
      public static const LIBAO:uint = 999;
      
      public static const TASK:uint = 7;
      
      public static const OTHER:uint = 6;
      
      public static const SUMMON_EQUIP:uint = 8;
      
      private var _mainType:uint;
      
      private var _mainBtn:UI_DropList_MainBtn3;
      
      private var _mainList:UI_DropList_List;
      
      private var _listContainer:Sprite;
      
      private var _equipTypesSort:Array;
      
      private var _equipTypesSelected:Array = [new EquipSort_9(),new EquipSort_1(),new EquipSort_2(),new EquipSort_3(),new EquipSort_4(),new EquipSort_5(),new EquipSort_6(),new EquipSort_7(),new EquipSort_20(),new EquipSort_8(),new EquipSort_18(),new EquipSort_19()];
      
      private var _equipTypes:Array = ["0|1|2|3|4|5|6|7|8|9|10|11","1","3","4","6","7","8","9","12","2|5|10","18","19"];
      
      private var _itemTypesSort:Array;
      
      private var _itemTypesSelected:Array = [new EquipSort_9()];
      
      private var _itemTypes:Array = ["13"];
      
      private var _libaoTypesSort:Array;
      
      private var _libaoypesSelected:Array = [new EquipSort_9()];
      
      private var _libaoTypes:Array = ["25"];
      
      private var _otherTypesSort:Array;
      
      private var _otherTypesSelected:Array = [new EquipSort_9()];
      
      private var _otherTypes:Array = ["12|15|16|17|18|19|20|21|22|23|24|25|26|27"];
      
      private var _taskTypesSort:Array;
      
      private var _taskTypesSelected:Array = [new EquipSort_9()];
      
      private var _taskTypes:Array = ["14"];
      
      private var _materialsTypesSort:Array;
      
      private var _materialsTypesSelected:Array = [new EquipSort_9()];
      
      private var _materialsTypes:Array = ["15|17"];
      
      private var _fashionTypesSort:Array;
      
      private var _fashionTypesSelected:Array = [new EquipSort_9(),new EquipSort_1(),new EquipSort_2(),new EquipSort_3(),new EquipSort_4(),new EquipSort_5(),new EquipSort_6(),new EquipSort_7(),new EquipSort_10(),new EquipSort_18(),new EquipSort_19()];
      
      private var _fashionTypes:Array = ["21|22|23|24|25|26|27|28|29","21","22","23","25","26","27","28","24","18","19"];
      
      private var _summonTypesSort:Array;
      
      private var _summonTypesSelected:Array = [new EquipSort_9()];
      
      private var _summonTypes:Array = ["40"];
      
      private var _selectedItem:Sprite;
      
      public function BagDropList()
      {
         super();
         this._mainBtn = new UI_DropList_MainBtn3();
         this._mainBtn.buttonMode = true;
         addChild(this._mainBtn);
         this._mainList = new UI_DropList_List();
         this._listContainer = new Sprite();
         this._listContainer.x = 2;
         this._listContainer.y = 4;
         this._mainList.addChild(this._listContainer);
         this._equipTypesSort = [];
         this._equipTypesSort.push(new BagDropListItem(new EquipSort_9()));
         this._equipTypesSort.push(new BagDropListItem(new EquipSort_1()));
         this._equipTypesSort.push(new BagDropListItem(new EquipSort_2()));
         this._equipTypesSort.push(new BagDropListItem(new EquipSort_3()));
         this._equipTypesSort.push(new BagDropListItem(new EquipSort_4()));
         this._equipTypesSort.push(new BagDropListItem(new EquipSort_5()));
         this._equipTypesSort.push(new BagDropListItem(new EquipSort_6()));
         this._equipTypesSort.push(new BagDropListItem(new EquipSort_7()));
         this._equipTypesSort.push(new BagDropListItem(new EquipSort_20()));
         this._equipTypesSort.push(new BagDropListItem(new EquipSort_8()));
         this._equipTypesSort.push(new BagDropListItem(new EquipSort_18()));
         this._equipTypesSort.push(new BagDropListItem(new EquipSort_19()));
         this._itemTypesSort = [];
         this._itemTypesSort.push(new BagDropListItem(new EquipSort_9()));
         this._libaoTypesSort = [];
         this._libaoTypesSort.push(new BagDropListItem(new EquipSort_9()));
         this._otherTypesSort = [];
         this._otherTypesSort.push(new BagDropListItem(new EquipSort_9()));
         this._taskTypesSort = [];
         this._taskTypesSort.push(new BagDropListItem(new EquipSort_9()));
         this._summonTypesSort = [];
         this._summonTypesSort.push(new BagDropListItem(new EquipSort_9()));
         this._materialsTypesSort = [];
         this._materialsTypesSort.push(new BagDropListItem(new EquipSort_9()));
         this._fashionTypesSort = [];
         this._fashionTypesSort.push(new BagDropListItem(new EquipSort_9()));
         this._fashionTypesSort.push(new BagDropListItem(new EquipSort_1()));
         this._fashionTypesSort.push(new BagDropListItem(new EquipSort_2()));
         this._fashionTypesSort.push(new BagDropListItem(new EquipSort_3()));
         this._fashionTypesSort.push(new BagDropListItem(new EquipSort_4()));
         this._fashionTypesSort.push(new BagDropListItem(new EquipSort_5()));
         this._fashionTypesSort.push(new BagDropListItem(new EquipSort_6()));
         this._fashionTypesSort.push(new BagDropListItem(new EquipSort_7()));
         this._fashionTypesSort.push(new BagDropListItem(new EquipSort_10()));
         this._fashionTypesSort.push(new BagDropListItem(new EquipSort_18()));
         this._fashionTypesSort.push(new BagDropListItem(new EquipSort_19()));
         this._mainBtn.addEventListener(MouseEvent.CLICK,this.onDropBtnClick);
      }
      
      public function init(mainType:uint) : void
      {
         this.clear();
         this._mainType = mainType;
         if(mainType == MAINTYPE_EQUIP)
         {
            this.setupEquipList();
         }
         else if(mainType == LIBAO)
         {
            this.setupLiBaoList();
         }
         else if(mainType == OTHER)
         {
            this.setupOtherList();
         }
         else if(mainType == TASK)
         {
            this.setupTaskList();
         }
         else if(mainType == MAINTYPE_ITEM)
         {
            this.setupItemList();
         }
         else if(mainType == MAINTYPE_MATERIALS)
         {
            this.setupMaterials();
         }
         else if(mainType == MAINTYPE_FASHION)
         {
            this.setupFashions();
         }
         else if(mainType == SUMMON_EQUIP)
         {
            this.setupSummonEquip();
         }
         this._mainList.bgMC.height = this._listContainer.height + 11;
      }
      
      public function showCategory(sortArr:Array) : void
      {
         if(Boolean(this._selectedItem) && Boolean(this._selectedItem.parent))
         {
            DisplayUtil.removeForParent(this._selectedItem);
         }
         var index:int = 0;
         if(this._mainType == MAINTYPE_EQUIP)
         {
            index = this.findSortArrIndex(this._equipTypes,sortArr);
            index = index >= 0 ? index : 0;
            this._selectedItem = this._equipTypesSelected[index];
            dispatchEvent(new BagTypeEvent(BagTypeEvent.EQUIP_SELECT,this._equipTypes[index]));
         }
         else if(this._mainType == MAINTYPE_ITEM)
         {
            index = this.findSortArrIndex(this._itemTypes,sortArr);
            index = index >= 0 ? index : 0;
            this._selectedItem = this._itemTypesSelected[index];
            dispatchEvent(new BagTypeEvent(BagTypeEvent.ITEM_SELECT,this._itemTypes[index]));
         }
         else if(this._mainType == LIBAO)
         {
            index = this.findSortArrIndex(this._libaoTypes,sortArr);
            index = index >= 0 ? index : 0;
            this._selectedItem = this._libaoypesSelected[index];
            dispatchEvent(new BagTypeEvent(BagTypeEvent.ITEM_SELECT,this._libaoTypes[index]));
         }
         else if(this._mainType == TASK)
         {
            index = this.findSortArrIndex(this._taskTypes,sortArr);
            index = index >= 0 ? index : 0;
            this._selectedItem = this._taskTypesSelected[index];
            dispatchEvent(new BagTypeEvent(BagTypeEvent.ITEM_SELECT,this._taskTypes[index]));
         }
         else if(this._mainType == OTHER)
         {
            index = this.findSortArrIndex(this._otherTypes,sortArr);
            index = index >= 0 ? index : 0;
            this._selectedItem = this._otherTypesSelected[index];
            dispatchEvent(new BagTypeEvent(BagTypeEvent.ITEM_SELECT,this._otherTypes[index]));
         }
         else if(this._mainType == MAINTYPE_MATERIALS)
         {
            index = this.findSortArrIndex(this._equipTypes,sortArr);
            index = index >= 0 ? index : 0;
            this._selectedItem = this._materialsTypesSelected[0];
            dispatchEvent(new BagTypeEvent(BagTypeEvent.MATERIALS_SELECT,this._materialsTypes[0]));
         }
         else if(this._mainType == MAINTYPE_FASHION)
         {
            index = this.findSortArrIndex(this._fashionTypes,sortArr);
            index = index >= 0 ? index : 0;
            this._selectedItem = this._fashionTypesSelected[index];
            dispatchEvent(new BagTypeEvent(BagTypeEvent.FASHION_SELECT,this._fashionTypes[index]));
         }
         else if(this._mainType == SUMMON_EQUIP)
         {
            index = this.findSortArrIndex(this._summonTypes,sortArr);
            index = index >= 0 ? index : 0;
            this._selectedItem = this._summonTypesSelected[index];
            dispatchEvent(new BagTypeEvent(BagTypeEvent.SUMMON_EQUIP_SELECT,this._summonTypes[index]));
         }
         this.removeEvent();
         DisplayUtil.removeForParent(this._mainList);
         this._selectedItem.x = -78;
         this._selectedItem.y = 3;
         this._selectedItem.scaleX = 1.1;
         this._selectedItem.scaleY = 1.1;
         this._mainBtn.addChild(this._selectedItem);
      }
      
      private function findSortArrIndex(typeArr:Array, sortArr:Array) : int
      {
         var result:int = -1;
         var sortStr:String = sortArr.join("|");
         var len:int = int(typeArr.length);
         for(var i:int = 0; i < len; i++)
         {
            if(sortStr == typeArr[i])
            {
               result = i;
               break;
            }
         }
         return result;
      }
      
      private function clear() : void
      {
         while(this._listContainer.numChildren > 0)
         {
            this._listContainer.removeChildAt(0);
         }
      }
      
      private function setupEquipList() : void
      {
         var item:BagDropListItem = null;
         var len:int = int(this._equipTypesSort.length);
         for(var i:int = 0; i < len; i++)
         {
            item = this._equipTypesSort[i];
            item.y = 28 * i;
            this._listContainer.addChild(item);
         }
      }
      
      private function setupItemList() : void
      {
         var item:BagDropListItem = null;
         var len:int = int(this._itemTypesSort.length);
         for(var i:int = 0; i < len; i++)
         {
            item = this._itemTypesSort[i];
            item.y = 28 * i;
            this._listContainer.addChild(item);
         }
      }
      
      private function setupLiBaoList() : void
      {
         var item:BagDropListItem = null;
         var len:int = int(this._libaoTypesSort.length);
         for(var i:int = 0; i < len; i++)
         {
            item = this._libaoTypesSort[i];
            item.y = 28 * i;
            this._listContainer.addChild(item);
         }
      }
      
      private function setupOtherList() : void
      {
         var item:BagDropListItem = null;
         var len:int = int(this._otherTypesSort.length);
         for(var i:int = 0; i < len; i++)
         {
            item = this._otherTypesSort[i];
            item.y = 28 * i;
            this._listContainer.addChild(item);
         }
      }
      
      private function setupTaskList() : void
      {
         var item:BagDropListItem = null;
         var len:int = int(this._taskTypesSort.length);
         for(var i:int = 0; i < len; i++)
         {
            item = this._taskTypesSort[i];
            item.y = 28 * i;
            this._listContainer.addChild(item);
         }
      }
      
      private function setupMaterials() : void
      {
         var item:BagDropListItem = null;
         var len:int = int(this._materialsTypesSort.length);
         for(var i:int = 0; i < len; i++)
         {
            item = this._itemTypesSort[i];
            item.y = 28 * i;
            this._listContainer.addChild(item);
         }
      }
      
      private function setupFashions() : void
      {
         var item:BagDropListItem = null;
         var len:int = int(this._fashionTypesSort.length);
         for(var i:int = 0; i < len; i++)
         {
            item = this._fashionTypesSort[i];
            item.y = 28 * i;
            this._listContainer.addChild(item);
         }
      }
      
      private function setupSummonEquip() : void
      {
         var item:BagDropListItem = null;
         var len:int = int(this._summonTypesSort.length);
         for(var i:int = 0; i < len; i++)
         {
            item = this._fashionTypesSort[i];
            item.y = 28 * i;
            this._listContainer.addChild(item);
         }
      }
      
      private function onDropBtnClick(e:MouseEvent) : void
      {
         if(Boolean(this._mainList.parent))
         {
            this.removeEvent();
            DisplayUtil.removeForParent(this._mainList);
         }
         else
         {
            this.addEvent();
            this._mainList.x = -83;
            this._mainList.y = 22;
            addChildAt(this._mainList,0);
         }
      }
      
      private function addEvent() : void
      {
         var item:BagDropListItem = null;
         var len:int = this._listContainer.numChildren;
         for(var i:int = 0; i < len; i++)
         {
            item = this._listContainer.getChildAt(i) as BagDropListItem;
            item.addEventListener(MouseEvent.CLICK,this.onItemSelected);
         }
      }
      
      private function removeEvent() : void
      {
         var item:BagDropListItem = null;
         var len:int = this._listContainer.numChildren;
         for(var i:int = 0; i < len; i++)
         {
            item = this._listContainer.getChildAt(i) as BagDropListItem;
            item.removeEventListener(MouseEvent.CLICK,this.onItemSelected);
         }
      }
      
      private function onItemSelected(e:MouseEvent) : void
      {
         var index:int = 0;
         if(Boolean(this._selectedItem) && Boolean(this._selectedItem.parent))
         {
            DisplayUtil.removeForParent(this._selectedItem);
         }
         var item:BagDropListItem = e.currentTarget as BagDropListItem;
         if(this._mainType == MAINTYPE_EQUIP)
         {
            index = this._equipTypesSort.indexOf(item);
            this._selectedItem = this._equipTypesSelected[index];
            dispatchEvent(new BagTypeEvent(BagTypeEvent.EQUIP_SELECT,this._equipTypes[index]));
         }
         else if(this._mainType == MAINTYPE_ITEM)
         {
            index = this._itemTypesSort.indexOf(item);
            this._selectedItem = this._itemTypesSelected[index];
            dispatchEvent(new BagTypeEvent(BagTypeEvent.ITEM_SELECT,this._itemTypes[index]));
         }
         else if(this._mainType == LIBAO)
         {
            index = this._libaoTypesSort.indexOf(item);
            this._selectedItem = this._libaoypesSelected[index];
            dispatchEvent(new BagTypeEvent(BagTypeEvent.ITEM_SELECT,this._libaoTypes[index]));
         }
         else if(this._mainType == OTHER)
         {
            index = this._otherTypesSort.indexOf(item);
            this._selectedItem = this._otherTypesSelected[index];
            dispatchEvent(new BagTypeEvent(BagTypeEvent.ITEM_SELECT,this._otherTypes[index]));
         }
         else if(this._mainType == TASK)
         {
            index = this._taskTypesSort.indexOf(item);
            this._selectedItem = this._taskTypesSelected[index];
            dispatchEvent(new BagTypeEvent(BagTypeEvent.ITEM_SELECT,this._taskTypes[index]));
         }
         else if(this._mainType == MAINTYPE_MATERIALS)
         {
            index = this._materialsTypesSort.indexOf(item);
            this._selectedItem = this._materialsTypesSelected[0];
            dispatchEvent(new BagTypeEvent(BagTypeEvent.MATERIALS_SELECT,this._materialsTypes[0]));
         }
         else if(this._mainType == MAINTYPE_FASHION)
         {
            index = this._fashionTypesSort.indexOf(item);
            this._selectedItem = this._fashionTypesSelected[index];
            dispatchEvent(new BagTypeEvent(BagTypeEvent.FASHION_SELECT,this._fashionTypes[index]));
         }
         this.removeEvent();
         DisplayUtil.removeForParent(this._mainList);
         this._selectedItem.x = -78;
         this._selectedItem.y = 3;
         this._selectedItem.scaleX = 1.1;
         this._selectedItem.scaleY = 1.1;
         this._mainBtn.addChild(this._selectedItem);
      }
      
      public function destroy() : void
      {
         this._mainBtn.removeEventListener(MouseEvent.CLICK,this.onDropBtnClick);
      }
   }
}

