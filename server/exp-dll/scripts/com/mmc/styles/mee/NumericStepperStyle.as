package com.mmc.styles.mee
{
   public class NumericStepperStyle extends UIComponentStyle
   {
      
      public function NumericStepperStyle()
      {
         super();
         setStyle("focusRectSkin",null);
         setStyle("focusRectPadding",0);
         setStyle("inputField-upSkin",TextInput_upSkin);
         setStyle("inputField-disabledSkin",TextInput_disabledSkin);
         setStyle("downArrow-disabledSkin",NumericStepperDownArrow_disabledSkin);
         setStyle("downArrow-downSkin",NumericStepperDownArrow_downSkin);
         setStyle("downArrow-overSkin",NumericStepperDownArrow_overSkin);
         setStyle("downArrow-upSkin",NumericStepperDownArrow_upSkin);
         setStyle("upArrow-disabledSkin",NumericStepperUpArrow_disabledSkin);
         setStyle("upArrow-downSkin",NumericStepperUpArrow_downSkin);
         setStyle("upArrow-overSkin",NumericStepperUpArrow_overSkin);
         setStyle("upArrow-upSkin",NumericStepperUpArrow_upSkin);
      }
   }
}

