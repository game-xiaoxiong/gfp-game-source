package org.taomee.text.formats.css
{
   import flash.text.engine.ElementFormat;
   
   public class OpacityFormat
   {
      
      public function OpacityFormat()
      {
         super();
      }
      
      public static function apply(param1:String, param2:ElementFormat) : ElementFormat
      {
         param2.alpha = 1 - Number(param1);
         return param2;
      }
   }
}

