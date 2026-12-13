package org.taomee.text.formats.css
{
   import flash.text.engine.ElementFormat;
   import flash.text.engine.FontDescription;
   
   public class FontFamilyFormat
   {
      
      public function FontFamilyFormat()
      {
         super();
      }
      
      public static function apply(param1:String, param2:ElementFormat) : ElementFormat
      {
         var _loc3_:FontDescription = param2.fontDescription.clone();
         _loc3_.fontName = param1;
         param2.fontDescription = _loc3_;
         return param2;
      }
   }
}

