package org.taomee.text.formats.css
{
   import flash.text.engine.ElementFormat;
   import flash.text.engine.FontDescription;
   import flash.text.engine.FontWeight;
   
   public class FontWeightFormat
   {
      
      public function FontWeightFormat()
      {
         super();
      }
      
      public static function apply(param1:String, param2:ElementFormat) : ElementFormat
      {
         var _loc3_:FontDescription = null;
         param1 = param1.toLowerCase();
         if(param1 == FontWeight.BOLD)
         {
            _loc3_ = param2.fontDescription.clone();
            _loc3_.fontWeight = FontWeight.BOLD;
            param2.fontDescription = _loc3_;
         }
         else if(param1 == FontWeight.NORMAL)
         {
            _loc3_ = param2.fontDescription.clone();
            _loc3_.fontWeight = FontWeight.NORMAL;
            param2.fontDescription = _loc3_;
         }
         return param2;
      }
   }
}

