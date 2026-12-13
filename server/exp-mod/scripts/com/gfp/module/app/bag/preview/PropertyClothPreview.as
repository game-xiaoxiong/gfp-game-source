package com.gfp.module.app.bag.preview
{
   import com.gfp.app.user.PreviewItem;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.manager.ActivityExchangeTimesManager;
   import com.gfp.core.manager.ItemManager;
   import com.gfp.core.manager.ModuleManager;
   import com.gfp.core.model.AppModel;
   import com.gfp.core.utils.EquipPart;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import org.taomee.ds.HashMap;
   
   public class PropertyClothPreview extends BagClothPreview
   {
      
      private static const RECORED_ENABLED_MAGIC_WEAPON_ID:int = 12431;
      
      private var _magicWeaponContainer:Sprite;
      
      private var _magicWeapon:PreviewItem;
      
      public function PropertyClothPreview(magicWeaponContainer:Sprite)
      {
         var item:PreviewItem = null;
         var index:int = 0;
         super();
         this._magicWeaponContainer = magicWeaponContainer;
         _mainUI = new UI_PropertyClothPreview();
         _slotHash = new HashMap();
         var posIndex:Array = [EquipPart.HEAD,EquipPart.CLOTH,EquipPart.NECKLACK,EquipPart.BELT,EquipPart.HAND,EquipPart.PANTS,EquipPart.RING,EquipPart.SHOE,EquipPart.WEAPON,EquipPart.DECORA];
         for(var i:int = int(EquipPart.HEAD); i <= EquipPart.DECORA; i++)
         {
            item = new PreviewItem();
            index = posIndex.indexOf(i);
            item.x = 2 + index % 2 * (238 + 50);
            item.y = 2 + uint(index / 2) * (49.5 + 7);
            _mainUI.addChild(item);
            _slotHash.add(i,item);
         }
         addChild(_mainUI);
         this._magicWeapon = new PreviewItem();
         this._magicWeaponContainer.addChild(this._magicWeapon);
         this._magicWeapon.x = 8;
         this._magicWeapon.y = 8;
         this._magicWeaponContainer["attachBtn"].addEventListener(MouseEvent.CLICK,this.attachHandle);
      }
      
      protected function attachHandle(event:MouseEvent) : void
      {
         ModuleManager.turnAppModule("MagicWeaponAttachPanel");
         var module:AppModel = ModuleManager.getModule(ClientConfig.getAppModule("BagPanel"),"");
         if(Boolean(module))
         {
            module.hide();
         }
      }
      
      override public function initCloth() : void
      {
         var magicWeaponInfo:SingleEquipInfo = null;
         this._magicWeapon.clear();
         var enabledMagicWeaponID:int = int(ActivityExchangeTimesManager.getTimes(RECORED_ENABLED_MAGIC_WEAPON_ID));
         if(Boolean(enabledMagicWeaponID))
         {
            magicWeaponInfo = ItemManager.getEquipByleftTime(enabledMagicWeaponID);
            if(Boolean(magicWeaponInfo))
            {
               this._magicWeapon.setInfo(magicWeaponInfo);
            }
         }
         super.initCloth();
      }
      
      override public function destroy() : void
      {
         this._magicWeaponContainer["attachBtn"].removeEventListener(MouseEvent.CLICK,this.attachHandle);
         this._magicWeapon.destroy();
         super.destroy();
      }
   }
}

