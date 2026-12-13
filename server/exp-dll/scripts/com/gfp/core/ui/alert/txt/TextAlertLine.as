package com.gfp.core.ui.alert.txt
{
   import com.gfp.core.manager.LayerManager;
   import flash.display.Shape;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   
   public class TextAlertLine extends TextField
   {
      
      private static const CHARACTOR_WIDTH:int = 18;
      
      private var _isFinished:Boolean = false;
      
      private var _time:int = 3000;
      
      public function TextAlertLine()
      {
         super();
         mouseEnabled = false;
      }
      
      public function get isFinished() : Boolean
      {
         return this._isFinished;
      }
      
      public function init(param1:String, param2:uint, param3:uint = 0) : void
      {
         width = CHARACTOR_WIDTH * param1.length;
         multiline = true;
         wordWrap = true;
         autoSize = TextFieldAutoSize.LEFT;
         htmlText = "<b><font size=\'16\' color=\'#" + param2.toString(16) + "\'>" + param1 + "</font></b>";
         cacheAsBitmap = true;
         filters = [new GlowFilter(param3,1,2,5)];
         x = (LayerManager.stageWidth - textWidth) / 2;
      }
      
      public function setInvTime(param1:int, param2:Shape = null) : void
      {
         if(this._time <= 0)
         {
            if(alpha <= 0)
            {
               this._isFinished = true;
               return;
            }
            alpha -= param1 / 1000;
            param2.alpha = alpha;
         }
         else
         {
            this._time -= param1;
         }
      }
   }
}

