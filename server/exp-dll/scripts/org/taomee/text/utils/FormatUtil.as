package org.taomee.text.utils
{
   import flash.text.engine.ElementFormat;
   import flash.utils.Dictionary;
   import org.taomee.text.formats.html.*;
   
   public class FormatUtil
   {
      
      private static var _formatMap:Dictionary;
      
      setup();
      
      public function FormatUtil()
      {
         super();
      }
      
      private static function setup() : void
      {
         _formatMap = new Dictionary();
         _formatMap[HtmlLabel.SUP] = SupFormat;
         _formatMap[HtmlLabel.SUB] = SubFormat;
         _formatMap[HtmlLabel.B] = BFormat;
         _formatMap[HtmlLabel.STRONG] = BFormat;
         _formatMap[HtmlLabel.FONT] = FontFormat;
         _formatMap[HtmlLabel.EM] = EmFormat;
         _formatMap[HtmlLabel.I] = EmFormat;
      }
      
      public static function getElementFormat(param1:String, param2:XML, param3:ElementFormat = null) : ElementFormat
      {
         if(param3 == null)
         {
            param3 = new ElementFormat();
         }
         else
         {
            param3 = param3.clone();
         }
         if(param1 in _formatMap)
         {
            param3 = _formatMap[param1].apply(param2,param3);
         }
         return param3;
      }
   }
}

