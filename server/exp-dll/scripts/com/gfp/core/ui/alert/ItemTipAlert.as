package com.gfp.core.ui.alert
{
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.manager.alert.AlertInfo;
   import com.gfp.core.ui.ItemIcon;
   import com.gfp.core.ui.ItemInfoTip;
   import flash.events.MouseEvent;
   
   public class ItemTipAlert extends Alert
   {
      
      private var icon:ItemIcon;
      
      private var iconID:uint;
      
      public function ItemTipAlert(param1:AlertInfo)
      {
         super(param1);
      }
      
      override protected function onLoadIcon(param1:SwfInfo) : void
      {
         var _loc2_:int = param1.url.indexOf("n") + 2;
         var _loc3_:int = param1.url.indexOf(".");
         this.iconID = uint(param1.url.substring(_loc2_,_loc3_));
         this.icon = new ItemIcon();
         this.icon.setID(this.iconID);
         _sprite.addChild(this.icon);
         this.icon.x = (_sprite.width - this.icon.width) / 2;
         this.icon.y = 100;
         this.icon.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.icon.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         ItemInfoTip.setItemIntervalTip(this.icon.itemInfo);
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         ItemInfoTip.hide();
      }
   }
}

