package com.gfp.core.utils
{
   import flash.text.StyleSheet;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import org.taomee.manager.ToolTipManager;
   
   public class TextFormatUtil
   {
      
      private static var _tfm:TextFormat = new TextFormat("宋体",12,16777215,null,null,null,null,null,null,null,null,null,3);
      
      public function TextFormatUtil()
      {
         super();
      }
      
      public static function appDefaultFormatText(param1:TextField, param2:String, param3:uint) : void
      {
         _tfm.color = param3;
         _tfm.bold = false;
         _tfm.size = 14;
         _tfm.italic = false;
         _tfm.underline = false;
         appendOne(param1,param2);
      }
      
      public static function appContentFormatText(param1:TextField, param2:String, param3:Object) : void
      {
         _tfm.color = param3.color;
         _tfm.bold = param3.bold;
         _tfm.size = param3.size;
         _tfm.italic = param3.italic;
         _tfm.underline = param3.underline;
         appendOne(param1,param2);
      }
      
      public static function appSenderFormatText(param1:TextField, param2:String, param3:Boolean) : void
      {
         if(param3)
         {
            _tfm.color = ColorConstantUtil.TALK_MYSELF_NAME_COLOR;
         }
         else
         {
            _tfm.color = ColorConstantUtil.TALK_FRIEND_NAME_COLOR;
         }
         _tfm.bold = false;
         _tfm.size = 14;
         _tfm.italic = false;
         _tfm.underline = false;
         appendOne(param1,param2);
      }
      
      public static function appSeparatorFormatText(param1:TextField, param2:String, param3:uint) : void
      {
         _tfm.color = param3;
         _tfm.bold = true;
         _tfm.size = 14;
         _tfm.italic = false;
         _tfm.underline = false;
         appendOne(param1,param2);
      }
      
      public static function getEventText(param1:String, param2:String, param3:String = "#FF0000") : String
      {
         return "<a href=\'event:" + param2 + "\'><U><font color=\'" + param3 + "\'>" + param1 + "</font></U></a>";
      }
      
      public static function getRedText(param1:Object) : String
      {
         return "<font color=\'#FF0000\'>" + param1.toString() + "</font>";
      }
      
      public static function getBlueText(param1:String) : String
      {
         return "<font color=\'#0000FF\'>" + param1 + "</font>";
      }
      
      public static function getColorText(param1:String, param2:uint) : String
      {
         return "<font color=\'#" + param2.toString(16) + "\'>" + param1 + "</font>";
      }
      
      public static function getLinkStyle(param1:String, param2:String) : StyleSheet
      {
         var _loc3_:StyleSheet = new StyleSheet();
         var _loc4_:Object = new Object();
         _loc4_.color = param1;
         var _loc5_:Object = new Object();
         _loc5_.color = param2;
         _loc3_.setStyle("a:link",_loc4_);
         _loc3_.setStyle("a:hover",_loc5_);
         return _loc3_;
      }
      
      public static function getFontSizeText(param1:String, param2:uint, param3:Boolean = false) : String
      {
         param2 = param2 < 12 ? 12 : param2;
         if(param3)
         {
            return "<font size=\"20\"><b>" + param1 + "</b></font>";
         }
         return "<font size=\"20\">" + param1 + "</font>";
      }
      
      private static function appendOne(param1:TextField, param2:String) : void
      {
         param1.replaceText(param1.length,param1.length + 1,param2);
         param1.setTextFormat(_tfm,param1.length - param2.length,param1.length);
      }
      
      public static function substitute(param1:String, ... rest) : String
      {
         var _loc4_:Array = null;
         if(param1 == null)
         {
            return "";
         }
         var _loc3_:uint = uint(rest.length);
         if(_loc3_ == 1 && rest[0] is Array)
         {
            _loc4_ = rest[0] as Array;
            _loc3_ = _loc4_.length;
         }
         else
         {
            _loc4_ = rest;
         }
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            param1 = param1.replace(new RegExp("\\{" + _loc5_ + "\\}","g"),_loc4_[_loc5_]);
            _loc5_++;
         }
         return param1;
      }
      
      public static function clearTextField(param1:TextField) : void
      {
         if(param1)
         {
            param1.text = "";
         }
      }
      
      public static function setTextFieldTxt(param1:TextField, param2:Object) : void
      {
         if(param1)
         {
            param1.text = param2.toString();
         }
      }
      
      public static function textFormatTips(param1:TextField) : void
      {
         if(Boolean(param1) && param1.text != "")
         {
            ToolTipManager.add(param1,param1.text);
         }
      }
   }
}

