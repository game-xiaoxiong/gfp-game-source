package com.gfp.core.utils
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.FocusEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class TextInputUtil
   {
      
      private static var _inputText:TextField;
      
      private static var _confirmBtn:DisplayObject;
      
      private static var _cancelBtn:DisplayObject;
      
      private static var _maxNum:int;
      
      private static var _currentNum:int;
      
      private static var _ApplyCallBack:Function;
      
      public function TextInputUtil()
      {
         super();
      }
      
      public static function init(param1:TextField, param2:DisplayObject = null, param3:DisplayObject = null, param4:Function = null, param5:uint = 0, param6:uint = 6) : void
      {
         _inputText = param1;
         _inputText.restrict = "0-9";
         _inputText.maxChars = param6;
         _confirmBtn = param2;
         _cancelBtn = param3;
         _ApplyCallBack = param4;
         _maxNum = param5;
         _inputText.addEventListener(FocusEvent.FOCUS_OUT,onNumFocusOut);
         _inputText.addEventListener(Event.CHANGE,onTextInput);
         if(_confirmBtn)
         {
            _confirmBtn.addEventListener(MouseEvent.CLICK,onConfirm);
         }
         if(_cancelBtn)
         {
            _cancelBtn.addEventListener(MouseEvent.CLICK,onCancel);
         }
      }
      
      private static function onNumFocusOut(param1:FocusEvent) : void
      {
         _inputText.text = trimZoreHead(_inputText.text);
         var _loc2_:int = int(_inputText.text);
         if(_maxNum != 0)
         {
            if(_loc2_ > _maxNum)
            {
               _loc2_ = _maxNum;
            }
         }
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         _currentNum = _loc2_;
         _inputText.text = String(_currentNum);
      }
      
      private static function onTextInput(param1:Event) : void
      {
         _inputText.text = trimZoreHead(_inputText.text);
         var _loc2_:int = int(_inputText.text);
         if(_maxNum != 0)
         {
            if(_loc2_ > _maxNum)
            {
               _loc2_ = _maxNum;
            }
         }
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         _currentNum = _loc2_;
         _inputText.text = String(_currentNum);
      }
      
      private static function trimZoreHead(param1:String) : String
      {
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            if(param1.charAt(_loc2_) != "0")
            {
               return param1.substring(_loc2_);
            }
            _loc2_++;
         }
         return "0";
      }
      
      private static function onConfirm(param1:Event) : void
      {
         if(_ApplyCallBack != null)
         {
            _ApplyCallBack(int(_inputText.text));
         }
      }
      
      private static function onCancel(param1:Event) : void
      {
         if(_ApplyCallBack != null)
         {
            _ApplyCallBack(0);
         }
      }
      
      public static function get currentNum() : int
      {
         return _currentNum;
      }
      
      public static function destroy() : void
      {
         if(_inputText)
         {
            _inputText.removeEventListener(FocusEvent.FOCUS_OUT,onNumFocusOut);
            _inputText.removeEventListener(Event.CHANGE,onTextInput);
            _inputText = null;
         }
         if(_confirmBtn)
         {
            _confirmBtn.removeEventListener(MouseEvent.CLICK,onConfirm);
            _confirmBtn = null;
         }
         if(_cancelBtn)
         {
            _cancelBtn.removeEventListener(MouseEvent.CLICK,onCancel);
            _cancelBtn = null;
         }
      }
   }
}

