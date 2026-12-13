package com.gfp.core.ui.tips
{
   import com.gfp.core.ui.UILoader;
   import flash.display.Sprite;
   import flash.net.URLRequest;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   
   public class CustomTips extends BaseTips
   {
      
      private var _content:Sprite;
      
      private var _url:String;
      
      public function CustomTips(param1:*)
      {
         var _loc2_:Sprite = null;
         var _loc3_:TextField = null;
         super(param1);
         if(param1 is Sprite)
         {
            this._content = param1 as Sprite;
         }
         else if(param1 is String)
         {
            this._content = new Tip_CommTextTips();
            _loc2_ = this._content["bg"];
            _loc3_ = this._content["msg_txt"];
            _loc3_.text = param1;
            _loc3_.autoSize = TextFieldAutoSize.LEFT;
            _loc2_.width = _loc3_.textWidth - 6;
            _loc2_.height = _loc3_.textHeight;
         }
         else if(param1 is URLRequest)
         {
            this._url = URLRequest(param1).url;
         }
      }
      
      override public function setup() : void
      {
         if(this._content)
         {
            mcContainer = this._content;
            addChild(mcContainer);
         }
         else
         {
            new UILoader(this._url,mcContainer);
         }
      }
   }
}

