package com.mmc.styles.mee
{
   public class MenuButtonRowStyle extends UIComponentStyle
   {
      
      public function MenuButtonRowStyle()
      {
         super();
         setStyle("focusRectSkin",null);
         setStyle("focusRectPadding",0);
         setStyle("skin",MenuBar_background);
         setStyle("menuButton-upSkin",MenuButton_upSkin);
         setStyle("menuButton-downSkin",MenuButton_downSkin);
         setStyle("menuButton-overSkin",MenuButton_overSkin);
         setStyle("menuButton-disabledSkin",MenuButton_disabledSkin);
         setStyle("menuButton-selectedDisabledSkin",MenuButton_selectedDisabledSkin);
         setStyle("menuButton-selectedUpSkin",MenuButton_selectedUpSkin);
         setStyle("menuButton-selectedDownSkin",MenuButton_selectedUpSkin);
         setStyle("menuButton-selectedOverSkin",MenuButton_selectedUpSkin);
         setStyle("menuButton-icon",null);
         setStyle("menuButton-left_upSkin",MenuButtonLeft_upSkin);
         setStyle("menuButton-left_overSkin",MenuButtonLeft_overSkin);
         setStyle("menuButton-left_downSkin",MenuButtonLeft_downSkin);
         setStyle("menuButton-right_upSkin",MenuButtonRight_upSkin);
         setStyle("menuButton-right_overSkin",MenuButtonRight_overSkin);
         setStyle("menuButton-right_downSkin",MenuButtonRight_downSkin);
         setStyle("menuButton-textPadding",10);
         setStyle("menuButton-verticalTextPadding",2);
      }
   }
}

