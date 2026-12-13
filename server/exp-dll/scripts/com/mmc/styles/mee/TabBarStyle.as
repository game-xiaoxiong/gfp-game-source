package com.mmc.styles.mee
{
   public class TabBarStyle extends UIComponentStyle
   {
      
      public function TabBarStyle()
      {
         super();
         setStyle("focusRectSkin",null);
         setStyle("focusRectPadding",0);
         setStyle("textPadding",10);
         setStyle("upSkin",TextInput_upSkin);
         setStyle("disabledSkin",TextInput_disabledSkin);
         setStyle("tabButton-upSkin",Tab_upSkin);
         setStyle("tabButton-downSkin",Tab_downSkin);
         setStyle("tabButton-overSkin",Tab_overSkin);
         setStyle("tabButton-disabledSkin",Tab_disabledSkin);
         setStyle("tabButton-selectedDisabledSkin",Tab_selectedDisabledSkin);
         setStyle("tabButton-selectedUpSkin",Tab_selectedUpSkin);
         setStyle("tabButton-selectedDownSkin",Tab_selectedUpSkin);
         setStyle("tabButton-selectedOverSkin",Tab_selectedUpSkin);
         setStyle("tabButton-verticalTextPadding",2);
         setStyle("tabButton-emphasizedSkin",Button_emphasizedSkin);
         setStyle("tabButton-emphasizedPadding",2);
         setStyle("tabButton-icon",null);
         setStyle("tabButton-upIcon",null);
         setStyle("tabButton-downIcon",null);
         setStyle("tabButton-overIcon",null);
         setStyle("tabButton-disabledIcon",null);
         setStyle("tabButton-selectedDisabledIcon",null);
         setStyle("tabButton-selectedUpIcon",null);
         setStyle("tabButton-selectedDownIcon",null);
         setStyle("tabButton-selectedOverIcon",null);
      }
   }
}

