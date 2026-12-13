package com.gfp.core.uic
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class UIPageBarWithFirstAndEnd extends UIPageBar
   {
      
      private var _firstBtn:SimpleButton;
      
      private var _endBtn:SimpleButton;
      
      public function UIPageBarWithFirstAndEnd(param1:SimpleButton, param2:SimpleButton, param3:SimpleButton, param4:SimpleButton, param5:TextField, param6:uint)
      {
         this._firstBtn = param3;
         this._endBtn = param4;
         this._firstBtn.addEventListener(MouseEvent.CLICK,this.whenClickFirstBtnHandler);
         this._endBtn.addEventListener(MouseEvent.CLICK,this.whenClickEndBtnHandler);
         super(param1,param2,param5,param6);
      }
      
      public function updatePageState(param1:uint) : void
      {
         super._index = param1;
         this.setPageState();
      }
      
      override protected function setPageState() : void
      {
         super.setPageState();
         super.setBtnView(this._firstBtn,super._preBtn.mouseEnabled);
         super.setBtnView(this._endBtn,super._nextBtn.mouseEnabled);
      }
      
      private function whenClickFirstBtnHandler(param1:MouseEvent) : void
      {
         super._index = 0;
         this.setPageState();
      }
      
      private function whenClickEndBtnHandler(param1:MouseEvent) : void
      {
         super._index = super._totalPage - 1;
         this.setPageState();
      }
      
      override public function destroy() : void
      {
         this._firstBtn.removeEventListener(MouseEvent.CLICK,this.whenClickFirstBtnHandler);
         this._endBtn.removeEventListener(MouseEvent.CLICK,this.whenClickEndBtnHandler);
         super.destroy();
      }
   }
}

