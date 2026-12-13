package com.gfp.core.ui.controller
{
   import com.gfp.core.ui.ViewSprite;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class BaseButton extends ViewSprite
   {
      
      private var _skin:*;
      
      private var _selected:Boolean;
      
      private var _enabled:Boolean;
      
      private var _isChild:Boolean;
      
      private var _data:*;
      
      public function BaseButton(param1:*, param2:Boolean = false)
      {
         super();
         this._skin = param1;
         this._enabled = true;
         if(this._isChild)
         {
            this.addChild(param1);
            this.buttonMode = true;
            this.addEventListener(MouseEvent.MOUSE_OVER,this.whenMouseOverHandler);
            this.addEventListener(MouseEvent.MOUSE_OUT,this.whenMouseOutHandler);
            this.addEventListener(MouseEvent.CLICK,this.whenMouseClickHandler);
         }
         else
         {
            Sprite(this._skin).buttonMode = true;
            DisplayObject(this._skin).addEventListener(MouseEvent.MOUSE_OVER,this.whenMouseOverHandler);
            DisplayObject(this._skin).addEventListener(MouseEvent.MOUSE_OUT,this.whenMouseOutHandler);
            DisplayObject(this._skin).addEventListener(MouseEvent.CLICK,this.whenMouseClickHandler);
         }
         if(param1 is MovieClip)
         {
            MovieClip(param1).stop();
         }
      }
      
      public function get selected() : Boolean
      {
         return this._selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         this._selected = param1;
         this.enabled = !this._selected;
         if(this._selected)
         {
            if(this._skin is MovieClip)
            {
               MovieClip(this._skin).gotoAndStop(3);
            }
         }
         else if(this._skin is MovieClip)
         {
            MovieClip(this._skin).gotoAndStop(1);
         }
      }
      
      public function get enabled() : Boolean
      {
         return this._enabled;
      }
      
      public function set enabled(param1:Boolean) : void
      {
         this._enabled = param1;
      }
      
      override protected function addEvent() : void
      {
         super.addEvent();
      }
      
      override protected function removeEvent() : void
      {
         super.removeEvent();
         if(this._isChild)
         {
            this.removeEventListener(MouseEvent.MOUSE_OVER,this.whenMouseOverHandler);
            this.removeEventListener(MouseEvent.MOUSE_OUT,this.whenMouseOutHandler);
            this.removeEventListener(MouseEvent.CLICK,this.whenMouseClickHandler);
         }
         else
         {
            DisplayObject(this._skin).removeEventListener(MouseEvent.MOUSE_OVER,this.whenMouseOverHandler);
            DisplayObject(this._skin).removeEventListener(MouseEvent.MOUSE_OUT,this.whenMouseOutHandler);
            DisplayObject(this._skin).removeEventListener(MouseEvent.CLICK,this.whenMouseClickHandler);
         }
      }
      
      protected function whenMouseOverHandler(param1:MouseEvent) : void
      {
         if(this._enabled)
         {
            if(this._skin is MovieClip)
            {
               MovieClip(this._skin).gotoAndStop(2);
               if(!this._isChild)
               {
                  this.dispatchEvent(new MouseEvent(MouseEvent.MOUSE_OVER));
               }
            }
         }
      }
      
      protected function whenMouseOutHandler(param1:MouseEvent) : void
      {
         if(this._enabled)
         {
            if(this._skin is MovieClip)
            {
               MovieClip(this._skin).gotoAndStop(1);
               if(!this._isChild)
               {
                  this.dispatchEvent(new MouseEvent(MouseEvent.MOUSE_OUT));
               }
            }
         }
      }
      
      protected function whenMouseClickHandler(param1:MouseEvent) : void
      {
         if(this._enabled)
         {
            if(this._skin is MovieClip)
            {
               MovieClip(this._skin).gotoAndStop(3);
               this.selected = true;
               if(!this._isChild)
               {
                  this.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
               }
            }
         }
      }
      
      public function swapChildWithSameLayerItem(param1:DisplayObject) : void
      {
         this.displayListObject.parent.swapChildren(this.displayListObject,param1);
      }
      
      public function get displayListObject() : DisplayObject
      {
         if(this._isChild)
         {
            return this;
         }
         return this._skin;
      }
      
      public function get data() : *
      {
         return this._data;
      }
      
      public function set data(param1:*) : void
      {
         this._data = param1;
      }
   }
}

