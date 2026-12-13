package com.mmc.styles.mee
{
   import flash.text.TextFormat;
   import flash.text.TextFormatAlign;
   
   public class CarouselItemRendererStyle extends ItemRendererStyle
   {
      
      public function CarouselItemRendererStyle()
      {
         super();
         var _loc1_:TextFormat = getStyle("textFormat");
         _loc1_.align = TextFormatAlign.CENTER;
         setStyle("textFormat",_loc1_);
         _loc1_ = getStyle("selectedTextFormat");
         _loc1_.align = TextFormatAlign.CENTER;
         setStyle("selectedTextFormat",_loc1_);
         setStyle("textPadding",3);
         setStyle("imagePadding",1);
      }
   }
}

