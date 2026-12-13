package com.mmc.styles.mee
{
   public class CheckBoxStyle extends BaseButtonStyle
   {
      
      public function CheckBoxStyle()
      {
         super();
         setStyle("upIcon",CheckBox_upIcon);
         setStyle("downIcon",CheckBox_downIcon);
         setStyle("overIcon",CheckBox_overIcon);
         setStyle("disabledIcon",CheckBox_disabledIcon);
         setStyle("selectedDisabledIcon",CheckBox_selectedDisabledIcon);
         setStyle("selectedUpIcon",CheckBox_selectedUpIcon);
         setStyle("selectedDownIcon",CheckBox_selectedDownIcon);
         setStyle("selectedOverIcon",CheckBox_selectedOverIcon);
         setStyle("textPadding",5);
      }
   }
}

