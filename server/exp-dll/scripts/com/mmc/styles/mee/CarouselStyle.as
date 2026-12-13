package com.mmc.styles.mee
{
   public class CarouselStyle extends SelectableListStyle
   {
      
      public function CarouselStyle()
      {
         super();
         setStyle("focusRectSkin",focusRect_skin);
         setStyle("focusRectPadding",2);
         setStyle("skin",Carousel_skin);
         setStyle("contentPadding",1);
      }
   }
}

