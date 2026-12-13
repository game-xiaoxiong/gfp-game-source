package org.taomee.text.formats.html
{
   import flash.text.engine.ElementFormat;
   import flash.text.engine.FontDescription;
   import flash.text.engine.FontPosture;
   
   public class EmFormat
   {
      
      public function EmFormat()
      {
         super();
      }
      
      public static function apply(param1:XML, param2:ElementFormat) : ElementFormat
      {
         var _loc3_:FontDescription = param2.fontDescription.clone();
         _loc3_.fontPosture = FontPosture.ITALIC;
         param2.fontDescription = _loc3_;
         return param2;
      }
   }
}

