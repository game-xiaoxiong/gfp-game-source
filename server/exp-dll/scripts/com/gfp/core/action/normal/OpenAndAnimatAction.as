package com.gfp.core.action.normal
{
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.config.xml.ActionXMLInfo;
   
   public class OpenAndAnimatAction extends BaseAction
   {
      
      public function OpenAndAnimatAction()
      {
         super(ActionXMLInfo.getInfo(40012),false);
      }
   }
}

