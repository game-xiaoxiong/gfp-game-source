package com.mmc.styles.mee
{
   public class MenuItemRendererStyle extends ItemRendererStyle
   {
      
      public function MenuItemRendererStyle()
      {
         super();
         setStyle("textPadding",3);
         setStyle("branchIcon",Menu_branchIcon);
         setStyle("checkIcon",Menu_checkIcon);
         setStyle("radioIcon",Menu_radioIcon);
         setStyle("separatorSkin",Menu_separatorSkin);
      }
   }
}

