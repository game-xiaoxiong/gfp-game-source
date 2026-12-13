package org.taomee.text.formats.css
{
   import flash.text.engine.ElementFormat;
   
   public class ColorFormat
   {
      
      protected static const aqua:uint = 65535;
      
      protected static const black:uint = 0;
      
      protected static const blue:uint = 255;
      
      protected static const fuchsia:uint = 16711935;
      
      protected static const gray:uint = 8421504;
      
      protected static const green:uint = 32768;
      
      protected static const lime:uint = 65280;
      
      protected static const maroon:uint = 8388608;
      
      protected static const navy:uint = 128;
      
      protected static const olive:uint = 8421376;
      
      protected static const purple:uint = 8388736;
      
      protected static const red:uint = 16711680;
      
      protected static const silver:uint = 12632256;
      
      protected static const teal:uint = 32896;
      
      protected static const white:uint = 16777215;
      
      protected static const yellow:uint = 16776960;
      
      public function ColorFormat()
      {
         super();
      }
      
      public static function apply(param1:String, param2:ElementFormat) : ElementFormat
      {
         param1 = param1.toLowerCase();
         if(param1.indexOf("#") != -1)
         {
            param2.color = parseInt(param1.replace("#",""),16);
         }
         else if(ColorFormat[param1])
         {
            param2.color = ColorFormat[param1];
         }
         return param2;
      }
   }
}

