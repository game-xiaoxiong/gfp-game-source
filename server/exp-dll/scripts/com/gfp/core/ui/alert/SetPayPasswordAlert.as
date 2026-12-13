package com.gfp.core.ui.alert
{
   import com.gfp.core.manager.alert.AlertInfo;
   import com.gfp.core.utils.WebURLUtil;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class SetPayPasswordAlert extends BaseAlert
   {
      
      private var _getPwdBtn:SimpleButton;
      
      public function SetPayPasswordAlert(param1:AlertInfo)
      {
         super(param1,"UI_SetPayPasswordAlert");
         this._getPwdBtn = _sprite["getPwdBtn"];
      }
      
      override public function show() : void
      {
         super.show();
         this._getPwdBtn.addEventListener(MouseEvent.CLICK,this.onGetPwdBtn);
      }
      
      override public function hide() : void
      {
         super.hide();
         this._getPwdBtn.removeEventListener(MouseEvent.CLICK,this.onGetPwdBtn);
      }
      
      private function onGetPwdBtn(param1:Event) : void
      {
         WebURLUtil.intance.navigatePayFoget();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this._getPwdBtn = null;
      }
   }
}

