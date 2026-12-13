package com.mmc.styles.mee
{
   public class MenuButtonStyle extends UIComponentStyle
   {
      
      public function MenuButtonStyle()
      {
         super();
         setStyle("focusRectSkin",null);
         setStyle("focusRectPadding",0);
         setStyle("upSkin",MenuButton_upSkin);
         setStyle("downSkin",MenuButton_downSkin);
         setStyle("overSkin",MenuButton_overSkin);
         setStyle("disabledSkin",MenuButton_disabledSkin);
         setStyle("selectedDisabledSkin",MenuButton_selectedDisabledSkin);
         setStyle("selectedUpSkin",MenuButton_selectedUpSkin);
         setStyle("selectedDownSkin",MenuButton_selectedUpSkin);
         setStyle("selectedOverSkin",MenuButton_selectedUpSkin);
         setStyle("icon",null);
         setStyle("left_upSkin",MenuButtonLeft_upSkin);
         setStyle("left_overSkin",MenuButtonLeft_overSkin);
         setStyle("left_downSkin",MenuButtonLeft_downSkin);
         setStyle("right_upSkin",MenuButtonRight_upSkin);
         setStyle("right_overSkin",MenuButtonRight_overSkin);
         setStyle("right_downSkin",MenuButtonRight_downSkin);
         setStyle("textPadding",10);
         setStyle("verticalTextPadding",2);
      }
   }
}

