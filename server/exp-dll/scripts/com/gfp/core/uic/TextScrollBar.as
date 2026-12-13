package com.gfp.core.uic
{
   import flash.display.DisplayObjectContainer;
   import flash.display.InteractiveObject;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   
   public class TextScrollBar
   {
      
      private var _tf:TextField;
      
      private var _thumb:Sprite;
      
      private var _track:InteractiveObject;
      
      private var _upBtn:SimpleButton;
      
      private var _downBtn:SimpleButton;
      
      private var _scrollRect:Rectangle;
      
      private var _upNum:Number = 0;
      
      private var _downNum:Number = 0;
      
      private var _maxCount:int;
      
      private var _isTrackAlone:Boolean;
      
      private var _ui:DisplayObjectContainer;
      
      private var _isDisplayAlone:Boolean;
      
      private var _autoScollEnable:Boolean = true;
      
      public function TextScrollBar(param1:DisplayObjectContainer, param2:TextField, param3:Boolean = false, param4:Boolean = true)
      {
         super();
         this._ui = param1;
         this._thumb = param1["ScrollThumb"];
         this._track = param1["ScrollTrack"];
         this._upBtn = param1["ScrollArrowUp_Button"];
         this._downBtn = param1["ScrollArrowDown_Button"];
         this._tf = param2;
         this._isTrackAlone = param3;
         this._isDisplayAlone = param4;
         this.init();
      }
      
      private function init() : void
      {
         if(this._upBtn)
         {
            this._upNum = this._upBtn.height;
            this._upBtn.x = this._track.x + 3;
            this._upBtn.y = this._track.y;
            this._upBtn.mouseEnabled = false;
         }
         if(this._downBtn)
         {
            this._downNum = this._downBtn.height;
            this._downBtn.x = this._track.x + 2;
            this._downBtn.y = this._track.y + this._track.height - this._downBtn.height;
            this._downBtn.mouseEnabled = false;
         }
         this._thumb.buttonMode = true;
         this._thumb.mouseEnabled = false;
         this.upDateScroll();
         this._thumb.x = this._scrollRect.x;
         this._thumb.y = this._scrollRect.y;
         this.setThumbVistable(false);
         this._maxCount = this._tf.height / 16;
      }
      
      public function checkScroll() : void
      {
         if(this._tf.maxScrollV > 1)
         {
            this._tf.scrollV = this._tf.maxScrollV;
            this.onTxtScroll(null);
            if(!this._thumb.mouseEnabled)
            {
               this._thumb.mouseEnabled = true;
               this.setThumbVistable(true);
               this._thumb.addEventListener(MouseEvent.MOUSE_DOWN,this.onBarBallDown);
               this._track.addEventListener(MouseEvent.MOUSE_DOWN,this.onBackDown);
               this.addTxtScrollEvent();
               if(this._upBtn)
               {
                  this._upBtn.mouseEnabled = true;
                  this._upBtn.addEventListener(MouseEvent.MOUSE_DOWN,this.onUpDown);
               }
               if(this._downBtn)
               {
                  this._downBtn.mouseEnabled = true;
                  this._downBtn.addEventListener(MouseEvent.MOUSE_DOWN,this.onDownDown);
               }
            }
         }
         else if(this._thumb.mouseEnabled)
         {
            this._thumb.mouseEnabled = false;
            this.setThumbVistable(false);
            this._thumb.y = this._scrollRect.y;
            this._thumb.removeEventListener(MouseEvent.MOUSE_DOWN,this.onBarBallDown);
            this._track.removeEventListener(MouseEvent.MOUSE_DOWN,this.onBackDown);
            this.removeTxtScrollEvent();
            if(this._upBtn)
            {
               this._upBtn.mouseEnabled = false;
               this._upBtn.removeEventListener(MouseEvent.MOUSE_DOWN,this.onUpDown);
               this._upBtn.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onUpUp);
            }
            if(this._downBtn)
            {
               this._downBtn.mouseEnabled = false;
               this._downBtn.removeEventListener(MouseEvent.MOUSE_DOWN,this.onDownDown);
               this._downBtn.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onDownUp);
            }
         }
      }
      
      public function destroy() : void
      {
         if(this._tf.maxScrollV > 1)
         {
            this._thumb.removeEventListener(MouseEvent.MOUSE_DOWN,this.onBarBallDown);
            this._track.removeEventListener(MouseEvent.MOUSE_DOWN,this.onBackDown);
            this.removeTxtScrollEvent();
         }
         if(this._upBtn)
         {
            this._upBtn.removeEventListener(MouseEvent.MOUSE_DOWN,this.onUpDown);
            this._upBtn.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onUpUp);
            this._upBtn = null;
         }
         if(this._downBtn)
         {
            this._downBtn.removeEventListener(MouseEvent.MOUSE_DOWN,this.onDownDown);
            this._downBtn.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onDownUp);
            this._downBtn = null;
         }
         this._tf = null;
         this._thumb = null;
         this._track = null;
         this._scrollRect = null;
      }
      
      public function setTrackHeight(param1:int) : void
      {
         this._track.height = param1;
         this.init();
         this.checkScroll();
      }
      
      public function getTrackHeight() : int
      {
         return this._track.height;
      }
      
      public function setAutoScollEnable(param1:Boolean) : void
      {
         this._autoScollEnable = param1;
         if(param1)
         {
            this.addTxtScrollEvent();
         }
         else
         {
            this.removeTxtScrollEvent();
         }
      }
      
      private function upDateScroll() : void
      {
         this._scrollRect = new Rectangle(this._track.x - (this._thumb.width - this._track.width) / 2,this._track.y + this._upNum,0,this._track.height - this._thumb.height - this._upNum - this._downNum);
      }
      
      private function onBarBallDown(param1:MouseEvent) : void
      {
         this._thumb.startDrag(false,this._scrollRect);
         this._thumb.stage.addEventListener(MouseEvent.MOUSE_MOVE,this.onBarBlockMove);
         this._thumb.stage.addEventListener(MouseEvent.MOUSE_UP,this.onBarBallUp);
         this._thumb.removeEventListener(MouseEvent.MOUSE_DOWN,this.onBarBallDown);
         this.removeTxtScrollEvent();
      }
      
      private function onBarBlockMove(param1:MouseEvent) : void
      {
         this._tf.scrollV = Math.round((this._thumb.y - this._scrollRect.y) / this._scrollRect.height * this._tf.maxScrollV);
      }
      
      private function onBarBallUp(param1:MouseEvent) : void
      {
         this._thumb.stopDrag();
         this.addTxtScrollEvent();
         this._thumb.addEventListener(MouseEvent.MOUSE_DOWN,this.onBarBallDown);
         this._thumb.stage.removeEventListener(MouseEvent.MOUSE_MOVE,this.onBarBlockMove);
         this._thumb.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onBarBallUp);
      }
      
      private function onTxtScroll(param1:Event) : void
      {
         var _loc2_:Number = NaN;
         if(this._tf.scrollV == 1)
         {
            _loc2_ = 0;
         }
         else
         {
            _loc2_ = this._tf.scrollV / this._tf.maxScrollV;
         }
         this._thumb.y = this._scrollRect.y + this._scrollRect.height * _loc2_;
      }
      
      private function onBackDown(param1:MouseEvent) : void
      {
         this._thumb.y = (this._track.parent.mouseY - this._scrollRect.y) / this._track.height * this._scrollRect.height + this._scrollRect.y;
         this.onBarBlockMove(null);
      }
      
      private function addTxtScrollEvent() : void
      {
         if(this._autoScollEnable)
         {
            this._tf.addEventListener(Event.SCROLL,this.onTxtScroll);
         }
      }
      
      private function removeTxtScrollEvent() : void
      {
         this._tf.removeEventListener(Event.SCROLL,this.onTxtScroll);
      }
      
      private function onUpDown(param1:MouseEvent) : void
      {
         this._upBtn.addEventListener(Event.ENTER_FRAME,this.onUpEnter);
         this._upBtn.stage.addEventListener(MouseEvent.MOUSE_UP,this.onUpUp);
      }
      
      private function onUpUp(param1:MouseEvent) : void
      {
         this._upBtn.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onUpUp);
         this._upBtn.removeEventListener(Event.ENTER_FRAME,this.onUpEnter);
      }
      
      private function onUpEnter(param1:Event) : void
      {
         if(this._thumb.y >= this._scrollRect.y)
         {
            this._thumb.y -= 3;
            this.onBarBlockMove(null);
         }
         else
         {
            this._thumb.y = this._scrollRect.y;
            this._upBtn.removeEventListener(Event.ENTER_FRAME,this.onUpEnter);
         }
      }
      
      private function onDownDown(param1:MouseEvent) : void
      {
         this._downBtn.addEventListener(Event.ENTER_FRAME,this.onDownEnter);
         this._downBtn.stage.addEventListener(MouseEvent.MOUSE_UP,this.onDownUp);
      }
      
      private function onDownUp(param1:MouseEvent) : void
      {
         this._downBtn.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onDownUp);
         this._downBtn.removeEventListener(Event.ENTER_FRAME,this.onDownEnter);
      }
      
      private function onDownEnter(param1:Event) : void
      {
         if(this._thumb.y <= this._scrollRect.bottom)
         {
            this._thumb.y += 3;
            this.onBarBlockMove(null);
         }
         else
         {
            this._thumb.y = this._scrollRect.bottom;
            this._downBtn.removeEventListener(Event.ENTER_FRAME,this.onDownEnter);
         }
      }
      
      private function setThumbVistable(param1:Boolean) : void
      {
         if(this._isTrackAlone)
         {
            this._thumb.visible = true;
            return;
         }
         if(!this._isDisplayAlone && !param1)
         {
            this._ui.visible = false;
            return;
         }
         if(param1)
         {
            this._ui.visible = true;
         }
         this._thumb.visible = param1;
      }
   }
}

