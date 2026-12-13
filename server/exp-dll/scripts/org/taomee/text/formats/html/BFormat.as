package org.taomee.text.formats.html
{
   import flash.text.engine.ElementFormat;
   import flash.text.engine.FontDescription;
   import flash.text.engine.FontWeight;
   
   public class BFormat
   {
      
      public function BFormat()
      {
         super();
      }
      
      public static function apply(param1:XML, param2:ElementFormat) : ElementFormat
      {
         var _loc3_:FontDescription = param2.fontDescription.clone();
         _loc3_.fontWeight = FontWeight.BOLD;
         param2.fontDescription = _loc3_;
         return param2;
      }
   }
}

