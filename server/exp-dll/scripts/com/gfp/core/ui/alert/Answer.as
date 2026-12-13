package com.gfp.core.ui.alert
{
   import com.gfp.core.manager.alert.AlertInfo;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   
   public class Answer extends BaseAlert
   {
      
      private var _cancelBtn:SimpleButton;
      
      public function Answer(param1:AlertInfo)
      {
         super(param1,"UI_Answer");
         this._cancelBtn = _sprite["cancelBtn"];
      }
      
      override public function show() : void
      {
         super.show();
         this._cancelBtn.addEventListener(MouseEvent.CLICK,onCancel);
      }
      
      override public function hide() : void
      {
         super.hide();
         this._cancelBtn.removeEventListener(MouseEvent.CLICK,onCancel);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this._cancelBtn = null;
      }
   }
}

