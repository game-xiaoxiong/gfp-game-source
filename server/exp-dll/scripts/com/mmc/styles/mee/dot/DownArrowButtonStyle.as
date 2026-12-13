package com.mmc.styles.mee.dot
{
   import com.mmc.styles.mee.BaseButtonStyle;
   
   public class DownArrowButtonStyle extends BaseButtonStyle
   {
      
      public function DownArrowButtonStyle()
      {
         super();
         setStyle("disabledSkin",ScrollBar_arrowDown_disabledSkin);
         setStyle("downSkin",ScrollBar_arrowDown_downSkin);
         setStyle("overSkin",ScrollBar_arrowDown_overSkin);
         setStyle("upSkin",ScrollBar_arrowDown_upSkin);
      }
   }
}

