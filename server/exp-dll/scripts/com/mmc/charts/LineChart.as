package com.mmc.charts
{
   public class LineChart extends Chart
   {
      
      protected var _lineWidth:Number = 1;
      
      protected var _lineColor:uint = 10066329;
      
      public function LineChart(param1:Array = null)
      {
         super(param1);
      }
      
      override protected function drawChart() : void
      {
         var _loc3_:Number = NaN;
         var _loc1_:Number = 2;
         var _loc2_:Number = (_width - _loc1_) / (_data.length - 1);
         _loc3_ = _height - _loc1_;
         _chartHolder.x = 0;
         _chartHolder.y = _height;
         var _loc4_:Number = _loc1_;
         var _loc5_:Number = getMaxValue();
         var _loc6_:Number = getMinValue();
         var _loc7_:Number = _loc3_ / (_loc5_ - _loc6_);
         _chartHolder.graphics.lineStyle(this._lineWidth,this._lineColor);
         _chartHolder.graphics.moveTo(_loc4_,(_data[0] - _loc6_) * -_loc7_);
         _loc4_ += _loc2_;
         var _loc8_:int = 1;
         while(_loc8_ < _data.length)
         {
            if(_data[_loc8_] != null)
            {
               _chartHolder.graphics.lineTo(_loc4_,(_data[_loc8_] - _loc6_) * -_loc7_);
            }
            _loc4_ += _loc2_;
            _loc8_++;
         }
      }
      
      public function set lineWidth(param1:Number) : void
      {
         this._lineWidth = param1;
         invalidate();
      }
      
      public function get lineWidth() : Number
      {
         return this._lineWidth;
      }
      
      public function set lineColor(param1:uint) : void
      {
         this._lineColor = param1;
         invalidate();
      }
      
      public function get lineColor() : uint
      {
         return this._lineColor;
      }
   }
}

