package com.mmc.styles.mee
{
   public class TextInputStyle extends UIComponentStyle
   {
      
      public function TextInputStyle()
      {
         super();
         setStyle("focusRectSkin",null);
         setStyle("focusRectPadding",0);
         setStyle("upSkin",TextInput_upSkin);
         setStyle("disabledSkin",TextInput_disabledSkin);
      }
   }
}

