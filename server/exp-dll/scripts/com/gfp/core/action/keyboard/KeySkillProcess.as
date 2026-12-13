package com.gfp.core.action.keyboard
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.normal.SkillAction;
   import com.gfp.core.config.xml.ActionXMLInfo;
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.info.KeyInfo;
   import com.gfp.core.info.SkillStateInfo;
   import com.gfp.core.info.fight.SkillLevelInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.CDManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.SkillStateManager;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.ui.alert.TextAlert;
   import com.gfp.core.xmlconfig.SkillStateXMLInfo;
   
   public class KeySkillProcess
   {
      
      public static var liyaChangeSkillState:int;
      
      private static var _ignoredKey:KeyInfo;
      
      public function KeySkillProcess()
      {
         super();
      }
      
      public static function exec(param1:IActionSprite, param2:KeyInfo, param3:Boolean = true, param4:int = 0) : void
      {
         if(Boolean(param2.dataID) && !param2.isVisual)
         {
            exeSkill(param1,param2,param3,param4);
         }
      }
      
      private static function exeSkill(param1:IActionSprite, param2:KeyInfo, param3:Boolean = true, param4:int = 0) : void
      {
         var _loc7_:uint = 0;
         var _loc8_:ActionInfo = null;
         var _loc9_:uint = 0;
         var _loc10_:SkillAction = null;
         if(SkillXMLInfo.getType(param2.dataID) == 1)
         {
            return;
         }
         if(MainManager.actorModel.buffManager.isHaveSkillUnableBuff())
         {
            TextAlert.show(CoreLanguageDefine.TEXTALERT_MSG_ARR[7]);
            return;
         }
         if(MainManager.actorModel.buffManager.ishasBuff(326))
         {
            TextAlert.show("未受到无人可挡特性，无法释放技能");
            return;
         }
         var _loc5_:SkillStateInfo = SkillStateXMLInfo.getInfo(param2.dataID);
         if((Boolean(_loc5_)) && SkillStateManager.getInstance().getValue(param2.dataID) < _loc5_.needValue)
         {
            return;
         }
         var _loc6_:SkillLevelInfo = SkillXMLInfo.getLevelInfo(param2.dataID,param2.lv);
         if(_loc6_)
         {
            if(SkillXMLInfo.caculateMP(param2.dataID,param2.lv) > param1.getMP())
            {
               TextAlert.show(CoreLanguageDefine.TEXTALERT_MSG_ARR[1]);
               return;
            }
            if(_loc6_.hp > param1.getHP())
            {
               TextAlert.show(CoreLanguageDefine.TEXTALERT_MSG_ARR[2]);
               return;
            }
            if(CDManager.skillCD.cdContains(param2.dataID))
            {
               TextAlert.show(CoreLanguageDefine.TEXTALERT_MSG_ARR[0]);
               return;
            }
            if(CDManager.skillCD.runContains())
            {
               _ignoredKey = param2;
               TextAlert.show(CoreLanguageDefine.TEXTALERT_MSG_ARR[0]);
               return;
            }
            _loc7_ = param4 > 0 ? uint(param4) : _loc6_.actionID;
            if(_loc7_)
            {
               _loc8_ = ActionXMLInfo.getInfo(_loc7_);
               if(_loc8_)
               {
                  _loc8_.skillID = param2.dataID;
                  _loc8_.skillLv = param2.lv;
                  _loc8_.publicCDTime = _loc6_.duration;
                  _loc8_.cdTime = _loc6_.cd;
                  _loc8_.depHP = _loc6_.hp;
                  _loc9_ = _loc6_.mp;
                  _loc8_.depMP = _loc9_;
                  _loc10_ = new SkillAction(_loc8_,_loc6_,param1.getTroop(),MainManager.roleType,param3);
                  param1.execAction(_loc10_);
                  _ignoredKey = null;
               }
            }
         }
      }
      
      public static function get ignoredKey() : KeyInfo
      {
         return _ignoredKey;
      }
      
      public static function clearIgnoredKey() : void
      {
         _ignoredKey = null;
      }
   }
}

