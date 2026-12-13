package com.gfp.core.ui.alert
{
   import com.gfp.core.manager.LayerManager;
   import com.greensock.TweenMax;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.text.TextField;
   
   public class TextAlertFromPoint
   {
      
      protected var _textFiled:TextField;
      
      public function TextAlertFromPoint(param1:String, param2:Point)
      {
         super();
         this._textFiled = new TextField();
         this._textFiled.wordWrap = true;
         this._textFiled.multiline = true;
         this._textFiled.width = 1000;
         this._textFiled.htmlText = param1;
         this._textFiled.mouseEnabled = false;
         this._textFiled.filters = [new GlowFilter(0)];
         this._textFiled.width = this._textFiled.textWidth + 5;
         this._textFiled.height = this._textFiled.textHeight + 5;
         this._textFiled.x = param2.x;
         this._textFiled.y = param2.y;
         LayerManager.topLevel.addChild(this._textFiled);
         TweenMax.to(this._textFiled,2.5,{
            "y":"-60",
            "alpha":0,
            "onComplete":this.completeHandle
         });
      }
      
      public static function show(param1:String, param2:Point) : TextAlertFromPoint
      {
         return new TextAlertFromPoint(param1,param2);
      }
      
      private function completeHandle() : void
      {
         if(this._textFiled.parent)
         {
            this._textFiled.parent.removeChild(this._textFiled);
         }
      }
   }
}

