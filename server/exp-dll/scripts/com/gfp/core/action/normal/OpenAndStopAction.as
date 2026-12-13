package com.gfp.core.action.normal
{
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.config.xml.ActionXMLInfo;
   
   public class OpenAndStopAction extends BaseAction
   {
      
      public function OpenAndStopAction()
      {
         super(ActionXMLInfo.getInfo(40011),false);
      }
   }
}

