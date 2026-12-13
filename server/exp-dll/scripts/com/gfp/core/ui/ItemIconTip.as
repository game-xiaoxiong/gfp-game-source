package com.gfp.core.ui
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class ItemIconTip extends ItemIcon
   {
      
      private var mEquip:SingleEquipInfo;
      
      public var itemId:int;
      
      public function ItemIconTip(param1:Boolean = false, param2:uint = 44, param3:uint = 44, param4:String = "", param5:Boolean = false)
      {
         super(param1,param2,param3,param4,param5);
         addEventListener(Event.REMOVED_FROM_STAGE,this.$onRemoveFromStage);
      }
      
      override public function setID(param1:uint, param2:uint = 0, param3:uint = 0, param4:uint = 0, param5:uint = 0, param6:uint = 0, param7:uint = 0, param8:uint = 0, param9:uint = 0) : void
      {
         super.setID(param1,param2,param3,param4,param5,param6,param7,param8,param9);
         this.itemId = param1;
         addEventListener(MouseEvent.MOUSE_OVER,this.$onMouseOver);
      }
      
      public function setEquipInfo(param1:SingleEquipInfo) : void
      {
         this.setID(param1.itemID,param1.leftTime,param1.strengthenLV,param1.qualityLevel,param1.part,param1.level,param1.skillID,param1.skillRate);
      }
      
      public function setEquip(param1:SingleEquipInfo) : void
      {
         this.setEquipInfo(param1);
         this.mEquip = param1;
      }
      
      override public function get equipInfo() : SingleEquipInfo
      {
         if(this.mEquip)
         {
            return this.mEquip;
         }
         return super.equipInfo;
      }
      
      protected function $onMouseOut(param1:MouseEvent) : void
      {
         removeEventListener(MouseEvent.MOUSE_OUT,this.$onMouseOut);
         ItemInfoTip.hide();
      }
      
      protected function $onRemoveFromStage(param1:Event) : void
      {
         removeEventListener(Event.REMOVED_FROM_STAGE,this.$onRemoveFromStage);
         ItemInfoTip.hide();
      }
      
      protected function $onMouseOver(param1:MouseEvent) : void
      {
         addEventListener(MouseEvent.MOUSE_OUT,this.$onMouseOut);
         if(ItemXMLInfo.isEquipt(itemID) || ItemXMLInfo.isFashionEquip(itemID))
         {
            ItemInfoTip.showEquip(this.equipInfo);
         }
         else
         {
            ItemInfoTip.showItem(itemInfo);
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeEventListener(MouseEvent.MOUSE_OVER,this.$onMouseOver);
         removeEventListener(MouseEvent.MOUSE_OUT,this.$onMouseOut);
         removeEventListener(Event.REMOVED_FROM_STAGE,this.$onRemoveFromStage);
      }
   }
}

