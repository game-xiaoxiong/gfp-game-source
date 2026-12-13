package com.gfp.module.app.bag.preview
{
   import com.gfp.app.user.PreviewItem;
   import com.gfp.core.utils.EquipPart;
   import org.taomee.ds.HashMap;
   
   public class FashionClothPreview extends BagClothPreview
   {
      
      public function FashionClothPreview()
      {
         var item:PreviewItem = null;
         var index:int = 0;
         super();
         _mainUI = new UI_FashionClothPreview();
         _slotHash = new HashMap();
         var posIndex:Array = [EquipPart.FASHION_HEAD,EquipPart.FASHION_CLOTH,EquipPart.FASHION_HAND,EquipPart.FASHION_BELT,EquipPart.FASHION_WEAPON,EquipPart.FASHION_PANTS,EquipPart.FASHION_WING,EquipPart.FASHION_SHOES];
         for(var i:int = int(EquipPart.FASHION_HEAD); i <= EquipPart.FASHION_SHOES; i++)
         {
            item = new PreviewItem();
            index = posIndex.indexOf(i);
            item.x = 2 + index % 2 * (238 + 50);
            item.y = 2 + uint(index / 2) * (49.5 + 7);
            _mainUI.addChild(item);
            _slotHash.add(i,item);
         }
         addChild(_mainUI);
      }
   }
}

