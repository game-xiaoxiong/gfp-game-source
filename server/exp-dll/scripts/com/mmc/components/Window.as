package com.mmc.components
{
   import com.mmc.core.Component;
   import flash.display.DisplayObjectContainer;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class Window extends Component
   {
      
      protected var _title:String;
      
      protected var _titleBar:Panel;
      
      protected var _titleLabel:Label;
      
      protected var _panel:Panel;
      
      protected var _color:int = -1;
      
      protected var _shadow:Boolean = true;
      
      protected var _draggable:Boolean = true;
      
      protected var _minimizeButton:Sprite;
      
      protected var _hasMinimizeButton:Boolean = false;
      
      protected var _minimized:Boolean = false;
      
      protected var _hasCloseButton:Boolean;
      
      protected var _closeButton:PushButton;
      
      protected var _grips:Shape;
      
      public function Window(param1:String = "Window")
      {
         this._title = param1;
         super();
      }
      
      override protected function init() : void
      {
         super.init();
         setSize(100,100);
      }
      
      override protected function addChildren() : void
      {
         this._titleBar = new Panel();
         addChild(this._titleBar);
         this._titleBar.filters = [];
         this._titleBar.buttonMode = true;
         this._titleBar.useHandCursor = true;
         this._titleBar.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseGoDown,false,0,true);
         this._titleBar.height = 20;
         this._titleLabel = new Label(this._title);
         this._titleLabel.move(5,1);
         this._titleBar.content.addChild(this._titleLabel);
         this._grips = new Shape();
         var _loc1_:int = 0;
         while(_loc1_ < 4)
         {
            this._grips.graphics.lineStyle(1,16777215,0.55);
            this._grips.graphics.moveTo(0,3 + _loc1_ * 4);
            this._grips.graphics.lineTo(100,3 + _loc1_ * 4);
            this._grips.graphics.lineStyle(1,0,0.125);
            this._grips.graphics.moveTo(0,4 + _loc1_ * 4);
            this._grips.graphics.lineTo(100,4 + _loc1_ * 4);
            _loc1_++;
         }
         this._titleBar.content.addChild(this._grips);
         this._grips.visible = false;
         this._panel = new Panel();
         this._panel.move(0,20);
         addChild(this._panel);
         this._panel.visible = !this._minimized;
         this._minimizeButton = new Sprite();
         this._minimizeButton.graphics.beginFill(0,0);
         this._minimizeButton.graphics.drawRect(-10,-10,20,20);
         this._minimizeButton.graphics.endFill();
         this._minimizeButton.graphics.beginFill(0,0.35);
         this._minimizeButton.graphics.moveTo(-5,-3);
         this._minimizeButton.graphics.lineTo(5,-3);
         this._minimizeButton.graphics.lineTo(0,4);
         this._minimizeButton.graphics.lineTo(-5,-3);
         this._minimizeButton.graphics.endFill();
         this._minimizeButton.x = 10;
         this._minimizeButton.y = 10;
         this._minimizeButton.useHandCursor = true;
         this._minimizeButton.buttonMode = true;
         this._minimizeButton.addEventListener(MouseEvent.CLICK,this.onMinimize,false,0,true);
         this._closeButton = new PushButton("");
         this._closeButton.move(82,4);
         this._closeButton.addEventListener(MouseEvent.CLICK,this.onClose,false,0,true);
         this._closeButton.setSize(12,12);
         filters = [Style.getShadow(4,false)];
      }
      
      override public function draw() : void
      {
         super.draw();
         this._titleBar.color = this._color;
         this._panel.color = this._color;
         this._titleBar.width = width;
         this._titleBar.draw();
         this._titleLabel.x = this._hasMinimizeButton ? 20 : 5;
         this._closeButton.x = _width - 16;
         this._grips.x = this._titleLabel.x + this._titleLabel.width;
         if(this._hasCloseButton)
         {
            this._grips.width = this._closeButton.x - this._grips.x - 2;
         }
         else
         {
            this._grips.width = _width - this._grips.x - 2;
         }
         this._panel.setSize(_width,_height - 20);
         this._panel.draw();
      }
      
      protected function onMouseGoDown(param1:MouseEvent) : void
      {
         if(this._draggable)
         {
            this.startDrag();
            stage.addEventListener(MouseEvent.MOUSE_UP,this.onMouseGoUp,false,0,true);
            parent.addChild(this);
         }
         dispatchEvent(new Event(Event.SELECT));
      }
      
      protected function onMouseGoUp(param1:MouseEvent) : void
      {
         this.stopDrag();
         stage.removeEventListener(MouseEvent.MOUSE_UP,this.onMouseGoUp);
      }
      
      protected function onMinimize(param1:MouseEvent) : void
      {
         this.minimized = !this.minimized;
      }
      
      protected function onClose(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(Event.CLOSE));
      }
      
      public function set shadow(param1:Boolean) : void
      {
         this._shadow = param1;
         if(this._shadow)
         {
            filters = [Style.getShadow(4,false)];
         }
         else
         {
            filters = [];
         }
      }
      
      public function get shadow() : Boolean
      {
         return this._shadow;
      }
      
      public function set color(param1:int) : void
      {
         this._color = param1;
         invalidate();
      }
      
      public function get color() : int
      {
         return this._color;
      }
      
      public function set title(param1:String) : void
      {
         this._title = param1;
         this._titleLabel.text = this._title;
      }
      
      public function get title() : String
      {
         return this._title;
      }
      
      public function get content() : DisplayObjectContainer
      {
         return this._panel.content;
      }
      
      public function set draggable(param1:Boolean) : void
      {
         this._draggable = param1;
         this._titleBar.buttonMode = this._draggable;
         this._titleBar.useHandCursor = this._draggable;
      }
      
      public function get draggable() : Boolean
      {
         return this._draggable;
      }
      
      public function set hasMinimizeButton(param1:Boolean) : void
      {
         this._hasMinimizeButton = param1;
         if(this._hasMinimizeButton)
         {
            addChild(this._minimizeButton);
         }
         else if(contains(this._minimizeButton))
         {
            removeChild(this._minimizeButton);
         }
         invalidate();
      }
      
      public function get hasMinimizeButton() : Boolean
      {
         return this._hasMinimizeButton;
      }
      
      public function set minimized(param1:Boolean) : void
      {
         this._minimized = param1;
         if(this._minimized)
         {
            if(contains(this._panel))
            {
               removeChild(this._panel);
            }
            this._minimizeButton.rotation = -90;
         }
         else
         {
            if(!contains(this._panel))
            {
               addChild(this._panel);
            }
            this._minimizeButton.rotation = 0;
         }
         dispatchEvent(new Event(Event.RESIZE));
      }
      
      public function get minimized() : Boolean
      {
         return this._minimized;
      }
      
      override public function get height() : Number
      {
         if(contains(this._panel))
         {
            return super.height;
         }
         return 20;
      }
      
      public function set hasCloseButton(param1:Boolean) : void
      {
         this._hasCloseButton = param1;
         if(this._hasCloseButton)
         {
            this._titleBar.content.addChild(this._closeButton);
         }
         else if(this._titleBar.content.contains(this._closeButton))
         {
            this._titleBar.content.removeChild(this._closeButton);
         }
         invalidate();
      }
      
      public function get hasCloseButton() : Boolean
      {
         return this._hasCloseButton;
      }
      
      public function get titleBar() : Panel
      {
         return this._titleBar;
      }
      
      public function set titleBar(param1:Panel) : void
      {
         this._titleBar = param1;
      }
      
      public function get grips() : Shape
      {
         return this._grips;
      }
   }
}

