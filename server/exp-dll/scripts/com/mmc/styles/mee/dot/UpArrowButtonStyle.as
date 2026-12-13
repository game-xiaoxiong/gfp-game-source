package com.mmc.styles.mee.dot
{
   import com.mmc.styles.mee.BaseButtonStyle;
   
   public class UpArrowButtonStyle extends BaseButtonStyle
   {
      
      public function UpArrowButtonStyle()
      {
         super();
         setStyle("disabledSkin",ScrollBar_arrowUp_disabledSkin);
         setStyle("downSkin",ScrollBar_arrowUp_downSkin);
         setStyle("overSkin",ScrollBar_arrowUp_overSkin);
         setStyle("upSkin",ScrollBar_arrowUp_upSkin);
      }
   }
}

