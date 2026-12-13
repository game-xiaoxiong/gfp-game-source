package com.gfp.core.ui
{
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.info.fight.SkillConfigInfo;
   import com.gfp.core.info.fight.SkillInfo;
   import com.gfp.core.info.fight.SkillLevelInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.UIManager;
   import com.gfp.core.utils.TextFormatUtil;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import org.taomee.utils.DisplayUtil;
   
   public class SummonSkillInfoTip
   {
      
      private static var _panel:Sprite;
      
      public function SummonSkillInfoTip()
      {
         super();
      }
      
      public static function show(param1:SkillInfo, param2:int, param3:Boolean = false) : void
      {
         hide();
         if(!_panel)
         {
            _panel = UIManager.getSprite("Tip_SummonSkillTipPanel");
            _panel.mouseChildren = false;
            _panel.mouseEnabled = false;
         }
         var _loc4_:SkillConfigInfo = SkillXMLInfo.getInfo(param1.id);
         var _loc5_:int = 0;
         if(param2 >= param1.useLv + 10)
         {
            _loc5_ = 10;
         }
         else
         {
            _loc5_ = param2 - param1.useLv + 1;
         }
         var _loc6_:SkillLevelInfo = _loc4_.levels.getValue(_loc5_);
         if(_loc4_ == null || _loc6_ == null)
         {
            return;
         }
         _panel["nameTxt"].text = _loc4_.name;
         _panel["lvTxt"].text = TextFormatUtil.substitute(CoreLanguageDefine.SKILL_TIPS_ARR[6],_loc6_.lv.toString());
         _panel["effectTxt"].text = "　　" + _loc6_.desc;
         if(param3)
         {
            _panel["switchTxt"].visible = true;
            _panel["bgMC"].height = 118;
         }
         else
         {
            _panel["switchTxt"].visible = false;
            _panel["bgMC"].height = 100;
         }
         updateTipPosition();
         LayerManager.topLevel.addChild(_panel);
         LayerManager.stage.addEventListener(MouseEvent.MOUSE_MOVE,onMouseMove);
      }
      
      public static function summonShow(param1:SkillInfo, param2:String, param3:String, param4:String) : void
      {
         hide();
         if(!_panel)
         {
            _panel = UIManager.getSprite("Tip_SummonSkillTipPanel");
            _panel.mouseChildren = false;
            _panel.mouseEnabled = false;
         }
         var _loc5_:SkillConfigInfo = SkillXMLInfo.getInfo(param1.id);
         var _loc6_:int = 0;
         var _loc7_:SkillLevelInfo = _loc5_.levels.getValue(_loc6_);
         if(_loc5_ == null)
         {
            return;
         }
         _panel["nameTxt"].text = _loc5_.name;
         _panel["effectTxt"].text = "　　" + param3;
         _panel["lvTxt"].text = param2;
         _panel["mpTxt"].text = param4;
         _panel["switchTxt"].visible = false;
         _panel["bgMC"].height = 100;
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

