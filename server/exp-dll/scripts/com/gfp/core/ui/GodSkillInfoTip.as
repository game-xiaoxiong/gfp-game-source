package com.gfp.core.ui
{
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.info.fight.SkillInfo;
   import com.gfp.core.manager.LayerManager;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import org.taomee.utils.DisplayUtil;
   
   public class GodSkillInfoTip
   {
      
      private static var _panel:Sprite;
      
      public function GodSkillInfoTip()
      {
         super();
      }
      
      public static function show(param1:SkillInfo) : void
      {
         hide();
         if(!_panel)
         {
            _panel = new Tip_GodSkillTipPanel();
            _panel.mouseChildren = false;
            _panel.mouseEnabled = false;
         }
         _panel["nameTxt"].text = SkillXMLInfo.getName(param1.id);
         _panel["lvTxt"].text = param1.lv.toString();
         _panel["effectTxt"].text = "　　" + SkillXMLInfo.getLevelInfo(param1.id,param1.lv).desc;
         updateTipPosition();
         LayerManager.topLevel.addChild(_panel);
         LayerManager.stage.addEventListener(MouseEvent.MOUSE_MOVE,onMouseMove);
      }
      
      private static function onMouseMove(param1:MouseEvent) : void
      {
         updateTipPosition();
      }
      
      private static function updateTipPosition() : void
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
      
      public static function hide() : void
      {
         LayerManager.stage.removeEventListener(MouseEvent.MOUSE_MOVE,onMouseMove);
         if(_panel)
         {
            DisplayUtil.removeForParent(_panel);
            _panel = null;
         }
      }
   }
}

