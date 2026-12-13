package com.mmc.styles.mee
{
   public class IndeterminateBarStyle extends UIComponentStyle
   {
      
      public function IndeterminateBarStyle()
      {
         super();
         setStyle("focusRectSkin",null);
         setStyle("focusRectPadding",0);
         setStyle("indeterminateSkin",ProgressBar_indeterminateSkin);
      }
   }
}

