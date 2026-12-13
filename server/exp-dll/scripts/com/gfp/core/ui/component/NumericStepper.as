package com.gfp.core.ui.component
{
   import com.gfp.core.manager.LayerManager;
   import flash.display.InteractiveObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class NumericStepper extends EventDispatcher
   {
      
      protected var upBtn:InteractiveObject;
      
      protected var downBtn:InteractiveObject;
      
      protected var inputField:TextField;
      
      protected var _maximum:Number = 10;
      
      protected var _minimum:Number = 0;
      
      protected var _value:Number = 0;
      
      protected var _stepSize:Number = 1;
      
      public function NumericStepper(param1:Sprite, param2:int = 0, param3:int = 10, param4:int = 1)
      {
         super();
         this.upBtn = param1["upBtn"];
         this.downBtn = param1["downBtn"];
         this.inputField = param1["inputField"];
         this._minimum = param2;
         this._maximum = param3;
         this._stepSize = param4;
         this.inputField.restrict = "0-9|.";
         this.inputField.text = "0";
         this.addListeners();
      }
      
      public function setRestrict(param1:String) : void
      {
         this.inputField.restrict = param1;
      }
      
      public function setMaxChars(param1:int) : void
      {
         this.inputField.maxChars = param1;
      }
      
      protected function addListeners() : void
      {
         this.upBtn.addEventListener(MouseEvent.CLICK,this.upHandle);
         this.downBtn.addEventListener(MouseEvent.CLICK,this.downHandle);
         LayerManager.stage.addEventListener(MouseEvent.MOUSE_DOWN,this.onFieldClickOutsideHandle);
      }
      
      protected function upHandle(param1:MouseEvent) : void
      {
         this.setValue(this._value + this._stepSize);
      }
      
      protected function downHandle(param1:MouseEvent) : void
      {
         this.setValue(this._value - this._stepSize);
      }
      
      protected function onFieldClickOutsideHandle(param1:MouseEvent) : void
      {
         if(param1.target != this.inputField)
         {
            this.setValue(Number(this.inputField.text));
         }
      }
      
      public function get maximum() : Number
      {
         return this._maximum;
      }
      
      public function set maximum(param1:Number) : void
      {
         this._maximum = param1;
         if(this._value > this._maximum)
         {
            this.setValue(this._maximum,false);
         }
      }
      
      public function get minimum() : Number
      {
         return this._minimum;
      }
      
      public function set minimum(param1:Number) : void
      {
         this._minimum = param1;
         if(this._value < this._minimum)
         {
            this.setValue(this._minimum,false);
         }
      }
      
      public function get stepSize() : Number
      {
         return this._stepSize;
      }
      
      public function set stepSize(param1:Number) : void
      {
         this._stepSize = param1;
         this.setValue(this._value);
      }
      
      public function get value() : Number
      {
         return this._value;
      }
      
      public function set value(param1:Number) : void
      {
         this.setValue(param1,false);
      }
      
      protected function setValue(param1:Number, param2:Boolean = true) : void
      {
         if(param1 == this._value)
         {
            return;
         }
         var _loc3_:Number = this._value;
         this._value = this.getValidValue(param1);
         this.inputField.text = this._value.toString();
         if(param2)
         {
            dispatchEvent(new Event(Event.CHANGE,true));
         }
      }
      
      protected function getValidValue(param1:Number) : Number
      {
         if(isNaN(param1))
         {
            return this._value;
         }
         var _loc2_:Number = Number((this._stepSize * Math.round(param1 / this._stepSize)).toFixed(this.getPrecision()));
         if(_loc2_ > this.maximum)
         {
            return this.maximum;
         }
         if(_loc2_ < this.minimum)
         {
            return this.minimum;
         }
         return _loc2_;
      }
      
      protected function getPrecision() : Number
      {
         var _loc1_:String = this._stepSize.toString();
         if(_loc1_.indexOf(".") == -1)
         {
            return 0;
         }
         return _loc1_.split(".").pop().length;
      }
      
      public function destroy() : void
      {
         this.upBtn.removeEventListener(MouseEvent.CLICK,this.upHandle);
         this.downBtn.removeEventListener(MouseEvent.CLICK,this.downHandle);
         LayerManager.stage.removeEventListener(MouseEvent.MOUSE_DOWN,this.onFieldClickOutsideHandle);
      }
   }
}

