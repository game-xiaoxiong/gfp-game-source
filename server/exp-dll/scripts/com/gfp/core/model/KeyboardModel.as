package com.gfp.core.model
{
   import com.gfp.core.config.xml.RoleXMLInfo;
   import com.gfp.core.info.UserInfo;
   import flash.events.Event;
   
   public class KeyboardModel extends HiddenModel
   {
      
      public function KeyboardModel(param1:UserInfo)
      {
         super(param1,0);
      }
      
      override protected function onAddedStage(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddedStage);
         this.clickEnabled = false;
         this.mouseEnabled = false;
         if(RoleXMLInfo.isKeyboardType(_info.roleType))
         {
            setHeadUI();
         }
      }
   }
}

