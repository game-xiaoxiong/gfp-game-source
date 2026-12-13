package com.mmc.styles.mee
{
   public class BaseButtonStyle extends UIComponentStyle
   {
      
      public function BaseButtonStyle()
      {
         super();
         setStyle("focusRectSkin",null);
         setStyle("focusRectPadding",0);
         setStyle("upSkin",Button_upSkin);
         setStyle("downSkin",Button_downSkin);
         setStyle("overSkin",Button_overSkin);
         setStyle("disabledSkin",Button_disabledSkin);
         setStyle("selectedDisabledSkin",Button_selectedDisabledSkin);
         setStyle("selectedUpSkin",Button_selectedUpSkin);
         setStyle("selectedDownSkin",Button_selectedDownSkin);
         setStyle("selectedOverSkin",Button_selectedOverSkin);
         setStyle("repeatDelay",500);
         setStyle("repeatInterval",35);
      }
   }
}

