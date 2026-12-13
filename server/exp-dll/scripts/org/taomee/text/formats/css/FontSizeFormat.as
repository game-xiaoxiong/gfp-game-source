package org.taomee.text.formats.css
{
   import flash.text.engine.ElementFormat;
   
   public class FontSizeFormat
   {
      
      public function FontSizeFormat()
      {
         super();
      }
      
      public static function apply(param1:String, param2:ElementFormat) : ElementFormat
      {
         if(param1.indexOf("%") != -1)
         {
            param2.fontSize *= Number(param1.replace("%","")) / 100;
         }
         else
         {
            param2.fontSize = parseInt(param1,10);
         }
         return param2;
      }
   }
}

