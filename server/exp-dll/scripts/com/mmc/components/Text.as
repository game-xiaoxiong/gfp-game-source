package com.mmc.components
{
   import com.mmc.core.Component;
   import flash.events.Event;
   import flash.text.TextField;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   
   public class Text extends Component
   {
      
      protected var _tf:TextField;
      
      protected var _text:String = "";
      
      protected var _editable:Boolean = true;
      
      protected var _panel:Panel;
      
      protected var _selectable:Boolean = true;
      
      protected var _html:Boolean = false;
      
      public function Text(param1:String = "")
      {
         this.text = param1;
         super();
      }
      
      override protected function init() : void
      {
         super.init();
         setSize(200,100);
      }
      
      override protected function addChildren() : void
      {
         this._panel = new Panel();
         addChild(this._panel);
         this._panel.color = 16777215;
         this._tf = new TextField();
         this._tf.x = 2;
         this._tf.y = 2;
         this._tf.height = _height;
         this._tf.multiline = true;
         this._tf.wordWrap = true;
         this._tf.selectable = true;
         this._tf.type = TextFieldType.INPUT;
         this._tf.defaultTextFormat = new TextFormat(null,Style.fontSize,Style.LABEL_TEXT);
         this._tf.addEventListener(Event.CHANGE,this.onChange,false,0,true);
         addChild(this._tf);
      }
      
      override public function draw() : void
      {
         super.draw();
         this._panel.setSize(_width,_height);
         this._panel.draw();
         this._tf.width = _width - 4;
         this._tf.height = _height - 4;
         if(this._html)
         {
            this._tf.htmlText = this._text;
         }
         else
         {
            this._tf.text = this._text;
         }
         if(this._editable)
         {
            this._tf.mouseEnabled = true;
            this._tf.selectable = true;
            this._tf.type = TextFieldType.INPUT;
         }
         else
         {
            this._tf.mouseEnabled = this._selectable;
            this._tf.selectable = this._selectable;
            this._tf.type = TextFieldType.DYNAMIC;
         }
      }
      
      protected function onChange(param1:Event) : void
      {
         this._text = this._tf.text;
         dispatchEvent(param1);
      }
      
      public function set text(param1:String) : void
      {
         this._text = param1;
         if(this._text == null)
         {
            this._text = "";
         }
         invalidate();
      }
      
      public function get text() : String
      {
         return this._text;
      }
      
      public function get textField() : TextField
      {
         return this._tf;
      }
      
      public function set editable(param1:Boolean) : void
      {
         if(this._editable != param1)
         {
            this._editable = param1;
            invalidate();
         }
      }
      
      public function get editable() : Boolean
      {
         return this._editable;
      }
      
      public function set selectable(param1:Boolean) : void
      {
         if(this._selectable != param1)
         {
            this._selectable = param1;
            invalidate();
         }
      }
      
      public function get selectable() : Boolean
      {
         return this._selectable;
      }
      
      public function set html(param1:Boolean) : void
      {
         if(this._html != param1)
         {
            this._html = param1;
            invalidate();
         }
      }
      
      public function get html() : Boolean
      {
         return this._html;
      }
      
      override public function set enabled(param1:Boolean) : void
      {
         super.enabled = param1;
         this._tf.tabEnabled = param1;
      }
   }
}

