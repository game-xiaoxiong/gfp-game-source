package com.mmc.styles.mee
{
   public class ColorPickerStyle extends UIComponentStyle
   {
      
      public function ColorPickerStyle()
      {
         super();
         setStyle("focusRectSkin",null);
         setStyle("focusRectPadding",0);
         setStyle("upSkin",ColorPicker_upSkin);
         setStyle("overSkin",ColorPicker_overSkin);
         setStyle("downSkin",ColorPicker_downSkin);
         setStyle("disabledSkin",ColorPicker_disabledSkin);
         setStyle("colorWell",ColorPicker_colorWell);
         setStyle("swatchSkin",ColorPicker_swatchSkin);
         setStyle("swatchSelectedSkin",ColorPicker_swatchSelectedSkin);
         setStyle("swatchWidth",10);
         setStyle("swatchHeight",10);
         setStyle("columnCount",18);
         setStyle("swatchPadding",1);
         setStyle("textFieldSkin",ColorPicker_textFieldSkin);
         setStyle("textFieldWidth",null);
         setStyle("textFieldHeight",null);
         setStyle("textPadding",3);
         setStyle("background",ColorPicker_backgroundSkin);
         setStyle("backgroundPadding",5);
      }
   }
}

