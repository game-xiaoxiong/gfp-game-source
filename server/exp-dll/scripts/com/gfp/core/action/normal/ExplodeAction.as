package com.gfp.core.action.normal
{
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.config.xml.ActionXMLInfo;
   
   public class ExplodeAction extends BaseAction
   {
      
      public function ExplodeAction()
      {
         super(ActionXMLInfo.getInfo(40013),false);
      }
   }
}

