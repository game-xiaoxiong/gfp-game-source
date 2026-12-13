package org.taomee.text.formats.css
{
   import flash.text.engine.ElementFormat;
   import flash.text.engine.FontDescription;
   import flash.text.engine.FontPosture;
   
   public class FontStyleFormat
   {
      
      public function FontStyleFormat()
      {
         super();
      }
      
      public static function apply(param1:String, param2:ElementFormat) : ElementFormat
      {
         var _loc3_:FontDescription = null;
         param1 = param1.toLowerCase();
         if(param1 == FontPosture.ITALIC)
         {
            _loc3_ = param2.fontDescription.clone();
            _loc3_.fontPosture = FontPosture.ITALIC;
            param2.fontDescription = _loc3_;
         }
         else if(param1 == FontPosture.NORMAL)
         {
            _loc3_ = param2.fontDescription.clone();
            _loc3_.fontPosture = FontPosture.NORMAL;
            param2.fontDescription = _loc3_;
         }
         return param2;
      }
   }
}

