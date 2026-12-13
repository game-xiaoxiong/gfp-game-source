package com.mmc.styles.mee.dot
{
   import com.mmc.styles.mee.LabelButtonStyle;
   
   public class ThumbStyle extends LabelButtonStyle
   {
      
      public function ThumbStyle()
      {
         super();
         setStyle("disabledSkin",ScrollBar_thumb_upSkin);
         setStyle("downSkin",ScrollBar_thumb_downSkin);
         setStyle("overSkin",ScrollBar_thumb_overSkin);
         setStyle("upSkin",ScrollBar_thumb_upSkin);
         setStyle("icon",ScrollBar_thumb_icon);
      }
   }
}

