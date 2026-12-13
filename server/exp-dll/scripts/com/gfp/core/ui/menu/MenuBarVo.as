package com.gfp.core.ui.menu
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   
   public class MenuBarVo
   {
      
      private var _titleBar:Sprite;
      
      private var _renderList:Vector.<DisplayObject>;
      
      private var _showFlag:Boolean;
      
      private var _titleHeight:int;
      
      private var _renderHeight:int;
      
      private var _lineSpacing:int;
      
      private var _xOffset:int;
      
      public function MenuBarVo()
      {
         super();
      }
      
      public function get titleBar() : Sprite
      {
         return this._titleBar;
      }
      
      public function set titleBar(param1:Sprite) : void
      {
         this._titleBar = param1;
      }
      
      public function get renderList() : Vector.<DisplayObject>
      {
         if(!this._renderList)
         {
            this._renderList = new Vector.<DisplayObject>();
         }
         return this._renderList;
      }
      
      public function set renderList(param1:Vector.<DisplayObject>) : void
      {
         this._renderList = param1;
      }
      
      public function get showFlag() : Boolean
      {
         return this._showFlag;
      }
      
      public function set showFlag(param1:Boolean) : void
      {
         this._showFlag = param1;
      }
      
      public function get renderHeight() : int
      {
         if(Boolean(this._renderHeight == 0) && Boolean(this._renderList) && this._renderList.length > 0)
         {
            return this._renderList[0].height;
         }
         return this._renderHeight;
      }
      
      public function set renderHeight(param1:int) : void
      {
         this._renderHeight = param1;
      }
      
      public function get titleHeight() : int
      {
         if(this._titleHeight == 0 && Boolean(this._titleBar))
         {
            return this._titleBar.height;
         }
         return this._titleHeight;
      }
      
      public function set titleHeight(param1:int) : void
      {
         this._titleHeight = param1;
      }
      
      public function get lineSpacing() : int
      {
         return this._lineSpacing;
      }
      
      public function set lineSpacing(param1:int) : void
      {
         this._lineSpacing = param1;
      }
      
      public function get xOffset() : int
      {
         return this._xOffset;
      }
      
      public function set xOffset(param1:int) : void
      {
         this._xOffset = param1;
      }
   }
}

