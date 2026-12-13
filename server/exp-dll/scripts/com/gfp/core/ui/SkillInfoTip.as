package com.gfp.core.ui
{
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.formula.OperatorManager;
   import com.gfp.core.info.fight.SkillConfigInfo;
   import com.gfp.core.info.fight.SkillInfo;
   import com.gfp.core.info.fight.SkillLevelInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.UIManager;
   import com.gfp.core.utils.TextFormatUtil;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import org.taomee.utils.DisplayUtil;
   
   public class SkillInfoTip
   {
      
      private static var _info:SkillInfo;
      
      private static var _panel:Sprite;
      
      private static var _panelHeight:Number;
      
      private static const COLOR_RED:uint = 16711680;
      
      public function SkillInfoTip()
      {
         super();
      }
      
      public static function show(param1:SkillInfo, param2:Boolean = false) : void
      {
         var _loc6_:int = 0;
         hide();
         _info = param1;
         if(!_panel)
         {
            _panel = UIManager.getSprite("Tip_SkillTipPanel");
            _panel["keyName"].visible = false;
            _panel.mouseChildren = false;
            _panel.mouseEnabled = false;
         }
         var _loc3_:SkillConfigInfo = SkillXMLInfo.getInfo(_info.id);
         var _loc4_:SkillLevelInfo = SkillXMLInfo.getLevelInfo(_info.id,_info.lv);
         var _loc5_:SkillLevelInfo = SkillXMLInfo.getLevelInfo(_info.id,_info.lv + 1);
         if(_loc3_ == null)
         {
            return;
         }
         if(_info.lv == 0)
         {
            _panel["nameTxt"].htmlText = _loc3_.name;
            _panel["titleLvTxt"].htmlText = "LV." + (_info.lv + 1);
            if(MainManager.actorInfo.lv < _loc4_.useLv)
            {
               _panel["lvTxt"].htmlText = "学习等级：" + TextFormatUtil.getColorText("" + _loc4_.useLv,COLOR_RED);
            }
            else
            {
               _panel["lvTxt"].htmlText = "学习等级：" + _loc4_.useLv;
            }
            _panel["mpTxt"].htmlText = getCaculateMP(_info.id,_info.lv + 1) + "MP";
            _panel["cdTxt"].htmlText = _loc4_.cd / 1000 + CoreLanguageDefine.SKILL_TIPS_ARR[0];
            _panel["effectTxt"].htmlText = "    " + OperatorManager.substitute(_loc4_.desc,{
               "dodge":MainManager.actorInfo.dodgeRate,
               "atk":MainManager.actorInfo.atk,
               "agility":MainManager.actorInfo.agility,
               "quality":MainManager.actorInfo.bodyQuality,
               "stamina":MainManager.actorInfo.stamina,
               "def":MainManager.actorInfo.defRate,
               "hit":MainManager.actorInfo.hitRate,
               "crit":MainManager.actorInfo.critRate,
               "hp":MainManager.actorInfo.hp,
               "mp":MainManager.actorInfo.mp
            });
            if(_loc3_.preSkill)
            {
               if(SkillXMLInfo.canLearnSkill(_info.id) && SkillXMLInfo.getType(_info.id) != 1)
               {
                  _panel["alertTxt"].htmlText = CoreLanguageDefine.SKILL_TIPS_ARR[1];
               }
               else
               {
                  _panel["alertTxt"].htmlText = TextFormatUtil.substitute(CoreLanguageDefine.SKILL_TIPS_ARR[2],SkillXMLInfo.getName(_loc3_.preSkill[0]) + _loc3_.preSkill[1]);
               }
            }
            else
            {
               _panel["alertTxt"].htmlText = "";
            }
            _panel["learnTxt"].htmlText = TextFormatUtil.getColorText(CoreLanguageDefine.SKILL_TIPS_ARR[3],COLOR_RED);
            _panel["owndamageTxt"].htmlText = SkillXMLInfo.getOwnDamage(_info.id,_info.lv + 1) + "%";
            _panel["adddamageTxt"].htmlText = SkillXMLInfo.getAddDamage(_info.id,_info.lv + 1);
            _panel["skillPointCountLabel"].visible = false;
            _panel["itemCountLabel"].visible = false;
         }
         else
         {
            if(Boolean(_loc5_) && SkillXMLInfo.canLearnNext(_info.id,_info.lv))
            {
               _panel["nameTxt"].htmlText = _loc3_.name;
               _panel["titleLvTxt"].htmlText = "LV." + _info.lv + "-" + TextFormatUtil.getColorText("" + (_info.lv + 1),COLOR_RED);
               _panel["lvTxt"].htmlText = "学习等级：" + _loc4_.useLv;
               _panel["mpTxt"].htmlText = getCaculateMP(_info.id,_info.lv) + "-" + TextFormatUtil.getColorText(getCaculateMP(_info.id,_info.lv + 1) + "MP",COLOR_RED);
               _panel["cdTxt"].htmlText = _loc4_.cd / 1000 + CoreLanguageDefine.SKILL_TIPS_ARR[0];
               _panel["effectTxt"].htmlText = "    " + OperatorManager.substitute(_loc4_.desc,{
                  "dodge":MainManager.actorInfo.dodgeRate,
                  "atk":MainManager.actorInfo.atk,
                  "agility":MainManager.actorInfo.agility,
                  "quality":MainManager.actorInfo.bodyQuality,
                  "stamina":MainManager.actorInfo.stamina,
                  "def":MainManager.actorInfo.defRate,
                  "hit":MainManager.actorInfo.hitRate,
                  "crit":MainManager.actorInfo.critRate,
                  "hp":MainManager.actorInfo.hp,
                  "mp":MainManager.actorInfo.mp
               });
               _panel["alertTxt"].htmlText = CoreLanguageDefine.SKILL_TIPS_ARR[4];
               _panel["learnTxt"].htmlText = CoreLanguageDefine.SKILL_TIPS_ARR[5];
               _panel["owndamageTxt"].htmlText = SkillXMLInfo.getOwnDamage(_info.id,_info.lv) + "%-" + TextFormatUtil.getColorText(SkillXMLInfo.getOwnDamage(_info.id,_info.lv + 1) + "%",COLOR_RED);
               _panel["adddamageTxt"].htmlText = SkillXMLInfo.getAddDamage(_info.id,_info.lv) + "-" + TextFormatUtil.getColorText(SkillXMLInfo.getAddDamage(_info.id,_info.lv + 1).toString(),COLOR_RED);
            }
            else
            {
               _panel["nameTxt"].htmlText = _loc3_.name;
               _panel["titleLvTxt"].htmlText = "LV." + _info.lv;
               _panel["mpTxt"].htmlText = getCaculateMP(_info.id,_info.lv) + "MP";
               _panel["cdTxt"].htmlText = _loc4_.cd / 1000 + CoreLanguageDefine.SKILL_TIPS_ARR[0];
               _panel["effectTxt"].htmlText = "    " + OperatorManager.substitute(_loc4_.desc,{
                  "dodge":MainManager.actorInfo.dodgeRate,
                  "atk":MainManager.actorInfo.atk,
                  "agility":MainManager.actorInfo.agility,
                  "quality":MainManager.actorInfo.bodyQuality,
                  "stamina":MainManager.actorInfo.stamina,
                  "def":MainManager.actorInfo.defRate,
                  "hit":MainManager.actorInfo.hitRate,
                  "crit":MainManager.actorInfo.critRate,
                  "hp":MainManager.actorInfo.hp,
                  "mp":MainManager.actorInfo.mp
               });
               _panel["alertTxt"].htmlText = "";
               _panel["learnTxt"].htmlText = CoreLanguageDefine.SKILL_TIPS_ARR[5];
               _panel["owndamageTxt"].htmlText = SkillXMLInfo.getOwnDamage(_info.id,_info.lv) + "%";
               _panel["adddamageTxt"].htmlText = SkillXMLInfo.getAddDamage(_info.id,_info.lv);
               _panel["skillPointCountLabel"].visible = false;
               _panel["itemCountLabel"].visible = false;
            }
            _panel["lvTxt"].htmlText = _loc5_ ? "学习等级：" + _loc5_.useLv : "";
         }
         _panel["itemCountLabel"].visible = false;
         if(_loc5_)
         {
            _panel["skillPointCountLabel"].visible = true;
            _loc6_ = _loc5_.costSkillPoint;
            _panel["skillPointCountLabel"].htmlText = "<font color=\'#" + (_loc6_ <= MainManager.actorInfo.silverCoin ? "00FF00" : "FF0000") + "\'>需要银锭：" + _loc6_ + "</font>";
            _panel["alertTxt"].htmlText = _loc6_ < MainManager.actorInfo.silverCoin ? CoreLanguageDefine.SKILL_TIPS_ARR[4] : "";
         }
         else
         {
            _panel["skillPointCountLabel"].visible = false;
            _panel["alertTxt"].htmlText = "";
            _panel["titleLvTxt"].htmlText = "LV." + _info.lv;
         }
         if(_panel["skillPointCountLabel"].visible)
         {
            _panel["alertTxt"].y = _panel["skillPointCountLabel"].y + 20;
         }
         else
         {
            _panel["alertTxt"].y = _panel["skillPointCountLabel"].y;
         }
         _panel["bgMC"].height = _panel["alertTxt"].y + 25;
         onMouseMove(null);
         LayerManager.topLevel.addChild(_panel);
         LayerManager.stage.addEventListener(MouseEvent.MOUSE_MOVE,onMouseMove);
      }
      
      public static function summonShow(param1:SkillInfo, param2:Boolean = false) : void
      {
         hide();
         _info = param1;
         if(!_panel)
         {
            _panel = UIManager.getSprite("Summon_Tip_SkillTipPanel");
            _panel.mouseChildren = false;
            _panel.mouseEnabled = false;
         }
         var _loc3_:SkillConfigInfo = SkillXMLInfo.getInfo(_info.id);
         var _loc4_:SkillLevelInfo = SkillXMLInfo.getLevelInfo(_info.id,1);
         if(_loc3_ == null)
         {
            return;
         }
         _panel["nameTxt"].htmlText = _loc3_.name;
         _panel["titleLvTxt"].htmlText = "LV." + _info.lv;
         _panel["effectTxt"].htmlText = "    " + OperatorManager.substitute(_loc4_.desc,{
            "dodge":MainManager.actorInfo.dodgeRate,
            "agility":MainManager.actorInfo.agility,
            "quality":MainManager.actorInfo.bodyQuality,
            "stamina":MainManager.actorInfo.stamina,
            "hp":MainManager.actorInfo.hp,
            "mp":MainManager.actorInfo.mp
         });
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
      
      private static function getCaculateMP(param1:uint, param2:uint) : String
      {
         return SkillXMLInfo.caculateMP(param1,param2).toString();
      }
   }
}

