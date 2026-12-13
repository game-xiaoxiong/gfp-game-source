package com.gfp.core.uic
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFieldType;
   
   public class UINumericStepper
   {
      
      private var _txt:TextField;
      
      private var _preBtn:DisplayObject;
      
      private var _nextBtn:DisplayObject;
      
      private var _minNum:int;
      
      private var _maxNum:int;
      
      private var _callBack:Function;
      
      private var _curVal:int;
      
      private var _stepSize:int = 1;
      
      public function UINumericStepper(param1:TextField, param2:DisplayObject, param3:DisplayObject, param4:int, param5:int, param6:Function = null)
      {
         super();
         this._txt = param1;
         if(this._txt.type != TextFieldType.INPUT)
         {
            this._txt.type = TextFieldType.INPUT;
         }
         this._txt.restrict = "0-9";
         this._preBtn = param2;
         this._nextBtn = param3;
         this._minNum = param4;
         this._maxNum = param5;
         this._callBack = param6;
         this._curVal = this._minNum;
         this.addEvent();
      }
      
      public function get minNum() : int
      {
         return this._minNum;
      }
      
      public function set minNum(param1:int) : void
      {
         this._minNum = param1;
      }
      
      public function get maxNum() : int
      {
         return this._maxNum;
      }
      
      public function set maxNum(param1:int) : void
      {
         this._maxNum = param1;
         if(this.curVal > param1)
         {
            this.curVal = param1;
         }
      }
      
      public function get curVal() : int
      {
         return this._curVal;
      }
      
      public function set curVal(param1:int) : void
      {
         if(param1 > this._maxNum)
         {
            param1 = this._maxNum;
         }
         else if(param1 < this._minNum)
         {
            param1 = this._minNum;
         }
         this._curVal = param1;
         this._txt.text = this._curVal.toString();
         if(this._callBack != null)
         {
            this._callBack();
         }
      }
      
      public function set stepSize(param1:uint) : void
      {
         this._stepSize = param1;
      }
      
      private function clickPreBtnHandler(param1:MouseEvent) : void
      {
         this.curVal -= this._stepSize;
      }
      
      private function clickNextBtnHandler(param1:MouseEvent) : void
      {
         this.curVal += this._stepSize;
      }
      
      private function txtChangeHandler(param1:Event) : void
      {
         var _loc2_:int = int(this._txt.text);
         this.curVal = _loc2_;
      }
      
      protected function addEvent() : void
      {
         this._preBtn.addEventListener(MouseEvent.CLICK,this.clickPreBtnHandler);
         this._nextBtn.addEventListener(MouseEvent.CLICK,this.clickNextBtnHandler);
         this._txt.addEventListener(Event.CHANGE,this.txtChangeHandler);
      }
      
      protected function removeEvent() : void
      {
         this._preBtn.removeEventListener(MouseEvent.CLICK,this.clickPreBtnHandler);
         this._nextBtn.removeEventListener(MouseEvent.CLICK,this.clickNextBtnHandler);
         this._txt.removeEventListener(Event.CHANGE,this.txtChangeHandler);
      }
      
      public function destroy() : void
      {
         this.removeEvent();
         this._txt = null;
         this._preBtn = null;
         this._nextBtn = null;
      }
   }
}

