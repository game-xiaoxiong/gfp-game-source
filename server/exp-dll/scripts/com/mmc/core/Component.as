package com.mmc.core
{
   import com.mmc.events.MmcEvent;
   import com.mmc.styles.CSSStyleDeclaration;
   import com.mmc.styles.IStyleClient;
   import com.mmc.styles.StyleManager;
   import com.mmc.utils.ObjectUtil;
   import flash.display.Sprite;
   import flash.events.Event;
   
   public class Component extends Sprite implements IStyleClient
   {
      
      protected var _width:Number = 0;
      
      protected var _height:Number = 0;
      
      protected var _tag:int = -1;
      
      protected var _enabled:Boolean = true;
      
      protected var _instanceStyles:CSSStyleDeclaration;
      
      private var _styleSelector:String = "";
      
      private var _className:String = "";
      
      public function Component()
      {
         super();
         this.init();
      }
      
      protected function init() : void
      {
         this.addChildren();
         this.invalidate();
      }
      
      protected function addChildren() : void
      {
      }
      
      protected function invalidate() : void
      {
         addEventListener(Event.ENTER_FRAME,this.onInvalidate);
      }
      
      public function move(param1:Number, param2:Number) : void
      {
         super.x = int(param1);
         super.y = int(param2);
      }
      
      public function setSize(param1:Number, param2:Number) : void
      {
         if(this._width != param1 || this._height != param2)
         {
            this._width = param1;
            this._height = param2;
            this.invalidate();
            dispatchEvent(new Event(Event.RESIZE));
         }
      }
      
      public function draw() : void
      {
         this.drawEnabled();
      }
      
      protected function drawEnabled() : void
      {
         alpha = this._enabled ? 1 : 0.5;
      }
      
      protected function onInvalidate(param1:Event) : void
      {
         removeEventListener(Event.ENTER_FRAME,this.onInvalidate);
         dispatchEvent(new MmcEvent(MmcEvent.DRAWING));
         this.draw();
         dispatchEvent(new MmcEvent(MmcEvent.DRAWED));
      }
      
      override public function set width(param1:Number) : void
      {
         if(this._width != param1)
         {
            this._width = param1;
            this.invalidate();
            dispatchEvent(new Event(Event.RESIZE));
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
            dispatchEvent(new Event(Event.RESIZE));
         }
      }
      
      override public function get height() : Number
      {
         return this._height;
      }
      
      public function set tag(param1:int) : void
      {
         this._tag = param1;
      }
      
      public function get tag() : int
      {
         return this._tag;
      }
      
      override public function set x(param1:Number) : void
      {
         super.x = int(param1);
      }
      
      override public function set y(param1:Number) : void
      {
         super.y = int(param1);
      }
      
      public function set enabled(param1:Boolean) : void
      {
         this._enabled = param1;
         mouseEnabled = mouseChildren = this._enabled;
         tabEnabled = param1;
         this.invalidate();
      }
      
      public function get enabled() : Boolean
      {
         return this._enabled;
      }
      
      public function get className() : String
      {
         if(this._className != "" && this._className != null)
         {
            return this._className;
         }
         this._className = ObjectUtil.getClassName(this);
         if(this._className == null)
         {
            return "";
         }
         return this._className;
      }
      
      public function styleChanged(param1:String = "") : void
      {
      }
      
      public function getStyleSelector() : String
      {
         return this._styleSelector;
      }
      
      public function setStyleSelector(param1:String, param2:Boolean = true) : void
      {
         if(param1 == null)
         {
            param1 = "";
         }
         if(param1 != this._styleSelector)
         {
            this._styleSelector = param1;
            if(param2)
            {
               if(this._styleSelector != this.className)
               {
                  this.styleChanged();
               }
            }
         }
      }
      
      public function getStyleDeclaration() : CSSStyleDeclaration
      {
         return StyleManager.mergeStyleDeclarations(this._instanceStyles,StyleManager.getStyleDeclaration(this._styleSelector),StyleManager.getStyleDeclaration(this.className));
      }
      
      public function setStyleDeclaration(param1:CSSStyleDeclaration, param2:Boolean = true) : void
      {
         this._instanceStyles = StyleManager.filterNullityStyle(this.className,param1);
         if(param2)
         {
            this.styleChanged();
         }
      }
      
      public function setStyle(param1:String, param2:*, param3:Boolean = true) : void
      {
         if(param1 == null || param1 == "")
         {
            return;
         }
         if(!StyleManager.isValidityStyle(this.className,param1))
         {
            return;
         }
         if(this._instanceStyles.hasStyle(param1))
         {
            if(this._instanceStyles.getStyle(param1) == param2)
            {
               return;
            }
         }
         this._instanceStyles.setStyle(param1,param2);
         if(param3)
         {
            this.styleChanged(param1);
         }
      }
      
      public function clearStyle(param1:String, param2:Boolean = true) : void
      {
         if(param1 == null)
         {
            this._instanceStyles.clearAll();
         }
         if(this._instanceStyles.clearStyle(param1))
         {
            if(param2)
            {
               this.styleChanged(param1);
            }
         }
      }
      
      public function getStyle(param1:String) : *
      {
         if(this._instanceStyles.hasStyle(param1))
         {
            return this._instanceStyles.getStyle(param1);
         }
         if(StyleManager.hasStyle(this._styleSelector,param1))
         {
            return StyleManager.getStyle(this._styleSelector,param1);
         }
         return StyleManager.getStyle(this.className,param1);
      }
   }
}

