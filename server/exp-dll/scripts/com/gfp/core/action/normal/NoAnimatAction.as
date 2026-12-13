package com.gfp.core.action.normal
{
   import com.gfp.core.config.xml.ActionXMLInfo;
   
   public class NoAnimatAction extends StandAction
   {
      
      public function NoAnimatAction()
      {
         super(false,false);
         _info = ActionXMLInfo.getInfo(10014);
      }
   }
}

