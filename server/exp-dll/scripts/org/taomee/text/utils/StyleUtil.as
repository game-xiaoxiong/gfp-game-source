package org.taomee.text.utils
{
   import flash.text.engine.ElementFormat;
   import flash.utils.Dictionary;
   import org.taomee.text.formats.css.*;
   
   public class StyleUtil
   {
      
      private static var _formatMap:Dictionary;
      
      setup();
      
      public function StyleUtil()
      {
         super();
      }
      
      private static function setup() : void
      {
         _formatMap = new Dictionary();
         _formatMap["color"] = ColorFormat;
         _formatMap["fontFamily"] = FontFamilyFormat;
         _formatMap["fontSize"] = FontSizeFormat;
         _formatMap["fontStyle"] = FontStyleFormat;
         _formatMap["fontWeight"] = FontWeightFormat;
         _formatMap["opacity"] = OpacityFormat;
         _formatMap["verticalAlign"] = VerticalAlignFormat;
      }
      
      public static function getElementFormat(param1:Object, param2:ElementFormat = null) : ElementFormat
      {
         var _loc3_:String = null;
         if(param2 == null)
         {
            param2 = new ElementFormat();
         }
         else
         {
            param2 = param2.clone();
         }
         for(_loc3_ in param1)
         {
            if(_loc3_ in _formatMap)
            {
               param2 = _formatMap[_loc3_].apply(param1[_loc3_],param2);
            }
            else if(_loc3_ in param2)
            {
               param2[_loc3_] = param1[_loc3_];
            }
         }
         return param2;
      }
   }
}

