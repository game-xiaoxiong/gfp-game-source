package com.mmc.charts
{
   public class BarChart extends Chart
   {
      
      protected var _spacing:Number = 2;
      
      protected var _barColor:uint = 10066329;
      
      public function BarChart(param1:Array = null)
      {
         super(param1);
      }
      
      override protected function drawChart() : void
      {
         var _loc4_:Number = NaN;
         var _loc1_:Number = 2;
         var _loc2_:Number = this._spacing * _data.length;
         var _loc3_:Number = (_width - _loc1_ - _loc2_) / _data.length;
         _loc4_ = _height - _loc1_;
         _chartHolder.x = 0;
         _chartHolder.y = _height;
         var _loc5_:Number = _loc1_;
         var _loc6_:Number = getMaxValue();
         var _loc7_:Number = getMinValue();
         var _loc8_:Number = _loc4_ / (_loc6_ - _loc7_);
         var _loc9_:int = 0;
         while(_loc9_ < _data.length)
         {
            if(_data[_loc9_] != null)
            {
               _chartHolder.graphics.beginFill(this._barColor);
               _chartHolder.graphics.drawRect(_loc5_,0,_loc3_,(_data[_loc9_] - _loc7_) * -_loc8_);
               _chartHolder.graphics.endFill();
            }
            _loc5_ += _loc3_ + this._spacing;
            _loc9_++;
         }
      }
      
      public function set spacing(param1:Number) : void
      {
         this._spacing = param1;
         invalidate();
      }
      
      public function get spacing() : Number
      {
         return this._spacing;
      }
      
      public function set barColor(param1:uint) : void
      {
         this._barColor = param1;
         invalidate();
      }
      
      public function get barColor() : uint
      {
         return this._barColor;
      }
   }
}

