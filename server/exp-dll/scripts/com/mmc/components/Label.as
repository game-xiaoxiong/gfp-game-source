package com.mmc.components
{
   import com.mmc.core.Component;
   import flash.events.Event;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   
   public class Label extends Component
   {
      
      protected var _autoSize:Boolean = true;
      
      protected var _text:String = "";
      
      protected var _tf:TextField;
      
      public function Label(param1:String = "")
      {
         this.text = param1;
         super();
      }
      
      override protected function init() : void
      {
         super.init();
         mouseEnabled = false;
         mouseChildren = false;
      }
      
      override protected function addChildren() : void
      {
         _height = 18;
         this._tf = new TextField();
         this._tf.selectable = false;
         this._tf.mouseEnabled = false;
         this._tf.defaultTextFormat = new TextFormat(null,Style.fontSize,Style.LABEL_TEXT);
         this._tf.text = this._text;
         addChild(this._tf);
         this.draw();
      }
      
      override public function draw() : void
      {
         super.draw();
         this._tf.text = this._text;
         if(this._autoSize)
         {
            this._tf.autoSize = TextFieldAutoSize.LEFT;
            _width = this._tf.width;
            dispatchEvent(new Event(Event.RESIZE));
         }
         else
         {
            this._tf.autoSize = TextFieldAutoSize.NONE;
            this._tf.width = _width;
         }
         this._tf.height = _height;
      }
      
      public function set text(param1:String) : void
      {
         if(this._text != param1)
         {
            this._text = param1;
            if(this._text == null)
            {
               this._text = "";
            }
            invalidate();
         }
      }
      
      public function get text() : String
      {
         return this._text;
      }
      
      public function set autoSize(param1:Boolean) : void
      {
         if(this._autoSize != param1)
         {
            this._autoSize = param1;
            invalidate();
         }
      }
      
      public function get autoSize() : Boolean
      {
         return this._autoSize;
      }
      
      public function get textField() : TextField
      {
         return this._tf;
      }
   }
}

