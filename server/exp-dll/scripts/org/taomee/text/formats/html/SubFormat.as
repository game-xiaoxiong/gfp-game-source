package org.taomee.text.formats.html
{
   import flash.text.engine.ElementFormat;
   import flash.text.engine.TextBaseline;
   
   public class SubFormat
   {
      
      public function SubFormat()
      {
         super();
      }
      
      public static function apply(param1:XML, param2:ElementFormat) : ElementFormat
      {
         param2.alignmentBaseline = TextBaseline.IDEOGRAPHIC_BOTTOM;
         return param2;
      }
   }
}

