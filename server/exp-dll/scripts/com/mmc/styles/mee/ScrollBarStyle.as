package com.mmc.styles.mee
{
   public class ScrollBarStyle extends UIComponentStyle
   {
      
      public function ScrollBarStyle()
      {
         super();
         setStyle("focusRectSkin",null);
         setStyle("focusRectPadding",0);
         setStyle("downArrowStyleName",".downArrowButton");
         setStyle("upArrowStyleName",".upArrowButton");
         setStyle("trackStyleName",".track");
         setStyle("thumbStyleName",".thumb");
      }
   }
}

