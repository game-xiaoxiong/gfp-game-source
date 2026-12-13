package com.mmc.styles.mee
{
   public class ComboBoxStyle extends UIComponentStyle
   {
      
      public function ComboBoxStyle()
      {
         super();
         setStyle("focusRectSkin",null);
         setStyle("focusRectPadding",0);
         setStyle("textPadding",3);
         setStyle("buttonWidth",24);
         setStyle("background-upSkin",ComboBox_upSkin);
         setStyle("background-downSkin",ComboBox_downSkin);
         setStyle("background-overSkin",ComboBox_overSkin);
         setStyle("background-disabledSkin",ComboBox_disabledSkin);
         setStyle("list-skin",null);
         setStyle("list-disabledAlpha",0);
         setStyle("list-contentPadding",0);
         setStyle("list-downArrow-disabledSkin",ScrollBar_arrowDown_disabledSkin);
         setStyle("list-downArrow-downSkin",ScrollBar_arrowDown_downSkin);
         setStyle("list-downArrow-overSkin",ScrollBar_arrowDown_overSkin);
         setStyle("list-downArrow-upSkin",ScrollBar_arrowDown_upSkin);
         setStyle("list-upArrow-disabledSkin",ScrollBar_arrowUp_disabledSkin);
         setStyle("list-upArrow-downSkin",ScrollBar_arrowUp_downSkin);
         setStyle("list-upArrow-overSkin",ScrollBar_arrowUp_overSkin);
         setStyle("list-upArrow-upSkin",ScrollBar_arrowUp_upSkin);
         setStyle("list-thumb-disabledSkin",ScrollBar_thumb_upSkin);
         setStyle("list-thumb-downSkin",ScrollBar_thumb_downSkin);
         setStyle("list-thumb-overSkin",ScrollBar_thumb_overSkin);
         setStyle("list-thumb-upSkin",ScrollBar_thumb_upSkin);
         setStyle("list-thumb-icon",ScrollBar_thumb_icon);
         setStyle("list-track-disabledSkin",ScrollBar_track_skin);
         setStyle("list-track-downSkin",ScrollBar_track_skin);
         setStyle("list-track-overSkin",ScrollBar_track_skin);
         setStyle("list-track-upSkin",ScrollBar_track_skin);
         setStyle("list-textFormat",getStyle("textFormat"));
         setStyle("list-disabledTextFormat",getStyle("disabledTextFormat"));
         setStyle("inputField-upSkin",null);
         setStyle("inputField-disabledSkin",null);
      }
   }
}

