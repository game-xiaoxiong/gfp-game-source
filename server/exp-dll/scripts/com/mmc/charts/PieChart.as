package com.mmc.charts
{
   import com.mmc.components.Label;
   import flash.display.Sprite;
   
   public class PieChart extends Chart
   {
      
      protected var _sprite:Sprite;
      
      protected var _beginningAngle:Number = 0;
      
      protected var _colors:Array = [16751001,16777113,10092441,10092543,10066431,16751103,16764108,16777164,13434828,13434879,13421823,16764159,16737894,16777062,10092390,6750207,6711039,16738047,16777215];
      
      public function PieChart(param1:Array = null)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         setSize(160,120);
      }
      
      override protected function addChildren() : void
      {
         super.addChildren();
         this._sprite = new Sprite();
         _panel.content.addChild(this._sprite);
      }
      
      override protected function drawChart() : void
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc1_:Number = Math.min(width - 40,height - 40) / 2;
         this._sprite.x = width / 2;
         this._sprite.y = height / 2;
         this._sprite.graphics.clear();
         this._sprite.graphics.lineStyle(0,6710886,1);
         while(this._sprite.numChildren > 0)
         {
            this._sprite.removeChildAt(0);
         }
         var _loc2_:Number = this.getDataTotal();
         var _loc3_:Number = this._beginningAngle * Math.PI / 180;
         var _loc4_:int = 0;
         while(_loc4_ < _data.length)
         {
            _loc5_ = this.getValueForData(_loc4_) / _loc2_;
            _loc6_ = _loc3_ + Math.PI * 2 * _loc5_;
            this.drawArc(_loc3_,_loc6_,_loc1_,this.getColorForData(_loc4_));
            this.makeLabel((_loc3_ + _loc6_) * 0.5,_loc1_ + 10,this.getLabelForData(_loc4_));
            _loc3_ = _loc6_;
            _loc4_++;
         }
      }
      
      protected function makeLabel(param1:Number, param2:Number, param3:String) : void
      {
         var _loc4_:Label = null;
         _loc4_ = new Label(param3);
         this._sprite.addChild(_loc4_);
         _loc4_.x = Math.cos(param1) * param2;
         _loc4_.y = Math.sin(param1) * param2 - _loc4_.height / 2;
         if(_loc4_.x < 0)
         {
            _loc4_.x -= _loc4_.width;
         }
      }
      
      protected function drawArc(param1:Number, param2:Number, param3:Number, param4:uint) : void
      {
         this._sprite.graphics.beginFill(param4);
         this._sprite.graphics.moveTo(0,0);
         var _loc5_:Number = param1;
         while(_loc5_ < param2)
         {
            this._sprite.graphics.lineTo(Math.cos(_loc5_) * param3,Math.sin(_loc5_) * param3);
            _loc5_ += 0.01;
         }
         this._sprite.graphics.lineTo(Math.cos(param2) * param3,Math.sin(param2) * param3);
         this._sprite.graphics.lineTo(0,0);
         this._sprite.graphics.endFill();
      }
      
      protected function getLabelForData(param1:int) : String
      {
         if(!(_data[param1] is Number) && _data[param1].label != null)
         {
            return _data[param1].label;
         }
         var _loc2_:Number = Math.round(this.getValueForData(param1) * Math.pow(10,_labelPrecision)) / Math.pow(10,_labelPrecision);
         return _loc2_.toString();
      }
      
      protected function getColorForData(param1:int) : uint
      {
         if(!_data[param1] is Number && _data[param1].color != null)
         {
            return _data[param1].color;
         }
         if(param1 < this._colors.length)
         {
            return this._colors[param1];
         }
         return Math.random() * 16777215;
      }
      
      protected function getValueForData(param1:int) : Number
      {
         if(_data[param1] is Number)
         {
            return _data[param1];
         }
         if(_data[param1].value != null)
         {
            return _data[param1].value;
         }
         return NaN;
      }
      
      protected function getDataTotal() : Number
      {
         var _loc1_:Number = 0;
         var _loc2_:int = 0;
         while(_loc2_ < _data.length)
         {
            _loc1_ += this.getValueForData(_loc2_);
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function set colors(param1:Array) : void
      {
         this._colors = param1;
         invalidate();
      }
      
      public function get colors() : Array
      {
         return this._colors;
      }
      
      public function set beginningAngle(param1:Number) : void
      {
         this._beginningAngle = param1;
         invalidate();
      }
      
      public function get beginningAngle() : Number
      {
         return this._beginningAngle;
      }
   }
}

