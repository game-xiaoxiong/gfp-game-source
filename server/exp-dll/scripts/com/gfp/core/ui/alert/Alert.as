package com.gfp.core.ui.alert
{
   import com.gfp.core.manager.alert.AlertInfo;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class Alert extends BaseAlert
   {
      
      private var _cancelBtn:SimpleButton;
      
      private var _checkBox:MovieClip;
      
      private var _hintTxt:TextField;
      
      public function Alert(param1:AlertInfo)
      {
         super(param1,"UI_Alert","item",true,param1.classItem);
         this._cancelBtn = _sprite["cancelBtn"];
         this._checkBox = _sprite["check_box"];
         this._hintTxt = _sprite["hint_txt"];
         if(this._checkBox)
         {
            this._checkBox.addEventListener(MouseEvent.CLICK,this.onClick);
            this._checkBox.visible = param1.isNextNotShow;
            this._checkBox.buttonMode = true;
            this._checkBox.gotoAndStop(1);
         }
         if(this._hintTxt)
         {
            this._hintTxt.visible = param1.isNextNotShow;
         }
      }
      
      override protected function onApply(param1:MouseEvent) : void
      {
         this.hide();
         if(_info.applyFun != null)
         {
            if(Boolean(this._checkBox) && this._checkBox.visible)
            {
               _info.applyFun(this._checkBox.currentFrame != 1);
            }
            else
            {
               _info.applyFun();
            }
         }
         dispatchEvent(new Event(Event.CLOSE));
      }
      
      override protected function onCancel(param1:MouseEvent) : void
      {
         this.hide();
         if(_info.cancelFun != null)
         {
            if(Boolean(this._checkBox) && this._checkBox.visible)
            {
               if(_info.cancelFun.length == 0)
               {
                  _info.cancelFun();
               }
               else
               {
                  _info.cancelFun(this._checkBox.currentFrame != 1);
               }
            }
            else
            {
               _info.cancelFun();
            }
         }
         dispatchEvent(new Event(Event.CLOSE));
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(this._checkBox.currentFrame == 1)
         {
            this._checkBox.gotoAndStop(2);
         }
         else
         {
            this._checkBox.gotoAndStop(1);
         }
      }
      
      override public function show() : void
      {
         super.show();
         this._cancelBtn.addEventListener(MouseEvent.CLICK,this.onCancel);
      }
      
      override public function hide() : void
      {
         super.hide();
         this._cancelBtn.removeEventListener(MouseEvent.CLICK,this.onCancel);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this._cancelBtn = null;
         if(this._checkBox)
         {
            this._checkBox.removeEventListener(MouseEvent.CLICK,this.onClick);
         }
      }
   }
}

