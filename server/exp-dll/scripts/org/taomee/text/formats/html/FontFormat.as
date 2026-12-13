package org.taomee.text.formats.html
{
   import flash.text.engine.ElementFormat;
   import flash.text.engine.FontDescription;
   import org.taomee.text.formats.css.ColorFormat;
   import org.taomee.text.utils.HtmlProp;
   
   public class FontFormat
   {
      
      public function FontFormat()
      {
         super();
      }
      
      public static function apply(param1:XML, param2:ElementFormat) : ElementFormat
      {
         var _loc3_:String = null;
         var _loc4_:FontDescription = null;
         if(HtmlProp.color in param1)
         {
            _loc3_ = String(param1.@color);
            if(_loc3_ != "")
            {
               param2 = ColorFormat.apply(_loc3_,param2);
            }
         }
         if(HtmlProp.size in param1)
         {
            _loc3_ = String(param1.@size);
            if(_loc3_ != "")
            {
               param2.fontSize = Number(_loc3_);
            }
         }
         if(HtmlProp.face in param1)
         {
            _loc3_ = String(param1.@face);
            if(_loc3_ != "")
            {
               _loc4_ = param2.fontDescription.clone();
               _loc4_.fontName = _loc3_;
               param2.fontDescription = _loc4_;
            }
         }
         return param2;
      }
   }
}

