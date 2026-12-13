package com.mmc.components
{
   import com.mmc.core.Component;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class Knob extends Component
   {
      
      public static const VERTICAL:String = "vertical";
      
      public static const HORIZONTAL:String = "horizontal";
      
      public static const ROTATE:String = "rotate";
      
      protected var _knob:Sprite;
      
      protected var _label:Label;
      
      protected var _labelText:String = "";
      
      protected var _max:Number = 100;
      
      protected var _min:Number = 0;
      
      protected var _mode:String = "vertical";
      
      protected var _mouseRange:Number = 100;
      
      protected var _precision:int = 1;
      
      protected var _radius:Number = 20;
      
      protected var _startX:Number;
      
      protected var _startY:Number;
      
      protected var _value:Number = 0;
      
      protected var _valueLabel:Label;
      
      public function Knob(param1:String = "", param2:Function = null)
      {
         this._labelText = param1;
         super();
         if(param2 != null)
         {
            addEventListener(Event.CHANGE,param2,false,0,true);
         }
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override protected function addChildren() : void
      {
         this._knob = new Sprite();
         this._knob.buttonMode = true;
         this._knob.useHandCursor = true;
         this._knob.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseGoDown,false,0,true);
         addChild(this._knob);
         this._label = new Label();
         this._label.autoSize = true;
         addChild(this._label);
         this._valueLabel = new Label();
         this._valueLabel.autoSize = true;
         addChild(this._valueLabel);
      }
      
      protected function drawKnob() : void
      {
         this._knob.graphics.clear();
         this._knob.graphics.beginFill(Style.BACKGROUND);
         this._knob.graphics.drawCircle(0,0,this._radius);
         this._knob.graphics.endFill();
         this._knob.graphics.beginFill(Style.BUTTON_FACE);
         this._knob.graphics.drawCircle(0,0,this._radius - 2);
         this._knob.graphics.endFill();
         this._knob.graphics.beginFill(Style.BACKGROUND);
         var _loc1_:Number = this._radius * 0.1;
         this._knob.graphics.drawRect(this._radius,-_loc1_,_loc1_ * 1.5,_loc1_ * 2);
         this._knob.graphics.endFill();
         this._knob.x = this._radius;
         this._knob.y = this._radius + 20;
         this.updateKnob();
      }
      
      protected function updateKnob() : void
      {
         this._knob.rotation = -225 + (this._value - this._min) / (this._max - this._min) * 270;
         this.formatValueLabel();
      }
      
      protected function correctValue() : void
      {
         if(this._max > this._min)
         {
            this._value = Math.min(this._value,this._max);
            this._value = Math.max(this._value,this._min);
         }
         else
         {
            this._value = Math.max(this._value,this._max);
            this._value = Math.min(this._value,this._min);
         }
      }
      
      protected function formatValueLabel() : void
      {
         var _loc4_:uint = 0;
         var _loc1_:Number = Math.pow(10,this._precision);
         var _loc2_:String = (Math.round(this._value * _loc1_) / _loc1_).toString();
         var _loc3_:Array = _loc2_.split(".");
         if(_loc3_[1] == null)
         {
            if(this._precision > 0)
            {
               _loc2_ += ".";
            }
            _loc4_ = 0;
            while(_loc4_ < this._precision)
            {
               _loc2_ += "0";
               _loc4_++;
            }
         }
         else if(_loc3_[1].length < this._precision)
         {
            _loc4_ = 0;
            while(_loc4_ < this._precision - _loc3_[1].length)
            {
               _loc2_ += "0";
               _loc4_++;
            }
         }
         this._valueLabel.text = _loc2_;
         this._valueLabel.draw();
         this._valueLabel.x = width / 2 - this._valueLabel.width / 2;
      }
      
      override public function draw() : void
      {
         super.draw();
         this.drawKnob();
         this._label.text = this._labelText;
         this._label.draw();
         this._label.x = this._radius - this._label.width / 2;
         this._label.y = 0;
         this.formatValueLabel();
         this._valueLabel.x = this._radius - this._valueLabel.width / 2;
         this._valueLabel.y = this._radius * 2 + 20;
         _width = this._radius * 2;
         _height = this._radius * 2 + 40;
      }
      
      protected function onMouseGoDown(param1:MouseEvent) : void
      {
         this._startX = mouseX;
         this._startY = mouseY;
         stage.addEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMoved,false,0,true);
         stage.addEventListener(MouseEvent.MOUSE_UP,this.onMouseGoUp,false,0,true);
      }
      
      protected function onMouseMoved(param1:MouseEvent) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         if(this._mode == ROTATE)
         {
            _loc2_ = Math.atan2(mouseY - this._knob.y,mouseX - this._knob.x);
            _loc3_ = _loc2_ * 180 / Math.PI - 135;
            while(_loc3_ > 360)
            {
               _loc3_ -= 360;
            }
            while(_loc3_ < 0)
            {
               _loc3_ += 360;
            }
            if(_loc3_ > 270 && _loc3_ < 315)
            {
               _loc3_ = 270;
            }
            if(_loc3_ >= 315 && _loc3_ <= 360)
            {
               _loc3_ = 0;
            }
            this._value = _loc3_ / 270 * (this._max - this._min) + this._min;
            this._knob.rotation = _loc3_ + 135;
            this.formatValueLabel();
         }
         else if(this._mode == VERTICAL)
         {
            _loc4_ = this._value;
            _loc5_ = this._startY - mouseY;
            _loc6_ = this._max - this._min;
            _loc7_ = _loc6_ / this._mouseRange;
            this._value += _loc7_ * _loc5_;
            this.correctValue();
            if(this._value != _loc4_)
            {
               this.updateKnob();
               dispatchEvent(new Event(Event.CHANGE));
            }
            this._startY = mouseY;
         }
         else if(this._mode == HORIZONTAL)
         {
            _loc4_ = this._value;
            _loc5_ = this._startX - mouseX;
            _loc6_ = this._max - this._min;
            _loc7_ = _loc6_ / this._mouseRange;
            this._value -= _loc7_ * _loc5_;
            this.correctValue();
            if(this._value != _loc4_)
            {
               this.updateKnob();
               dispatchEvent(new Event(Event.CHANGE));
            }
            this._startX = mouseX;
         }
      }
      
      protected function onMouseGoUp(param1:MouseEvent) : void
      {
         stage.removeEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMoved);
         stage.removeEventListener(MouseEvent.MOUSE_UP,this.onMouseGoUp);
      }
      
      public function set maximum(param1:Number) : void
      {
         this._max = param1;
         this.correctValue();
         this.updateKnob();
      }
      
      public function get maximum() : Number
      {
         return this._max;
      }
      
      public function set minimum(param1:Number) : void
      {
         this._min = param1;
         this.correctValue();
         this.updateKnob();
      }
      
      public function get minimum() : Number
      {
         return this._min;
      }
      
      public function set value(param1:Number) : void
      {
         this._value = param1;
         this.correctValue();
         this.updateKnob();
      }
      
      public function get value() : Number
      {
         return this._value;
      }
      
      public function set mouseRange(param1:Number) : void
      {
         this._mouseRange = param1;
      }
      
      public function get mouseRange() : Number
      {
         return this._mouseRange;
      }
      
      public function set labelPrecision(param1:int) : void
      {
         this._precision = param1;
      }
      
      public function get labelPrecision() : int
      {
         return this._precision;
      }
      
      public function set showValue(param1:Boolean) : void
      {
         this._valueLabel.visible = param1;
      }
      
      public function get showValue() : Boolean
      {
         return this._valueLabel.visible;
      }
      
      public function set label(param1:String) : void
      {
         this._labelText = param1;
         this.draw();
      }
      
      public function get label() : String
      {
         return this._labelText;
      }
      
      public function set mode(param1:String) : void
      {
         this._mode = param1;
      }
      
      public function get mode() : String
      {
         return this._mode;
      }
      
      public function get radius() : Number
      {
         return this._radius;
      }
      
      public function set radius(param1:Number) : void
      {
         this._radius = param1;
         invalidate();
      }
   }
}

