package com.gfp.core.ui.alert
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.manager.FocusManager;
   import com.gfp.core.manager.ItemManager;
   import com.gfp.core.manager.alert.AlertInfo;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.FocusEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class NumSelectAlert extends BaseAlert
   {
      
      private var _maxNum:uint = 2147483647;
      
      private var _inputNumTxt:TextField;
      
      private var _cancelBtn:SimpleButton;
      
      private var _leftBtn:SimpleButton;
      
      private var _rightBtn:SimpleButton;
      
      private var _value:uint;
      
      private var _enableAjust:Boolean;
      
      public function NumSelectAlert(param1:AlertInfo)
      {
         super(param1,"UI_NumSelect_Alert");
         this._inputNumTxt = _sprite["num_txt"];
         this._cancelBtn = _sprite["cancelBtn"];
         this._leftBtn = _sprite["up_btn"];
         this._rightBtn = _sprite["next_btn"];
         this._inputNumTxt.maxChars = param1.maxInputChar;
         this._inputNumTxt.restrict = "0-9";
         this._enableAjust = param1.enableAjust;
         var _loc2_:uint = uint(int(param1.data));
         if(ItemXMLInfo.hasItem(_loc2_))
         {
            this._maxNum = ItemManager.getItemCount(_loc2_);
            if(_loc2_ == 2740013)
            {
               this._maxNum = Math.min(ItemManager.getItemCount(_loc2_),ItemManager.getItemCount(1700137));
            }
            if(ItemManager.BAT_ITEM[_loc2_])
            {
               this._maxNum = Math.min(this._maxNum,99);
            }
            this._inputNumTxt.text = this._maxNum.toString();
            if(param1.forceMaxCount > 0 && param1.forceMaxCount <= this._maxNum)
            {
               this._maxNum = param1.forceMaxCount;
               this._inputNumTxt.text = this._maxNum.toString();
            }
            if(param1.enableAjust)
            {
               this._maxNum = ItemManager.getItemCount(_loc2_);
            }
         }
         else
         {
            this._maxNum = param1.forceMaxCount;
            this._inputNumTxt.text = this._maxNum.toString();
         }
         this._value = uint(this._inputNumTxt.text);
         this._leftBtn.addEventListener(MouseEvent.CLICK,this.onNumLess);
         this._rightBtn.addEventListener(MouseEvent.CLICK,this.onNumAdd);
         this._inputNumTxt.addEventListener(FocusEvent.FOCUS_OUT,this.onNumFocusOut);
         this._inputNumTxt.addEventListener(Event.CHANGE,this.onTextInput);
      }
      
      private function onNumLess(param1:Event) : void
      {
         this._value = uint(this._inputNumTxt.text);
         --this._value;
         if(this._value < 1)
         {
            this._value = 1;
         }
         if(this._value > this._maxNum)
         {
            if(this._enableAjust == false)
            {
               this._value = this._maxNum;
            }
         }
         this._inputNumTxt.text = this._value.toString();
      }
      
      private function onNumAdd(param1:Event) : void
      {
         this._value = uint(this._inputNumTxt.text);
         ++this._value;
         if(this._value > this._maxNum)
         {
            if(this._enableAjust == false)
            {
               this._value = this._maxNum;
            }
         }
         this._inputNumTxt.text = this._value.toString();
      }
      
      private function onNumFocusOut(param1:FocusEvent) : void
      {
         this._value = uint(this._inputNumTxt.text);
         if(this._value < 1)
         {
            this._value = 1;
         }
         if(this._value > this._maxNum)
         {
            if(this._enableAjust == false)
            {
               this._value = this._maxNum;
            }
         }
         this._inputNumTxt.text = this._value.toString();
      }
      
      private function onTextInput(param1:Event) : void
      {
         this._value = uint(this._inputNumTxt.text);
         if(this._value < 1)
         {
            this._value = 1;
         }
         if(this._value > this._maxNum)
         {
            if(this._enableAjust == false)
            {
               this._value = this._maxNum;
            }
         }
         this._inputNumTxt.text = this._value.toString();
      }
      
      override protected function onApply(param1:MouseEvent) : void
      {
         var _loc2_:Array = null;
         this.hide();
         if(_info.applyFun != null)
         {
            _loc2_ = [];
            _loc2_.push(uint(this._inputNumTxt.text));
            if(info.data != null)
            {
               _loc2_.push(info.data);
            }
            _info.applyFun.apply(null,_loc2_);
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
         this._leftBtn.removeEventListener(MouseEvent.CLICK,this.onNumLess);
         this._rightBtn.removeEventListener(MouseEvent.CLICK,this.onNumAdd);
         this._inputNumTxt.removeEventListener(FocusEvent.FOCUS_OUT,this.onNumFocusOut);
         this._inputNumTxt.removeEventListener(Event.CHANGE,this.onTextInput);
      }
   }
}

