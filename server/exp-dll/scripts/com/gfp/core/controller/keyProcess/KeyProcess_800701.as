package com.gfp.core.controller.keyProcess
{
   import com.gfp.core.action.constants.ActionType;
   import com.gfp.core.action.keyboard.KeySkillProcess;
   import com.gfp.core.controller.keyProcess.core.IKeyProcess;
   import com.gfp.core.info.KeyInfo;
   import com.gfp.core.info.fight.SkillInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.CDManager;
   import com.gfp.core.manager.KeyManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.SkillManager;
   import com.gfp.core.ui.alert.TextAlert;
   
   public class KeyProcess_800701 implements IKeyProcess
   {
      
      protected var LIYA_SKILLS:Array = [[800702,800703,800704,800705],[800706,800707,800708,800709]];
      
      public function KeyProcess_800701()
      {
         super();
      }
      
      public function processKeyDown(param1:KeyInfo) : Boolean
      {
         var _loc2_:Vector.<KeyInfo> = null;
         var _loc3_:Vector.<KeyInfo> = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:SkillInfo = null;
         var _loc7_:KeyInfo = null;
         if(MainManager.actorModel.h > 0)
         {
            return true;
         }
         if(MainManager.actorModel.actionManager.hasTypes(ActionType.SKILL))
         {
            return true;
         }
         if(CDManager.skillCD.cdContains(param1.dataID))
         {
            TextAlert.show(CoreLanguageDefine.TEXTALERT_MSG_ARR[0]);
            return true;
         }
         KeySkillProcess.exec(MainManager.actorModel,param1,true,KeySkillProcess.liyaChangeSkillState == 0 ? 130016 : 0);
         if(KeySkillProcess.liyaChangeSkillState == 1)
         {
            KeyManager.upDateSkillQuickKeys(MainManager.actorInfo.skills);
         }
         else
         {
            _loc2_ = MainManager.actorInfo.skills;
            _loc3_ = new Vector.<KeyInfo>();
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc5_ = int(this.LIYA_SKILLS[0].indexOf(_loc2_[_loc4_].dataID));
               if(_loc5_ != -1)
               {
                  _loc6_ = SkillManager.getSkillInfo(this.LIYA_SKILLS[1][_loc5_]);
                  _loc7_ = new KeyInfo();
                  _loc7_.code = _loc2_[_loc4_].code;
                  _loc7_.funcID = _loc2_[_loc4_].funcID;
                  _loc7_.name = _loc2_[_loc4_].name;
                  _loc7_.type = _loc2_[_loc4_].type;
                  _loc7_.dataID = this.LIYA_SKILLS[1][_loc5_];
                  _loc7_.lv = _loc6_ ? _loc6_.lv : 10;
                  _loc3_.push(_loc7_);
               }
               else
               {
                  _loc3_.push(_loc2_[_loc4_]);
               }
               _loc4_++;
            }
            KeyManager.upDateSkillQuickKeys(_loc3_);
         }
         KeySkillProcess.liyaChangeSkillState = KeySkillProcess.liyaChangeSkillState ? 0 : 1;
         return true;
      }
      
      public function processKeyUp(param1:KeyInfo) : Boolean
      {
         KeyProcessManager.instance.deactive(param1);
         return true;
      }
   }
}

