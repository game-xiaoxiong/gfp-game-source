package com.gfp.core.ui.alert
{
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.manager.alert.AlertInfo;
   import flash.display.Sprite;
   
   public class TaskReciveAlarm extends BaseAlert
   {
      
      public function TaskReciveAlarm(param1:AlertInfo)
      {
         super(param1,"UI_Task_Alarm");
      }
      
      override protected function onLoadIcon(param1:SwfInfo) : void
      {
         _icon = param1.content as Sprite;
         _icon.mouseChildren = false;
         _icon.mouseEnabled = false;
         _sprite.addChild(_icon);
         _icon.x = 70;
         _icon.y = 45;
      }
   }
}

