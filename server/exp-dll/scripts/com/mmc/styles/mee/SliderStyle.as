package com.mmc.styles.mee
{
   public class SliderStyle extends UIComponentStyle
   {
      
      public function SliderStyle()
      {
         super();
         setStyle("focusRectSkin",null);
         setStyle("focusRectPadding",0);
         setStyle("thumb-upSkin",SliderThumb_upSkin);
         setStyle("thumb-overSkin",SliderThumb_overSkin);
         setStyle("thumb-downSkin",SliderThumb_downSkin);
         setStyle("thumb-disabledSkin",SliderThumb_disabledSkin);
         setStyle("track-upSkin",SliderTrack_skin);
         setStyle("track-overSkin",SliderTrack_skin);
         setStyle("track-downSkin",SliderTrack_skin);
         setStyle("track-disabledSkin",SliderTrack_disabledSkin);
      }
   }
}

