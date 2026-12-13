package com.mmc.styles.mee
{
   public class ProgressBarStyle extends UIComponentStyle
   {
      
      public function ProgressBarStyle()
      {
         super();
         setStyle("focusRectSkin",null);
         setStyle("focusRectPadding",0);
         setStyle("indeterminateSkin",ProgressBar_indeterminateSkin);
         setStyle("trackSkin",ProgressBar_trackSkin);
         setStyle("barSkin",ProgressBar_barSkin);
         setStyle("barPadding",0);
      }
   }
}

