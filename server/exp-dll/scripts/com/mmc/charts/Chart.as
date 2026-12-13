package com.mmc.charts
{
   import com.mmc.components.Label;
   import com.mmc.components.Panel;
   import com.mmc.core.Component;
   import flash.display.Shape;
   
   public class Chart extends Component
   {
      
      protected var _data:Array;
      
      protected var _chartHolder:Shape;
      
      protected var _maximum:Number = 100;
      
      protected var _minimum:Number = 0;
      
      protected var _autoScale:Boolean = true;
      
      protected var _maxLabel:Label;
      
      protected var _minLabel:Label;
      
      protected var _showScaleLabels:Boolean = false;
      
      protected var _labelPrecision:int = 0;
      
      protected var _panel:Panel;
      
      public function Chart(param1:Array = null)
      {
         this._data = param1;
         super();
      }
      
      override protected function init() : void
      {
         super.init();
         setSize(200,100);
      }
      
      override protected function addChildren() : void
      {
         super.addChildren();
         this._panel = new Panel();
         addChild(this._panel);
         this._chartHolder = new Shape();
         this._panel.content.addChild(this._chartHolder);
         this._maxLabel = new Label();
         this._minLabel = new Label();
      }
      
      protected function drawChart() : void
      {
      }
      
      protected function getMaxValue() : Number
      {
         if(!this._autoScale)
         {
            return this._maximum;
         }
         var _loc1_:Number = Number.NEGATIVE_INFINITY;
         var _loc2_:int = 0;
         while(_loc2_ < this._data.length)
         {
            if(this._data[_loc2_] != null)
            {
               _loc1_ = Math.max(this._data[_loc2_],_loc1_);
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      protected function getMinValue() : Number
      {
         if(!this._autoScale)
         {
            return this._minimum;
         }
         var _loc1_:Number = Number.POSITIVE_INFINITY;
         var _loc2_:int = 0;
         while(_loc2_ < this._data.length)
         {
            if(this._data[_loc2_] != null)
            {
               _loc1_ = Math.min(this._data[_loc2_],_loc1_);
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      override public function draw() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         super.draw();
         this._panel.setSize(width,height);
         this._panel.draw();
         this._chartHolder.graphics.clear();
         if(this._data != null)
         {
            this.drawChart();
            _loc1_ = Math.pow(10,this._labelPrecision);
            _loc2_ = Math.round(this.maximum * _loc1_) / _loc1_;
            this._maxLabel.text = _loc2_.toString();
            this._maxLabel.draw();
            this._maxLabel.x = -this._maxLabel.width - 5;
            this._maxLabel.y = -this._maxLabel.height * 0.5;
            _loc3_ = Math.round(this.minimum * _loc1_) / _loc1_;
            this._minLabel.text = _loc3_.toString();
            this._minLabel.draw();
            this._minLabel.x = -this._minLabel.width - 5;
            this._minLabel.y = height - this._minLabel.height * 0.5;
         }
      }
      
      public function set data(param1:Array) : void
      {
         this._data = param1;
         invalidate();
      }
      
      public function get data() : Array
      {
         return this._data;
      }
      
      public function set maximum(param1:Number) : void
      {
         this._maximum = param1;
         invalidate();
      }
      
      public function get maximum() : Number
      {
         if(this._autoScale)
         {
            return this.getMaxValue();
         }
         return this._maximum;
      }
      
      public function set minimum(param1:Number) : void
      {
         this._minimum = param1;
         invalidate();
      }
      
      public function get minimum() : Number
      {
         if(this._autoScale)
         {
            return this.getMinValue();
         }
         return this._minimum;
      }
      
      public function set autoScale(param1:Boolean) : void
      {
         this._autoScale = param1;
         invalidate();
      }
      
      public function get autoScale() : Boolean
      {
         return this._autoScale;
      }
      
      public function set showScaleLabels(param1:Boolean) : void
      {
         this._showScaleLabels = param1;
         if(this._showScaleLabels)
         {
            addChild(this._maxLabel);
            addChild(this._minLabel);
         }
         else
         {
            if(contains(this._maxLabel))
            {
               removeChild(this._maxLabel);
            }
            if(contains(this._minLabel))
            {
               removeChild(this._minLabel);
            }
         }
      }
      
      public function get showScaleLabels() : Boolean
      {
         return this._showScaleLabels;
      }
      
      public function set labelPrecision(param1:int) : void
      {
         this._labelPrecision = param1;
         invalidate();
      }
      
      public function get labelPrecision() : int
      {
         return this._labelPrecision;
      }
      
      public function set gridSize(param1:int) : void
      {
         this._panel.gridSize = param1;
         invalidate();
      }
      
      public function get gridSize() : int
      {
         return this._panel.gridSize;
      }
      
      public function set showGrid(param1:Boolean) : void
      {
         this._panel.showGrid = param1;
         invalidate();
      }
      
      public function get showGrid() : Boolean
      {
         return this._panel.showGrid;
      }
      
      public function set gridColor(param1:uint) : void
      {
         this._panel.gridColor = param1;
         invalidate();
      }
      
      public function get gridColor() : uint
      {
         return this._panel.gridColor;
      }
   }
}

