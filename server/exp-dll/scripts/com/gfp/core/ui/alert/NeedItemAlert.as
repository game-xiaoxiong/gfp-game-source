package com.gfp.core.ui.alert
{
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.manager.ItemManager;
   import com.gfp.core.manager.alert.AlertInfo;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class NeedItemAlert extends Alert
   {
      
      private var _itemID:int;
      
      private var _buyHandle:Function;
      
      public function NeedItemAlert(param1:AlertInfo)
      {
         this._itemID = param1.data.itemID;
         this._buyHandle = param1.data.buyCallback;
         param1.classItem = UI_NeedItemAlert;
         param1.iconURL = ClientConfig.getItemIcon(this._itemID);
         super(param1);
      }
      
      override public function show() : void
      {
         super.show();
         _sprite["buyBtn"].addEventListener(MouseEvent.CLICK,this.buyHandle);
         _sprite["itemCountLabel"].text = ItemManager.getItemCount(this._itemID) + "";
      }
      
      override protected function onLoadIcon(param1:SwfInfo) : void
      {
         super.onLoadIcon(param1);
         _icon.x = 160;
         _icon.y = 71;
         _sprite.addChild(_sprite["itemCountLabel"]);
      }
      
      private function buyHandle(param1:MouseEvent) : void
      {
         if(this._buyHandle != null)
         {
            this._buyHandle();
            hide();
            dispatchEvent(new Event(Event.CLOSE));
         }
      }
   }
}

