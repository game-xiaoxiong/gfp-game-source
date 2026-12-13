package com.gfp.core.ui
{
   import flash.display.Sprite;
   import flash.events.Event;
   import org.taomee.utils.DisplayUtil;
   import org.taomee.utils.InvalidateDispatcher;
   
   public class ViewSprite extends Sprite
   {
      
      protected var _length:Number;
      
      protected var _width:Number;
      
      protected var _height:Number;
      
      private var _invalidateDispatcher:InvalidateDispatcher;
      
      public function ViewSprite()
      {
         super();
         this._invalidateDispatcher = new InvalidateDispatcher(this);
         addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
         addEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveToStage);
         this.initial();
         this.addEvent();
         this.invalidate();
      }
      
      public function destroy() : void
      {
         if(this._invalidateDispatcher)
         {
            this._invalidateDispatcher.destroy();
         }
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
         removeEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveToStage);
         this.removeEvent();
         DisplayUtil.removeForParent(this);
         this._invalidateDispatcher = null;
      }
      
      public function set length(param1:Number) : void
      {
         if(this._length != param1)
         {
            this._length = param1;
            this.invalidate();
         }
      }
      
      public function get length() : Number
      {
         return this._length;
      }
      
      override public function set width(param1:Number) : void
      {
         if(this._width != param1)
         {
            this._width = param1;
            this.invalidate();
         }
      }
      
      override public function get width() : Number
      {
         return this._width;
      }
      
      override public function set height(param1:Number) : void
      {
         if(this._height != param1)
         {
            this._height = param1;
            this.invalidate();
         }
      }
      
      override public function get height() : Number
      {
         return this._height;
      }
      
      public function getWidth() : Number
      {
         return super.width;
      }
      
      public function getHeight() : Number
      {
         return super.height;
      }
      
      public function addDispatcher(param1:Event) : void
      {
         this._invalidateDispatcher.addEvent(param1);
      }
      
      protected function initial() : void
      {
      }
      
      protected function addEvent() : void
      {
      }
      
      protected function removeEvent() : void
      {
         removeEventListener(Event.ENTER_FRAME,this.onInvalidate);
      }
      
      protected function drawLayout() : void
      {
      }
      
      protected function onAddedToStage(param1:Event) : void
      {
      }
      
      protected function onRemoveToStage(param1:Event) : void
      {
      }
      
      protected function invalidate() : void
      {
         addEventListener(Event.ENTER_FRAME,this.onInvalidate);
      }
      
      protected function onInvalidate(param1:Event) : void
      {
         removeEventListener(Event.ENTER_FRAME,this.onInvalidate);
         this.drawLayout();
      }
   }
}

