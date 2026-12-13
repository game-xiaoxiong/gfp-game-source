package com.gfp.core.uic
{
   import flash.display.DisplayObjectContainer;
   import flash.display.InteractiveObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   
   public class UIVScrollBar extends EventDispatcher
   {
      
      private var _thumb:Sprite;
      
      private var _track:InteractiveObject;
      
      private var _leftBtn:InteractiveObject;
      
      private var _rightBtn:InteractiveObject;
      
      private var _wheelObject:InteractiveObject;
      
      private var _scrollRect:Rectangle;
      
      private var _pageSize:int;
      
      private var _per:Number = 0;
      
      private var _scrollPosition:int = 0;
      
      private var _maxScrollPosition:int = 0;
      
      private var _pageScrollSize:uint = 1;
      
      private var _leftNum:Number = 0;
      
      private var _rightNum:Number = 0;
      
      public function UIVScrollBar(param1:DisplayObjectContainer)
      {
         super();
         this._thumb = param1["ScrollThumb"];
         this._track = param1["ScrollTrack"];
         this._leftBtn = param1["ScrollLeft_Button"];
         this._rightBtn = param1["ScrollRight_Button"];
         this.initBtns();
         this._thumb.buttonMode = true;
         this._thumb.mouseEnabled = false;
         this._thumb.x = this._scrollRect.x;
         this._thumb.y = this._scrollRect.y;
         this._thumb.visible = false;
      }
      
      private function initBtns() : void
      {
         if(this._leftBtn)
         {
            this._leftNum = this._leftBtn.width;
            this._leftBtn.x = this._track.x;
            this._leftBtn.y = this._track.y + (this._track.height - this._leftBtn.height) / 2;
            this._leftBtn.mouseEnabled = false;
         }
         if(this._rightBtn)
         {
            this._rightNum = this._rightBtn.width;
            this._rightBtn.x = this._track.x + this._track.width - this._rightBtn.width;
            this._rightBtn.y = this._track.y + (this._track.height - this._rightBtn.height) / 2;
            this._rightBtn.mouseEnabled = false;
         }
         this.upDateScroll();
      }
      
      public function get pageSize() : int
      {
         return this._pageSize;
      }
      
      public function set pageSize(param1:int) : void
      {
         this._pageSize = param1;
      }
      
      public function get pageScrollSize() : int
      {
         return this._pageScrollSize;
      }
      
      public function set pageScrollSize(param1:int) : void
      {
         this._pageScrollSize = param1;
      }
      
      public function get scrollPosition() : int
      {
         return this._scrollPosition;
      }
      
      public function set scrollPosition(param1:int) : void
      {
         if(param1 < 0 || param1 > this._maxScrollPosition)
         {
            return;
         }
         this._scrollPosition = param1;
         this._thumb.x = this._scrollPosition * this._per + this._scrollRect.x;
         dispatchEvent(new MouseEvent(MouseEvent.MOUSE_MOVE));
      }
      
      public function get maxScrollPosition() : int
      {
         return this._maxScrollPosition;
      }
      
      public function set maxScrollPosition(param1:int) : void
      {
         this._maxScrollPosition = param1;
         this._thumb.x = this._scrollRect.x;
         this._scrollPosition = 0;
         if(param1 > this._pageSize)
         {
            this._thumb.mouseEnabled = true;
            this._thumb.visible = true;
            this._per = this._scrollRect.width / (param1 - this._pageSize);
            this._thumb.addEventListener(MouseEvent.MOUSE_DOWN,this.onBarBlockDown);
            this._track.addEventListener(MouseEvent.MOUSE_DOWN,this.onBackDown);
            if(this._wheelObject)
            {
               this._wheelObject.addEventListener(MouseEvent.MOUSE_WHEEL,this.onWheel);
            }
            if(this._leftBtn)
            {
               this._leftBtn.mouseEnabled = true;
               this._leftBtn.addEventListener(MouseEvent.MOUSE_DOWN,this.onLeftDown);
            }
            if(this._rightBtn)
            {
               this._rightBtn.mouseEnabled = true;
               this._rightBtn.addEventListener(MouseEvent.MOUSE_DOWN,this.onRightDown);
            }
         }
         else
         {
            this._thumb.mouseEnabled = false;
            this._thumb.visible = false;
            this._thumb.removeEventListener(MouseEvent.MOUSE_DOWN,this.onBarBlockDown);
            this._track.removeEventListener(MouseEvent.MOUSE_DOWN,this.onBackDown);
            if(this._wheelObject)
            {
               this._wheelObject.removeEventListener(MouseEvent.MOUSE_WHEEL,this.onWheel);
            }
            if(this._leftBtn)
            {
               this._leftBtn.mouseEnabled = false;
               this._leftBtn.removeEventListener(MouseEvent.MOUSE_DOWN,this.onLeftDown);
               if(this._leftBtn.stage)
               {
                  this._leftBtn.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onLeftUp);
               }
            }
            if(this._rightBtn)
            {
               this._rightBtn.mouseEnabled = false;
               this._rightBtn.removeEventListener(MouseEvent.MOUSE_DOWN,this.onRightDown);
               if(this._rightBtn.stage)
               {
                  this._rightBtn.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onRightUp);
               }
            }
         }
      }
      
      public function set wheelObject(param1:InteractiveObject) : void
      {
         this._wheelObject = param1;
         if(this._thumb.mouseEnabled)
         {
            this._wheelObject.addEventListener(MouseEvent.MOUSE_WHEEL,this.onWheel);
         }
      }
      
      public function get wheelObject() : InteractiveObject
      {
         return this._wheelObject;
      }
      
      public function setScrollProperties(param1:int, param2:int, param3:int = 1) : void
      {
         this._pageSize = param1;
         this.maxScrollPosition = param2;
         this._pageScrollSize = param3;
      }
      
      public function destroy() : void
      {
         this._thumb.removeEventListener(MouseEvent.MOUSE_DOWN,this.onBarBlockDown);
         this._track.removeEventListener(MouseEvent.MOUSE_DOWN,this.onBackDown);
         if(this._wheelObject)
         {
            this._wheelObject.removeEventListener(MouseEvent.MOUSE_WHEEL,this.onWheel);
            this._wheelObject = null;
         }
         if(this._leftBtn)
         {
            this._leftBtn.removeEventListener(MouseEvent.MOUSE_DOWN,this.onLeftDown);
            if(this._leftBtn.stage)
            {
               this._leftBtn.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onLeftUp);
            }
            this._leftBtn = null;
         }
         if(this._rightBtn)
         {
            this._rightBtn.removeEventListener(MouseEvent.MOUSE_DOWN,this.onRightDown);
            if(this._rightBtn.stage)
            {
               this._rightBtn.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onRightUp);
            }
            this._rightBtn = null;
         }
         this._thumb = null;
         this._track = null;
         this._scrollRect = null;
      }
      
      private function upDateScroll() : void
      {
         this._scrollRect = new Rectangle(this._track.x + this._leftNum,this._track.y - (this._thumb.height - this._track.height) / 2,this._track.width - this._thumb.width - this._leftNum - this._rightNum,0);
      }
      
      private function onBarBlockDown(param1:MouseEvent) : void
      {
         this._thumb.startDrag(false,this._scrollRect);
         this._thumb.stage.addEventListener(MouseEvent.MOUSE_MOVE,this.onBarBlockMove);
         this._thumb.stage.addEventListener(MouseEvent.MOUSE_UP,this.onBarBlockUp);
         this._thumb.removeEventListener(MouseEvent.MOUSE_DOWN,this.onBarBlockDown);
      }
      
      private function onBarBlockMove(param1:MouseEvent) : void
      {
         if(this._thumb.x < this._scrollRect.x)
         {
            this._thumb.x = this._scrollRect.x;
         }
         if(this._thumb.x > this._scrollRect.right)
         {
            this._thumb.x = this._scrollRect.right;
         }
         var _loc2_:int = Math.round((this._thumb.x - this._scrollRect.x) / this._per);
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         if(Math.ceil(_loc2_ / this._pageScrollSize) != this._scrollPosition)
         {
            this._scrollPosition = Math.ceil(_loc2_ / this._pageScrollSize);
            dispatchEvent(new MouseEvent(MouseEvent.MOUSE_MOVE));
         }
      }
      
      private function onBarBlockUp(param1:MouseEvent) : void
      {
         this._thumb.stopDrag();
         this._thumb.addEventListener(MouseEvent.MOUSE_DOWN,this.onBarBlockDown);
         this._thumb.stage.removeEventListener(MouseEvent.MOUSE_MOVE,this.onBarBlockMove);
         this._thumb.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onBarBlockUp);
      }
      
      private function onBackDown(param1:MouseEvent) : void
      {
         this._thumb.x = (this._track.parent.mouseX - this._scrollRect.x) / (this._scrollRect.width + this._thumb.width) * this._scrollRect.width + this._scrollRect.x;
         this.onBarBlockMove(null);
      }
      
      private function onWheel(param1:MouseEvent) : void
      {
         if(this._thumb.x >= this._scrollRect.x && this._thumb.x <= this._scrollRect.right)
         {
            this._thumb.x -= param1.delta;
            this.onBarBlockMove(null);
         }
      }
      
      private function onLeftDown(param1:MouseEvent) : void
      {
         this._leftBtn.addEventListener(Event.ENTER_FRAME,this.onLeftEnter);
         if(this._leftBtn.stage)
         {
            this._leftBtn.stage.addEventListener(MouseEvent.MOUSE_UP,this.onLeftUp);
         }
      }
      
      private function onLeftUp(param1:MouseEvent) : void
      {
         if(this._leftBtn.stage)
         {
            this._leftBtn.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onLeftUp);
         }
         this._leftBtn.removeEventListener(Event.ENTER_FRAME,this.onLeftEnter);
      }
      
      private function onLeftEnter(param1:Event) : void
      {
         if(this._thumb.x >= this._scrollRect.x)
         {
            this._thumb.x -= 3;
            this.onBarBlockMove(null);
         }
         else
         {
            this._thumb.x = this._scrollRect.x;
            this._leftBtn.removeEventListener(Event.ENTER_FRAME,this.onLeftEnter);
         }
      }
      
      private function onRightDown(param1:MouseEvent) : void
      {
         this._rightBtn.addEventListener(Event.ENTER_FRAME,this.onRightEnter);
         if(this._rightBtn.stage)
         {
            this._rightBtn.stage.addEventListener(MouseEvent.MOUSE_UP,this.onRightUp);
         }
      }
      
      private function onRightUp(param1:MouseEvent) : void
      {
         if(this._rightBtn.stage)
         {
            this._rightBtn.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onRightUp);
         }
         this._rightBtn.removeEventListener(Event.ENTER_FRAME,this.onRightEnter);
      }
      
      private function onRightEnter(param1:Event) : void
      {
         if(this._thumb.x <= this._scrollRect.right)
         {
            this._thumb.x += 3;
            this.onBarBlockMove(null);
         }
         else
         {
            this._thumb.x = this._scrollRect.right;
            this._rightBtn.removeEventListener(Event.ENTER_FRAME,this.onRightEnter);
         }
      }
      
      public function get width() : Number
      {
         return this._track.width;
      }
      
      public function set width(param1:Number) : void
      {
         this._track.width = param1;
         this.initBtns();
      }
      
      public function get height() : Number
      {
         return this._track.height;
      }
   }
}

