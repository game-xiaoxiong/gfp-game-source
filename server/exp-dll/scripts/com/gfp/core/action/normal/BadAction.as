package com.gfp.core.action.normal
{
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.config.xml.ActionXMLInfo;
   
   public class BadAction extends BaseAction
   {
      
      public function BadAction()
      {
         super(ActionXMLInfo.getInfo(40005),false);
      }
   }
}

