package com.gfp.core.ui.alert
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.alert.AlertInfo;
   import com.gfp.core.ui.ItemIcon;
   import com.gfp.core.ui.ItemInfoTip;
   import flash.events.MouseEvent;
   
   public class EquipTipAlert extends Alert
   {
      
      private var icon:ItemIcon;
      
      private var equipInfo:SingleEquipInfo;
      
      private var isStrentthen:Boolean = false;
      
      public function EquipTipAlert(param1:AlertInfo)
      {
         super(param1);
         this.equipInfo = param1.data as SingleEquipInfo;
         var _loc2_:uint = this.equipInfo.itemID;
         this.icon = new ItemIcon();
         this.icon.setID(_loc2_);
         _sprite.addChild(this.icon);
         this.icon.x = (_sprite.width - this.icon.width) / 2;
         this.icon.y = 100;
         this.icon.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.icon.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         if(this.equipInfo.strengthenLV != 0)
         {
            this.isStrentthen = true;
         }
      }
      
      override public function show() : void
      {
         super.show();
         _txt.y = 40;
         if(this.isStrentthen)
         {
            _txt.htmlText = CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[15] + CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[25] + this.equipInfo.strengthenLV.toString() + CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[26] + ItemXMLInfo.getName(this.equipInfo.itemID) + CoreLanguageDefine.ITEMMANAGER_CHARACTER_COLLECTION[14];
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         ItemInfoTip.setEquipIntervalTip(this.icon.equipInfo,MainManager.actorInfo);
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         ItemInfoTip.hide();
      }
   }
}

