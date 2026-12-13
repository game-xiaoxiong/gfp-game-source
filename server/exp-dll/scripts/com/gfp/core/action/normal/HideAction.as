package com.gfp.core.action.normal
{
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.config.xml.ActionXMLInfo;
   
   public class HideAction extends BaseAction
   {
      
      public function HideAction(param1:Boolean = false)
      {
         super(ActionXMLInfo.getInfo(10032),param1);
      }
   }
}

