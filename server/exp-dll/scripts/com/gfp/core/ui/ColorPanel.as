package com.gfp.core.ui
{
   import flash.display.Sprite;
   
   public class ColorPanel extends Sprite
   {
      
      private var _color:uint;
      
      private var _alpha:Number;
      
      private var _width:Number;
      
      private var _height:Number;
      
      public function ColorPanel(param1:uint, param2:Number, param3:Number = 100, param4:Number = 100)
      {
         super();
         this._color = param1;
         this._alpha = param2;
         this._width = param3;
         this._height = param4;
         this.drawBack();
      }
      
      public function setColor(param1:uint, param2:Number) : void
      {
         this._color = param1;
         this._alpha = param2;
         this.drawBack();
      }
      
      public function drawBack() : void
      {
         this.graphics.clear();
         this.graphics.lineStyle();
         this.graphics.beginFill(this._color,this._alpha);
         this.graphics.drawRect(0,0,this._width,this._height);
         this.graphics.endFill();
      }
   }
}

