package com.gfp.core.ui.turnPage
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class TurnPageControler extends EventDispatcher
   {
      
      private var _ui:MovieClip;
      
      private var _btn_down:SimpleButton;
      
      private var _btn_up:SimpleButton;
      
      private var _txt_page:TextField;
      
      private var _currentPage:uint;
      
      private var _maxPage:uint;
      
      private var _pageCount:uint;
      
      public function TurnPageControler(param1:MovieClip)
      {
         super();
         this._ui = param1;
         this._btn_down = this._ui["btn_pageDown"];
         this._btn_up = this._ui["btn_pageUp"];
         this._txt_page = this._ui["txt_pageNum"];
         this._txt_page.selectable = false;
         this.addEvent();
      }
      
      private function addEvent() : void
      {
         this._btn_down.addEventListener(MouseEvent.CLICK,this.onBtnMouse);
         this._btn_up.addEventListener(MouseEvent.CLICK,this.onBtnMouse);
      }
      
      private function removeEvent() : void
      {
         this._btn_down.removeEventListener(MouseEvent.CLICK,this.onBtnMouse);
         this._btn_up.removeEventListener(MouseEvent.CLICK,this.onBtnMouse);
      }
      
      private function onBtnMouse(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         if(_loc2_ == this._btn_down)
         {
            if(this._currentPage < this._maxPage)
            {
               this._currentPage += 1;
               this.setPageText();
            }
         }
         if(_loc2_ == this._btn_up)
         {
            if(this._currentPage > 1)
            {
               --this._currentPage;
               this.setPageText();
            }
         }
         dispatchEvent(new TurnPageEvent(TurnPageEvent.TURN_PAGE_CLICK,this._currentPage));
      }
      
      public function setPage(param1:uint) : void
      {
         if(param1 > this._maxPage)
         {
            param1 = this._maxPage;
         }
         if(param1 < 1)
         {
            param1 = 1;
         }
         this._currentPage = param1;
         this.setPageText();
         dispatchEvent(new TurnPageEvent(TurnPageEvent.TURN_PAGE_CLICK,this._currentPage));
      }
      
      public function setMaxPage(param1:uint, param2:uint) : void
      {
         var _loc3_:uint = param1 % param2 != 0 ? uint(uint(param1 / param2) + 1) : uint(param1 / param2);
         if(_loc3_ == 0)
         {
            _loc3_ = 1;
         }
         this._maxPage = _loc3_;
         this._currentPage = 1;
         this._pageCount = param2;
         this.setPageText();
      }
      
      private function setPageText() : void
      {
         this._txt_page.text = this._currentPage.toString() + "/" + this._maxPage.toString();
      }
      
      public function get currentPage() : uint
      {
         return this._currentPage;
      }
      
      public function destroy() : void
      {
         this.removeEvent();
         this._ui = null;
         this._btn_down = null;
         this._btn_up = null;
         this._txt_page = null;
      }
   }
}

