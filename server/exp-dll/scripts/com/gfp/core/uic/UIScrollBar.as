package com.gfp.core.uic
{
   import flash.display.DisplayObjectContainer;
   import flash.display.InteractiveObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   
   public class UIScrollBar extends EventDispatcher
   {
      
      private var _thumb:Sprite;
      
      private var _track:InteractiveObject;
      
      private var _upBtn:InteractiveObject;
      
      private var _downBtn:InteractiveObject;
      
      private var _wheelObject:InteractiveObject;
      
      private var _scrollRect:Rectangle;
      
      private var _pageSize:int;
      
      private var _per:Number = 0;
      
      private var _scrollPosition:int = 0;
      
      private var _maxScrollPosition:int = 0;
      
      private var _pageScrollSize:uint = 1;
      
      private var _upNum:Number = 0;
      
      private var _downNum:Number = 0;
      
      private var _noReposition:Boolean;
      
      public function UIScrollBar(param1:DisplayObjectContainer, param2:Boolean = false)
      {
         super();
         this._noReposition = param2;
         this._thumb = param1["ScrollThumb"];
         this._track = param1["ScrollTrack"];
         this._upBtn = param1["ScrollArrowUp_Button"];
         this._downBtn = param1["ScrollArrowDown_Button"];
         this.initBtns();
         this._thumb.buttonMode = true;
         this._thumb.mouseEnabled = false;
         this._thumb.x = this._scrollRect.x;
         this._thumb.y = this._scrollRect.y;
         this._thumb.visible = false;
      }
      
      public function set visible(param1:Boolean) : void
      {
         this._thumb.visible = param1;
         this._track.visible = param1;
         this._upBtn.visible = param1;
         this._downBtn.visible = param1;
      }
      
      private function initBtns() : void
      {
         if(this._upBtn)
         {
            this._upNum = this._upBtn.height;
            if(!this._noReposition)
            {
               this._upBtn.x = this._track.x + (this._track.width - this._upBtn.width) / 2;
               this._upBtn.y = this._track.y;
            }
            this._upBtn.mouseEnabled = false;
         }
         if(this._downBtn)
         {
            this._downNum = this._downBtn.height;
            if(!this._noReposition)
            {
               this._downBtn.x = this._track.x + (this._track.width - this._downBtn.width) / 2;
               this._downBtn.y = this._track.y + this._track.height - this._downBtn.height;
            }
            this._downBtn.mouseEnabled = false;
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
         this._thumb.y = this._scrollPosition * this._per + this._scrollRect.y;
         dispatchEvent(new MouseEvent(MouseEvent.MOUSE_MOVE));
      }
      
      public function get maxScrollPosition() : int
      {
         return this._maxScrollPosition;
      }
      
      public function set maxScrollPosition(param1:int) : void
      {
         this._maxScrollPosition = param1;
         this._thumb.y = this._scrollRect.y;
         this._scrollPosition = 0;
         if(param1 > this._pageSize)
         {
            this._thumb.mouseEnabled = true;
            this._thumb.visible = true;
            this._per = this._scrollRect.height / (param1 - this._pageSize);
            this._thumb.addEventListener(MouseEvent.MOUSE_DOWN,this.onBarBlockDown);
            this._track.addEventListener(MouseEvent.MOUSE_DOWN,this.onBackDown);
            if(this._wheelObject)
            {
               this._wheelObject.addEventListener(MouseEvent.MOUSE_WHEEL,this.onWheel);
            }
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
            if(this._upBtn)
            {
               this._upBtn.mouseEnabled = false;
               this._upBtn.removeEventListener(MouseEvent.MOUSE_DOWN,this.onUpDown);
               if(this._upBtn.stage)
               {
                  this._upBtn.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onUpUp);
               }
            }
            if(this._downBtn)
            {
               this._downBtn.mouseEnabled = false;
               this._downBtn.removeEventListener(MouseEvent.MOUSE_DOWN,this.onDownDown);
               if(this._downBtn.stage)
               {
                  this._downBtn.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onDownUp);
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
         if(this._upBtn)
         {
            this._upBtn.removeEventListener(MouseEvent.MOUSE_DOWN,this.onUpDown);
            if(this._upBtn.stage)
            {
               this._upBtn.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onUpUp);
            }
            this._upBtn = null;
         }
         if(this._downBtn)
         {
            this._downBtn.removeEventListener(MouseEvent.MOUSE_DOWN,this.onDownDown);
            if(this._downBtn.stage)
            {
               this._downBtn.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onDownUp);
            }
            this._downBtn = null;
         }
         this._thumb = null;
         this._track = null;
         this._scrollRect = null;
      }
      
      private function upDateScroll() : void
      {
         this._scrollRect = new Rectangle(this._track.x - (this._thumb.width - this._track.width) / 2,this._track.y + this._upNum,0,this._track.height - this._thumb.height - this._upNum - this._downNum);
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
         if(this._thumb.y < this._scrollRect.y)
         {
            this._thumb.y = this._scrollRect.y;
         }
         if(this._thumb.y > this._scrollRect.bottom)
         {
            this._thumb.y = this._scrollRect.bottom;
         }
         var _loc2_:int = Math.round((this._thumb.y - this._scrollRect.y) / this._per);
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
         this._thumb.y = (this._track.parent.mouseY - this._scrollRect.y) / (this._scrollRect.height + this._thumb.height) * this._scrollRect.height + this._scrollRect.y;
         this.onBarBlockMove(null);
      }
      
      private function onWheel(param1:MouseEvent) : void
      {
         if(this._thumb.y >= this._scrollRect.y && this._thumb.y <= this._scrollRect.bottom)
         {
            this._thumb.y -= param1.delta;
            this.onBarBlockMove(null);
         }
      }
      
      private function onUpDown(param1:MouseEvent) : void
      {
         this._upBtn.addEventListener(Event.ENTER_FRAME,this.onUpEnter);
         if(this._upBtn.stage)
         {
            this._upBtn.stage.addEventListener(MouseEvent.MOUSE_UP,this.onUpUp);
         }
      }
      
      private function onUpUp(param1:MouseEvent) : void
      {
         if(this._upBtn.stage)
         {
            this._upBtn.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onUpUp);
         }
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
         if(this._downBtn.stage)
         {
            this._downBtn.stage.addEventListener(MouseEvent.MOUSE_UP,this.onDownUp);
         }
      }
      
      private function onDownUp(param1:MouseEvent) : void
      {
         if(this._downBtn.stage)
         {
            this._downBtn.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onDownUp);
         }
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
      
      public function get width() : Number
      {
         return this._track.width;
      }
      
      public function set height(param1:Number) : void
      {
         this._track.height = param1;
         this.initBtns();
      }
      
      public function get height() : Number
      {
         return this._track.height;
      }
   }
}

