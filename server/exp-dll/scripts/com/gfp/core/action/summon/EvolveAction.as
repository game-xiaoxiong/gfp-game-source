package com.gfp.core.action.summon
{
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.config.xml.ActionXMLInfo;
   import com.gfp.core.manager.FocusManager;
   
   public class EvolveAction extends BaseAction
   {
      
      public function EvolveAction()
      {
         super(ActionXMLInfo.getInfo(10015),isNet);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         FocusManager.setDefaultFocus();
      }
   }
}

