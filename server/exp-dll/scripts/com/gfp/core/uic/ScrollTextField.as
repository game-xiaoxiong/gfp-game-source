package com.gfp.core.uic
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class ScrollTextField
   {
      
      public var text:TextField;
      
      private var upBtn:SimpleButton;
      
      private var donwBtn:SimpleButton;
      
      private var thumb:MovieClip;
      
      private var thumbHeight:Number;
      
      private var startThumbY:Number;
      
      private var startStageY:Number;
      
      private var stage:Stage;
      
      private var autoHide:Boolean;
      
      private var isDrag:Boolean;
      
      private var bar:MovieClip;
      
      public function ScrollTextField(param1:MovieClip, param2:Boolean = true)
      {
         super();
         this.text = param1["sc_text"];
         this.bar = param1["sc_bar"];
         this.upBtn = this.bar["sc_upBtn"];
         this.donwBtn = this.bar["sc_downBtn"];
         this.thumb = this.bar["sc_thumb"]["thumb"];
         this.thumb.gotoAndStop(1);
         this.thumbHeight = this.bar["sc_thumb"].height;
         this.thumb.buttonMode = true;
         this.upBtn.addEventListener(MouseEvent.CLICK,this.onUpClick);
         this.donwBtn.addEventListener(MouseEvent.CLICK,this.onDownClick);
         this.thumb.addEventListener(MouseEvent.MOUSE_DOWN,this.onThumbMouseDown);
         this.text.addEventListener(Event.SCROLL,this.onScrollChange);
         this.text.addEventListener(Event.CHANGE,this.update);
         this.autoHide = param2;
      }
      
      protected function onThumbMouseDown(param1:MouseEvent) : void
      {
         if(this.stage == null)
         {
            this.stage = this.thumb.stage;
         }
         this.isDrag = true;
         this.stage.addEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMove);
         this.stage.addEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         this.thumb.gotoAndStop(2);
         this.startStageY = this.thumb.stage.mouseY;
         this.startThumbY = this.thumb.y;
      }
      
      protected function onMouseUp(param1:MouseEvent) : void
      {
         this.stage.removeEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMove);
         this.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         this.thumb.gotoAndStop(1);
         this.isDrag = false;
         this.update();
      }
      
      protected function onMouseMove(param1:MouseEvent) : void
      {
         this.thumb.x = 0;
         this.thumb.y = this.startThumbY + this.thumb.stage.mouseY - this.startStageY;
         if(this.thumb.y + this.thumb.height > this.thumbHeight)
         {
            this.thumb.y = this.thumbHeight - this.thumb.height;
         }
         if(this.thumb.y < 0)
         {
            this.thumb.y = 0;
         }
         this.update();
      }
      
      private function update(... rest) : void
      {
         var _loc2_:Number = this.thumb.y / (this.thumbHeight - this.thumb.height);
         var _loc3_:int = (this.text.maxScrollV - 1) * _loc2_ + 1;
         if(this.text.scrollV != _loc3_)
         {
            this.text.scrollV = _loc3_;
         }
         if(this.text.maxScrollV <= 1)
         {
            if(this.autoHide)
            {
               this.bar.visible = false;
            }
         }
         else if(this.autoHide)
         {
            this.bar.visible = true;
         }
      }
      
      protected function onScrollChange(param1:Event) : void
      {
         if(this.isDrag)
         {
            return;
         }
         var _loc2_:Number = (this.text.scrollV - 1) / (this.text.maxScrollV - 1);
         this.thumb.y = (this.thumbHeight - this.thumb.height) * _loc2_;
      }
      
      protected function onDownClick(param1:MouseEvent) : void
      {
         ++this.text.scrollV;
      }
      
      protected function onUpClick(param1:MouseEvent) : void
      {
         --this.text.scrollV;
      }
      
      public function destroy() : void
      {
         this.upBtn.removeEventListener(MouseEvent.CLICK,this.onUpClick);
         this.donwBtn.removeEventListener(MouseEvent.CLICK,this.onDownClick);
         this.thumb.removeEventListener(MouseEvent.MOUSE_DOWN,this.onThumbMouseDown);
         this.text.removeEventListener(Event.SCROLL,this.onScrollChange);
         this.text.removeEventListener(Event.CHANGE,this.update);
      }
   }
}

