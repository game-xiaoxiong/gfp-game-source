package com.mmc.styles.mee
{
   public class ItemRendererStyle extends LabelButtonStyle
   {
      
      public function ItemRendererStyle()
      {
         super();
         setStyle("upSkin",ItemRenderer_upSkin);
         setStyle("downSkin",ItemRenderer_downSkin);
         setStyle("overSkin",ItemRenderer_overSkin);
         setStyle("disabledSkin",ItemRenderer_disabledSkin);
         setStyle("selectedDisabledSkin",ItemRenderer_selectedDisabledSkin);
         setStyle("selectedUpSkin",ItemRenderer_selectedUpSkin);
         setStyle("selectedDownSkin",ItemRenderer_selectedDownSkin);
         setStyle("selectedOverSkin",ItemRenderer_selectedOverSkin);
      }
   }
}

