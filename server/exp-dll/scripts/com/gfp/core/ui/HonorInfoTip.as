package com.gfp.core.ui
{
   import com.gfp.core.config.xml.GloryXMLInfo;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.UIManager;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import org.taomee.utils.DisplayUtil;
   
   public class HonorInfoTip
   {
      
      private static var _panel:Sprite;
      
      private static var _panelHeight:Number;
      
      private static const COLOR_RED:uint = 16711680;
      
      public function HonorInfoTip()
      {
         super();
      }
      
      public static function show(param1:uint, param2:Boolean = false) : void
      {
         hide();
         if(!_panel)
         {
            _panel = UIManager.getSprite("Tip_HonorItem");
            _panel.mouseChildren = false;
            _panel.mouseEnabled = false;
         }
         if(_panel == null || GloryXMLInfo.getHonorInfo(param1) == null)
         {
            return;
         }
         onMouseMove(null);
         LayerManager.topLevel.addChild(_panel);
         LayerManager.stage.addEventListener(MouseEvent.MOUSE_MOVE,onMouseMove);
      }
      
      public static function hide() : void
      {
         LayerManager.stage.removeEventListener(MouseEvent.MOUSE_MOVE,onMouseMove);
         if(_panel)
         {
            DisplayUtil.removeForParent(_panel);
            _panel.filters = [];
            _panel = null;
         }
      }
      
      private static function onMouseMove(param1:MouseEvent) : void
      {
         if(LayerManager.stage.mouseX + _panel.width + 15 >= LayerManager.stageWidth)
         {
            _panel.x = LayerManager.stageWidth - _panel.width;
         }
         else
         {
            _panel.x = LayerManager.stage.mouseX + 15;
         }
         if(LayerManager.stage.mouseY + _panel.height + 15 >= LayerManager.stageHeight)
         {
            _panel.y = LayerManager.stageHeight - _panel.height;
         }
         else
         {
            _panel.y = LayerManager.stage.mouseY + 15;
         }
      }
   }
}

