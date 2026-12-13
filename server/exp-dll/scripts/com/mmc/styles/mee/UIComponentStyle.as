package com.mmc.styles.mee
{
   import com.mmc.styles.CSSStyleDeclaration;
   import flash.text.TextFormat;
   
   public class UIComponentStyle extends CSSStyleDeclaration
   {
      
      public function UIComponentStyle()
      {
         super();
         setStyle("focusRectSkin",focusRect_skin);
         setStyle("focusRectPadding",2);
         setStyle("textFormat",new TextFormat(null,null,0));
         setStyle("selectedTextFormat",new TextFormat(null,null,0,true));
         setStyle("disabledTextFormat",new TextFormat(null,null,10066329));
         setStyle("textPadding",0);
         setStyle("embedFonts",false);
      }
   }
}

