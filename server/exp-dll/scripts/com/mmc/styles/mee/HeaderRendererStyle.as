package com.mmc.styles.mee
{
   public class HeaderRendererStyle extends LabelButtonStyle
   {
      
      public function HeaderRendererStyle()
      {
         super();
         setStyle("upSkin",HeaderRenderer_upSkin);
         setStyle("downSkin",HeaderRenderer_downSkin);
         setStyle("overSkin",HeaderRenderer_overSkin);
         setStyle("disabledSkin",HeaderRenderer_disabledSkin);
         setStyle("selectedDisabledSkin",HeaderRenderer_selectedDisabledSkin);
         setStyle("selectedUpSkin",HeaderRenderer_selectedUpSkin);
         setStyle("selectedDownSkin",HeaderRenderer_selectedDownSkin);
         setStyle("selectedOverSkin",HeaderRenderer_selectedOverSkin);
      }
   }
}

