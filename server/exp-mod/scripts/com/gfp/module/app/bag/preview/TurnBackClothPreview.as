package com.gfp.module.app.bag.preview
{
   import com.gfp.app.user.PreviewItem;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.utils.EquipPart;
   import flash.events.MouseEvent;
   import org.taomee.ds.HashMap;
   
   public class TurnBackClothPreview extends BagClothPreview
   {
      
      public function TurnBackClothPreview()
      {
         super();
         _mainUI = new UI_TurnBackClothPreview();
         _slotHash = new HashMap();
         var item:PreviewItem = new PreviewItem();
         item.x = 290.5;
         item.y = 2;
         _mainUI.addChild(item);
         _slotHash.add(EquipPart.FASHION_CLOTH,item);
         item = new PreviewItem();
         item.x = 2.5;
         item.y = 229;
         _mainUI.addChild(item);
         _slotHash.add(EquipPart.FASHION_WEAPON,item);
         item = new PreviewItem();
         item.x = 2.5;
         item.y = 59;
         _mainUI.addChild(item);
         _slotHash.add(EquipPart.FASHION_BACKGROUND,item);
         item = new PreviewItem();
         item.x = 290.5;
         item.y = 228;
         _mainUI.addChild(item);
         _slotHash.add(EquipPart.FASHION_WING,item);
         addChild(_mainUI);
      }
      
      override protected function setSlot(info:SingleEquipInfo) : void
      {
         super.setSlot(info);
         this.updateDes();
      }
      
      override protected function itemClickHandler(e:MouseEvent) : void
      {
         super.itemClickHandler(e);
         this.updateDes();
      }
      
      private function updateDes() : void
      {
         var item:PreviewItem = null;
         var info:SingleEquipInfo = null;
         var desStr:String = "";
         var items:Array = _slotHash.getValues();
         for each(item in items)
         {
            info = item.info;
            if(Boolean(info))
            {
               desStr += TurnBackFashionPropertyUtil.getEquipPropertyDes(info) + "\n";
            }
         }
      }
   }
}

