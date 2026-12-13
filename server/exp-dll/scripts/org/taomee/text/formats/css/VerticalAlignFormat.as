package org.taomee.text.formats.css
{
   import flash.text.engine.ElementFormat;
   import flash.text.engine.TextBaseline;
   
   public class VerticalAlignFormat
   {
      
      public function VerticalAlignFormat()
      {
         super();
      }
      
      public static function apply(param1:String, param2:ElementFormat) : ElementFormat
      {
         param1 = param1.toLowerCase();
         if(param1 == "sup")
         {
            param2.alignmentBaseline = TextBaseline.IDEOGRAPHIC_TOP;
         }
         else if(param1 == "sub")
         {
            param2.alignmentBaseline = TextBaseline.IDEOGRAPHIC_BOTTOM;
         }
         return param2;
      }
   }
}

