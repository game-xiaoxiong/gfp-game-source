package com.gfp.module.app.bag.preview
{
   import com.gfp.app.user.PreviewItem;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.language.ModuleLanguageDefine;
   import com.gfp.core.manager.AlertManager;
   import com.gfp.core.manager.ItemManager;
   import com.gfp.module.app.bag.BagDataManager;
   import com.gfp.module.app.bag.events.ChangeClothEvent;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import org.taomee.ds.HashMap;
   import org.taomee.utils.DisplayUtil;
   
   public class BagClothPreview extends Sprite
   {
      
      protected var _mainUI:Sprite;
      
      protected var _slotHash:HashMap;
      
      public function BagClothPreview()
      {
         super();
      }
      
      private function addEvent() : void
      {
         var item:PreviewItem = null;
         var items:Array = this._slotHash.getValues();
         for each(item in items)
         {
            item.addEventListener(MouseEvent.CLICK,this.itemClickHandler);
         }
      }
      
      public function initCloth() : void
      {
         var item:PreviewItem = null;
         var cloths:Array = null;
         var info:SingleEquipInfo = null;
         this.addEvent();
         var items:Array = this._slotHash.getValues();
         for each(item in items)
         {
            item.clear();
         }
         cloths = BagDataManager.wearAllEquip;
         for each(info in cloths)
         {
            this.setSlot(info);
         }
      }
      
      protected function setSlot(info:SingleEquipInfo) : void
      {
         var item:PreviewItem = null;
         if(this._slotHash.containsKey(info.part))
         {
            item = this._slotHash.getValue(info.part);
            item.clear();
            item.setInfo(info);
         }
      }
      
      public function changeCloth(equipInfo:SingleEquipInfo) : void
      {
         var oldInfo:SingleEquipInfo = this.getEquipInfoByPart(equipInfo.part);
         if(Boolean(oldInfo))
         {
            BagDataManager.putOffCloth(oldInfo);
         }
         BagDataManager.putOnCloth(equipInfo);
         this.setSlot(equipInfo);
      }
      
      protected function itemClickHandler(e:MouseEvent) : void
      {
         var item:PreviewItem = e.currentTarget as PreviewItem;
         var info:SingleEquipInfo = item.info;
         if(info == null)
         {
            return;
         }
         if(ItemManager.getEquipAvailableCapacity() < 1)
         {
            AlertManager.showSimpleAlarm(ModuleLanguageDefine.BAG_FULL);
            return;
         }
         item.clear();
         BagDataManager.putOffCloth(info);
         dispatchEvent(new ChangeClothEvent(ChangeClothEvent.TAKE_OFF,info));
      }
      
      public function getEquipInfoByPart(part:uint) : SingleEquipInfo
      {
         var item:PreviewItem = this._slotHash.getValue(part);
         if(Boolean(item))
         {
            return item.info;
         }
         return null;
      }
      
      public function destroy() : void
      {
         var key:uint = 0;
         var item:PreviewItem = null;
         var keys:Array = this._slotHash.getKeys();
         for each(key in keys)
         {
            item = this._slotHash.remove(key);
            item.removeEventListener(MouseEvent.CLICK,this.itemClickHandler);
            DisplayUtil.removeForParent(item);
            item.destroy();
            item = null;
         }
      }
   }
}

