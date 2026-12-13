package com.gfp.core.ui.menu
{
   import com.gfp.core.ui.ViewSprite;
   import com.gfp.core.uic.UIScrollBar;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class MenuBar extends ViewSprite
   {
      
      private var _barList:Vector.<MenuBarVo>;
      
      private var _isSingle:Boolean = true;
      
      private var _container:Sprite = new Sprite();
      
      private var _titleSpacing:int;
      
      private var _scrollBar:UIScrollBar;
      
      private var _mask:Sprite;
      
      private var _viewW:int;
      
      private var _viewH:int;
      
      public function MenuBar(param1:Vector.<MenuBarVo>, param2:int, param3:int = 100, param4:int = 100, param5:DisplayObjectContainer = null, param6:Boolean = true)
      {
         this._barList = param1;
         this._titleSpacing = param2;
         this._viewW = param3;
         this._viewH = param4;
         this._isSingle = param6;
         this._container.x = 10;
         this._container.y = 3;
         if(param5)
         {
            this._mask = new Sprite();
            this._mask.graphics.beginFill(16777215);
            this._mask.graphics.drawRect(0,0,this._viewW + 5,this._viewH + 5);
            this._mask.graphics.endFill();
            this._container.mask = this._mask;
            addChild(this._mask);
            this._scrollBar = new UIScrollBar(param5);
            addChild(param5);
            param5.addChild(this._container);
            this._scrollBar.pageSize = this._mask.height;
            this._scrollBar.wheelObject = this;
            this._scrollBar.addEventListener(MouseEvent.MOUSE_MOVE,this.onScrollMove);
         }
         if(!this._container.parent)
         {
            addChild(this._container);
         }
         super();
      }
      
      override protected function addEvent() : void
      {
         var _loc1_:MenuBarVo = null;
         var _loc2_:int = 0;
         while(_loc2_ < this._barList.length)
         {
            _loc1_ = this._barList[_loc2_];
            _loc1_.titleBar.addEventListener(MouseEvent.CLICK,this.onTitleClick);
            _loc2_++;
         }
         this.updateView();
      }
      
      private function onTitleClick(param1:MouseEvent) : void
      {
         var _loc2_:MenuBarVo = null;
         for each(_loc2_ in this._barList)
         {
            if(_loc2_.titleBar == param1.currentTarget)
            {
               _loc2_.showFlag = !_loc2_.showFlag;
            }
            else if(this._isSingle)
            {
               _loc2_.showFlag = false;
            }
         }
         this.updateView();
      }
      
      private function updateView() : void
      {
         var _loc1_:MenuBarVo = null;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         while(this._container.numChildren > 0)
         {
            this._container.removeChildAt(0);
         }
         var _loc4_:int = 0;
         while(_loc4_ < this._barList.length)
         {
            _loc1_ = this._barList[_loc4_];
            _loc1_.titleBar.x = 0;
            _loc1_.titleBar.y = _loc2_;
            _loc1_.titleBar.buttonMode = true;
            _loc2_ += _loc1_.titleHeight;
            this._container.addChild(_loc1_.titleBar);
            if(_loc1_.showFlag)
            {
               _loc2_ += _loc1_.lineSpacing;
               _loc3_ = int(_loc1_.renderList.length);
               _loc5_ = 0;
               while(_loc5_ < _loc3_)
               {
                  _loc1_.renderList[_loc5_].x = _loc1_.xOffset;
                  _loc1_.renderList[_loc5_].y = _loc2_;
                  if(_loc5_ == _loc3_ - 1)
                  {
                     _loc2_ += _loc1_.renderHeight;
                  }
                  else
                  {
                     _loc2_ += _loc1_.renderHeight + _loc1_.lineSpacing;
                  }
                  this._container.addChild(_loc1_.renderList[_loc5_]);
                  _loc5_++;
               }
            }
            _loc2_ += this._titleSpacing;
            _loc4_++;
         }
         if(this._scrollBar)
         {
            this._scrollBar.maxScrollPosition = this._container.height + 10;
            this._scrollBar.scrollPosition = 0;
         }
      }
      
      private function onScrollMove(param1:MouseEvent) : void
      {
         this._container.y = -this._scrollBar.scrollPosition;
      }
      
      override protected function removeEvent() : void
      {
         var _loc1_:MenuBarVo = null;
         var _loc2_:int = 0;
         while(_loc2_ < this._barList.length)
         {
            _loc1_ = this._barList[_loc2_];
            _loc1_.titleBar.removeEventListener(MouseEvent.CLICK,this.onTitleClick);
            _loc2_++;
         }
         if(this._scrollBar)
         {
            this._scrollBar.removeEventListener(MouseEvent.MOUSE_MOVE,this.onScrollMove);
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         while(numChildren > 0)
         {
            removeChildAt(0);
         }
         while(this._container.numChildren > 0)
         {
            this._container.removeChildAt(0);
         }
         this._barList = null;
         if(this._scrollBar)
         {
            this._scrollBar.destroy();
         }
      }
   }
}

