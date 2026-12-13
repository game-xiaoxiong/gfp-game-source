package com.gfp.core.ui.loading
{
   import flash.display.DisplayObjectContainer;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   
   public class TitleOnlyLoading extends BaseLoading implements ILoading
   {
      
      private static const KEY:String = "titleOnlyLoading";
      
      protected var _titleText:TextField;
      
      public function TitleOnlyLoading(param1:DisplayObjectContainer, param2:String = "Loading...", param3:Boolean = false)
      {
         super(param1,param3);
         this._titleText = _loadingBar["content_txt"];
         if(this._titleText)
         {
            this._titleText.autoSize = TextFieldAutoSize.CENTER;
            this._titleText.text = param2;
         }
      }
      
      override public function set title(param1:String) : void
      {
         if(this._titleText)
         {
            this._titleText.text = param1;
         }
      }
      
      override public function destroy() : void
      {
         this._titleText = null;
         super.destroy();
      }
      
      override public function get key() : String
      {
         return KEY;
      }
   }
}

