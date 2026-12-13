package com.gfp.core.ui.alert
{
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.manager.alert.AlertInfo;
   import flash.display.Sprite;
   
   public class ItemAlert extends Alert
   {
      
      public function ItemAlert(param1:AlertInfo)
      {
         super(param1);
      }
      
      override protected function onLoadIcon(param1:SwfInfo) : void
      {
         _icon = param1.content as Sprite;
         _icon.mouseChildren = false;
         _icon.mouseEnabled = false;
         _sprite.addChild(_icon);
         _icon.x = (_sprite.width - _icon.width) / 2;
         _icon.y = 100;
      }
   }
}

