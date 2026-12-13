package com.mmc.styles.mee
{
   public class TabButtonStyle extends LabelButtonStyle
   {
      
      public function TabButtonStyle()
      {
         super();
         setStyle("upSkin",Tab_upSkin);
         setStyle("downSkin",Tab_downSkin);
         setStyle("overSkin",Tab_overSkin);
         setStyle("disabledSkin",Tab_disabledSkin);
         setStyle("selectedDisabledSkin",Tab_selectedDisabledSkin);
         setStyle("selectedUpSkin",Tab_selectedUpSkin);
         setStyle("selectedDownSkin",Tab_selectedUpSkin);
         setStyle("selectedOverSkin",Tab_selectedUpSkin);
         setStyle("icon",null);
         setStyle("textPadding",10);
         setStyle("verticalTextPadding",2);
      }
   }
}

