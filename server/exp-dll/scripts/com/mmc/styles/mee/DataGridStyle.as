package com.mmc.styles.mee
{
   public class DataGridStyle extends SelectableListStyle
   {
      
      public function DataGridStyle()
      {
         super();
         setStyle("skin",DataGrid_skin);
         setStyle("headerSortArrowDescSkin",HeaderSortArrow_descIcon);
         setStyle("headerSortArrowAscSkin",HeaderSortArrow_ascIcon);
         setStyle("columnStretchCursorSkin",DataGrid_stretchCursor);
         setStyle("columnDividerSkin",null);
         setStyle("header-upSkin",HeaderRenderer_upSkin);
         setStyle("header-downSkin",HeaderRenderer_downSkin);
         setStyle("header-overSkin",HeaderRenderer_overSkin);
         setStyle("header-disabledSkin",HeaderRenderer_disabledSkin);
         setStyle("header-textFormat",getStyle("textFormat"));
         setStyle("header-disabledTextFormat",getStyle("disabledTextFormat"));
         setStyle("header-textPadding",5);
         setStyle("header-embedFonts",false);
      }
   }
}

