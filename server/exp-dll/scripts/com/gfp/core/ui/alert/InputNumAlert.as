package com.gfp.core.ui.alert
{
   import com.gfp.core.manager.FocusManager;
   import com.gfp.core.manager.alert.AlertInfo;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class InputNumAlert extends BaseAlert
   {
      
      private var _inputNumTxt:TextField;
      
      private var _cancelBtn:SimpleButton;
      
      public function InputNumAlert(param1:AlertInfo)
      {
         super(param1,"UI_Input_Alert");
         this._inputNumTxt = _sprite["inputNumTxt"];
         if(param1.isNumberInput)
         {
            this._inputNumTxt.restrict = "0-9";
         }
         this._cancelBtn = _sprite["cancelBtn"];
         this._inputNumTxt.maxChars = param1.maxInputChar;
      }
      
      override protected function onApply(param1:MouseEvent) : void
      {
         this.hide();
         if(_info.applyFun != null)
         {
            _info.applyFun(this._inputNumTxt.text);
         }
         dispatchEvent(new Event(Event.CLOSE));
      }
      
      override public function show() : void
      {
         super.show();
         FocusManager.setFocus(this._inputNumTxt);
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

