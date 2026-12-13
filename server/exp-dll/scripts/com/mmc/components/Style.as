package com.mmc.components
{
   import flash.filters.DropShadowFilter;
   
   public class Style
   {
      
      public static var BACKGROUND:uint = 13421772;
      
      public static var BUTTON_FACE:uint = 16777215;
      
      public static var INPUT_TEXT:uint = 3355443;
      
      public static var LABEL_TEXT:uint = 6710886;
      
      public static var DROPSHADOW:uint = 0;
      
      public static var PANEL:uint = 15987699;
      
      public static var PROGRESS_BAR:uint = 16777215;
      
      public static var fontSize:Number = 12;
      
      public function Style()
      {
         super();
      }
      
      public static function getShadow(param1:Number, param2:Boolean = false) : DropShadowFilter
      {
         return new DropShadowFilter(param1,45,DROPSHADOW,1,param1,param1,0.3,1,param2);
      }
   }
}

