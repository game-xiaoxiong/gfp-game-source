package com.gfp.core.uic
{
   import flash.display.SimpleButton;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import org.taomee.events.DynamicEvent;
   
   public class UIPageBar extends EventDispatcher
   {
      
      public static const PAGE_NO:int = 0;
      
      public static const PAGE_PRE:int = 1;
      
      public static const PAGE_NEXT:int = 2;
      
      public static const PAGE_ALL:int = 3;
      
      protected var _preBtn:SimpleButton;
      
      protected var _nextBtn:SimpleButton;
      
      protected var _txt:TextField;
      
      protected var _index:uint;
      
      protected var _pageLength:uint;
      
      protected var _totalLength:uint;
      
      protected var _totalPage:uint;
      
      public function UIPageBar(param1:SimpleButton, param2:SimpleButton, param3:TextField, param4:uint)
      {
         super();
         this._preBtn = param1;
         this._nextBtn = param2;
         this._txt = param3;
         this._pageLength = param4;
         this._txt.mouseEnabled = false;
         this._preBtn.addEventListener(MouseEvent.CLICK,this.onPre);
         this._nextBtn.addEventListener(MouseEvent.CLICK,this.onNext);
         this._totalPage = 1;
         this.setPageState();
      }
      
      public function set pageLength(param1:uint) : void
      {
         this._pageLength = param1;
         this.init();
      }
      
      public function get pageLength() : uint
      {
         return this._pageLength;
      }
      
      public function set totalLength(param1:uint) : void
      {
         this._totalLength = param1;
         this.init();
      }
      
      public function get totalLength() : uint
      {
         return this._totalLength;
      }
      
      public function get index() : uint
      {
         return this._index;
      }
      
      public function set index(param1:uint) : void
      {
         this._index = param1;
         this.init();
      }
      
      public function get totalPage() : uint
      {
         return this._totalPage;
      }
      
      public function destroy() : void
      {
         this._preBtn.removeEventListener(MouseEvent.CLICK,this.onPre);
         this._nextBtn.removeEventListener(MouseEvent.CLICK,this.onNext);
         this._preBtn = null;
         this._nextBtn = null;
         this._txt = null;
      }
      
      protected function init() : void
      {
         if(this._pageLength < this._totalLength)
         {
            this._totalPage = Math.ceil(this._totalLength / this._pageLength);
         }
         else
         {
            this._totalPage = 1;
         }
         this._index = Math.min(this._index,this._totalPage);
         this.setPageState();
      }
      
      private function onPre(param1:MouseEvent) : void
      {
         --this._index;
         this.setPageState();
      }
      
      private function onNext(param1:MouseEvent) : void
      {
         ++this._index;
         this.setPageState();
      }
      
      protected function setPageState() : void
      {
         if(this.index <= 0)
         {
            this.setBtnView(this._preBtn,false);
         }
         else
         {
            this.setBtnView(this._preBtn,true);
         }
         if(this.index >= this._totalPage - 1)
         {
            this.setBtnView(this._nextBtn,false);
         }
         else
         {
            this.setBtnView(this._nextBtn,true);
         }
         this._txt.text = this._index + 1 + "/" + this._totalPage;
         dispatchEvent(new DynamicEvent(MouseEvent.CLICK,this._index));
      }
      
      protected function setBtnView(param1:SimpleButton, param2:Boolean) : void
      {
         if(param2)
         {
            param1.mouseEnabled = true;
            param1.alpha = 1;
         }
         else
         {
            param1.mouseEnabled = false;
            param1.alpha = 0.4;
         }
      }
   }
}

