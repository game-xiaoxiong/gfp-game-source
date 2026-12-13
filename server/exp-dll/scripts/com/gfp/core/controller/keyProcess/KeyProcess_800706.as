package com.gfp.core.controller.keyProcess
{
   import com.gfp.core.action.keyboard.KeySkillProcess;
   import com.gfp.core.controller.keyProcess.core.IKeyProcess;
   import com.gfp.core.info.KeyInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.CDManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.ui.alert.TextAlert;
   
   public class KeyProcess_800706 implements IKeyProcess
   {
      
      protected var _startSeconds:int;
      
      public function KeyProcess_800706()
      {
         super();
      }
      
      public function processKeyDown(param1:KeyInfo) : Boolean
      {
         if(CDManager.skillCD.cdContains(param1.dataID))
         {
            TextAlert.show(CoreLanguageDefine.TEXTALERT_MSG_ARR[0]);
            return true;
         }
         KeySkillProcess.exec(MainManager.actorModel,param1,true);
         return true;
      }
      
      public function processKeyUp(param1:KeyInfo) : Boolean
      {
         return false;
      }
   }
}

