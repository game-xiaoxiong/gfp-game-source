package com.mmc.components
{
   import com.mmc.core.Component;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class RotarySelector extends Component
   {
      
      public static const ALPHABETIC:String = "alphabetic";
      
      public static const NUMERIC:String = "numeric";
      
      public static const NONE:String = "none";
      
      public static const ROMAN:String = "roman";
      
      protected var _label:Label;
      
      protected var _labelText:String = "";
      
      protected var _knob:Sprite;
      
      protected var _numChoices:int = 2;
      
      protected var _choice:Number = 0;
      
      protected var _labels:Sprite;
      
      protected var _labelMode:String = "alphabetic";
      
      public function RotarySelector(param1:String = "", param2:Function = null)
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
         setSize(60,60);
      }
      
      override protected function addChildren() : void
      {
         this._knob = new Sprite();
         this._knob.buttonMode = true;
         this._knob.useHandCursor = true;
         addChild(this._knob);
         this._label = new Label();
         this._label.autoSize = true;
         addChild(this._label);
         this._labels = new Sprite();
         addChild(this._labels);
         this._knob.addEventListener(MouseEvent.CLICK,this.onClick,false,0,true);
      }
      
      protected function decrement() : void
      {
         if(this._choice > 0)
         {
            --this._choice;
            this.draw();
            dispatchEvent(new Event(Event.CHANGE));
         }
      }
      
      protected function increment() : void
      {
         if(this._choice < this._numChoices - 1)
         {
            ++this._choice;
            this.draw();
            dispatchEvent(new Event(Event.CHANGE));
         }
      }
      
      protected function resetLabels() : void
      {
         while(this._labels.numChildren > 0)
         {
            this._labels.removeChildAt(0);
         }
         this._labels.x = _width / 2 - 5;
         this._labels.y = _height / 2 - 10;
      }
      
      protected function drawKnob(param1:Number) : void
      {
         this._knob.graphics.clear();
         this._knob.graphics.beginFill(Style.BACKGROUND);
         this._knob.graphics.drawCircle(0,0,param1);
         this._knob.graphics.endFill();
         this._knob.graphics.beginFill(Style.BUTTON_FACE);
         this._knob.graphics.drawCircle(0,0,param1 - 2);
         this._knob.x = _width / 2;
         this._knob.y = _height / 2;
      }
      
      override public function draw() : void
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Label = null;
         var _loc9_:Array = null;
         super.draw();
         var _loc1_:Number = Math.min(_width,_height) / 2;
         this.drawKnob(_loc1_);
         this.resetLabels();
         var _loc2_:Number = Math.PI * 1.5 / this._numChoices;
         var _loc3_:Number = -Math.PI / 2 - _loc2_ * (this._numChoices - 1) / 2;
         graphics.clear();
         graphics.lineStyle(4,Style.BACKGROUND,0.5);
         var _loc4_:int = 0;
         while(_loc4_ < this._numChoices)
         {
            _loc5_ = _loc3_ + _loc2_ * _loc4_;
            _loc6_ = Math.sin(_loc5_);
            _loc7_ = Math.cos(_loc5_);
            graphics.moveTo(this._knob.x,this._knob.y);
            graphics.lineTo(this._knob.x + _loc7_ * (_loc1_ + 2),this._knob.y + _loc6_ * (_loc1_ + 2));
            _loc8_ = new Label();
            _loc8_.move(_loc7_ * (_loc1_ + 10),_loc6_ * (_loc1_ + 10));
            this._labels.addChild(_loc8_);
            _loc8_.mouseEnabled = true;
            _loc8_.buttonMode = true;
            _loc8_.useHandCursor = true;
            _loc8_.addEventListener(MouseEvent.CLICK,this.onLabelClick,false,0,true);
            if(this._labelMode == ALPHABETIC)
            {
               _loc8_.text = String.fromCharCode(65 + _loc4_);
            }
            else if(this._labelMode == NUMERIC)
            {
               _loc8_.text = (_loc4_ + 1).toString();
            }
            else if(this._labelMode == ROMAN)
            {
               _loc9_ = ["I","II","III","IV","V","VI","VII","VIII","IX","X"];
               _loc8_.text = _loc9_[_loc4_];
            }
            if(_loc4_ != this._choice)
            {
               _loc8_.alpha = 0.5;
            }
            _loc4_++;
         }
         _loc5_ = _loc3_ + _loc2_ * this._choice;
         graphics.lineStyle(4,Style.LABEL_TEXT);
         graphics.moveTo(this._knob.x,this._knob.y);
         graphics.lineTo(this._knob.x + Math.cos(_loc5_) * (_loc1_ + 2),this._knob.y + Math.sin(_loc5_) * (_loc1_ + 2));
         this._label.text = this._labelText;
         this._label.draw();
         this._label.x = _width / 2 - this._label.width / 2;
         this._label.y = _height + 2;
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(mouseX < _width / 2)
         {
            this.decrement();
         }
         else
         {
            this.increment();
         }
      }
      
      protected function onLabelClick(param1:Event) : void
      {
         var _loc2_:Label = param1.target as Label;
         this.choice = this._labels.getChildIndex(_loc2_);
      }
      
      public function set numChoices(param1:uint) : void
      {
         this._numChoices = Math.min(param1,10);
         this.draw();
      }
      
      public function get numChoices() : uint
      {
         return this._numChoices;
      }
      
      public function set choice(param1:uint) : void
      {
         this._choice = Math.max(0,Math.min(this._numChoices - 1,param1));
         this.draw();
         dispatchEvent(new Event(Event.CHANGE));
      }
      
      public function get choice() : uint
      {
         return this._choice;
      }
      
      public function set labelMode(param1:String) : void
      {
         this._labelMode = param1;
         this.draw();
      }
      
      public function get labelMode() : String
      {
         return this._labelMode;
      }
   }
}

