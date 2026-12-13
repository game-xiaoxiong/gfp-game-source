package com.mmc.styles.mee
{
   public class BaseScrollPaneStyle extends UIComponentStyle
   {
      
      public function BaseScrollPaneStyle()
      {
         super();
         setStyle("focusRectSkin",null);
         setStyle("focusRectPadding",0);
         setStyle("skin",ScrollPane_upSkin);
         setStyle("contentPadding",0);
         setStyle("disabledAlpha",0.5);
         setStyle("scrollBarStyleName","");
      }
   }
}

