package com.gfp.core.ui.controller
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.text.TextFormatAlign;
   
   public class BasePanel extends Sprite
   {
      
      public static const UI_CLOSE_EVENT:String = "UI_CLOSE_EVENT";
      
      private var bg:UI_Window;
      
      private var dargBtn:SimpleButton;
      
      private var closeBtn:SimpleButton;
      
      private var titleText:TextField;
      
      private var titleTextFormat:TextFormat;
      
      public function BasePanel(param1:int, param2:int)
      {
         super();
         this.bg = new UI_Window();
         this.bg.width = param1;
         this.bg.height = param2;
         addChild(this.bg);
         if(this.bg.hasOwnProperty("dragBtn"))
         {
            this.dargBtn = this.bg.dragBtn;
            this.dargBtn.addEventListener(MouseEvent.MOUSE_DOWN,this.onDragDown);
            this.dargBtn.addEventListener(MouseEvent.MOUSE_UP,this.onMouseUP);
         }
         if(this.bg.hasOwnProperty("closeBtn"))
         {
            this.closeBtn = new UI_Close_btn();
            this.closeBtn.addEventListener(MouseEvent.CLICK,this.onClose);
            this.reSetCloseBtnPos();
            addChild(this.closeBtn);
         }
      }
      
      private function reSetCloseBtnPos() : void
      {
         var _loc1_:Sprite = this.bg.closeBtn;
         this.closeBtn.x = this.bg.width - this.closeBtn.width - 10;
         this.closeBtn.y = 3;
      }
      
      public function set title(param1:String) : void
      {
         if(this.titleText == null)
         {
            this.titleText = new TextField();
            this.titleText.mouseEnabled = false;
            this.titleTextFormat = new TextFormat();
            this.titleTextFormat.size = 20;
            this.titleTextFormat.color = 4922139;
            this.titleTextFormat.align = TextFormatAlign.CENTER;
            this.titleText.width = width;
            this.titleTextFormat.bold = true;
            this.titleText.defaultTextFormat = this.titleTextFormat;
         }
         this.titleText.text = param1;
         this.titleText.y = 12;
         addChild(this.titleText);
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(UI_CLOSE_EVENT));
      }
      
      override public function set width(param1:Number) : void
      {
         this.bg.width = param1;
         this.titleText.width = this.bg.width;
         this.reSetCloseBtnPos();
      }
      
      override public function set height(param1:Number) : void
      {
         this.bg.height = param1;
      }
      
      private function onDragDown(param1:MouseEvent) : void
      {
         startDrag();
      }
      
      private function onMouseUP(param1:MouseEvent) : void
      {
         stopDrag();
      }
   }
}

