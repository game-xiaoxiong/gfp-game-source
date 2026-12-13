package com.mmc.styles.mee
{
   public class RadioButtonStyle extends BaseButtonStyle
   {
      
      public function RadioButtonStyle()
      {
         super();
         setStyle("upIcon",RadioButton_upIcon);
         setStyle("downIcon",RadioButton_downIcon);
         setStyle("overIcon",RadioButton_overIcon);
         setStyle("disabledIcon",RadioButton_disabledIcon);
         setStyle("selectedDisabledIcon",RadioButton_selectedDisabledIcon);
         setStyle("selectedUpIcon",RadioButton_selectedUpIcon);
         setStyle("selectedDownIcon",RadioButton_selectedDownIcon);
         setStyle("selectedOverIcon",RadioButton_selectedOverIcon);
         setStyle("textPadding",5);
      }
   }
}

