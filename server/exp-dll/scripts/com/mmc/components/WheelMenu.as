package com.mmc.components
{
   import com.mmc.core.Component;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.DropShadowFilter;
   
   public class WheelMenu extends Component
   {
      
      protected var _borderColor:uint = 13421772;
      
      protected var _buttons:Array;
      
      protected var _color:uint = 16777215;
      
      protected var _highlightColor:uint = 15658734;
      
      protected var _iconRadius:Number;
      
      protected var _innerRadius:Number;
      
      protected var _items:Array;
      
      protected var _numButtons:int;
      
      protected var _outerRadius:Number;
      
      protected var _selectedIndex:int = -1;
      
      protected var _startingAngle:Number = -90;
      
      public function WheelMenu(param1:DisplayObjectContainer, param2:int, param3:Number = 80, param4:Number = 60, param5:Number = 10, param6:Function = null)
      {
         this._numButtons = param2;
         this._outerRadius = param3;
         this._iconRadius = param4;
         this._innerRadius = param5;
         addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage,false,0,true);
         param1.addChild(this);
         super();
         if(param6 != null)
         {
            addEventListener(Event.SELECT,param6,false,0,true);
         }
      }
      
      override protected function init() : void
      {
         super.init();
         this._items = new Array();
         this.makeButtons();
         filters = [new DropShadowFilter(4,45,0,1,4,4,0.2,4)];
      }
      
      protected function makeButtons() : void
      {
         var _loc2_:ArcButton = null;
         this._buttons = new Array();
         var _loc1_:int = 0;
         while(_loc1_ < this._numButtons)
         {
            _loc2_ = new ArcButton(Math.PI * 2 / this._numButtons,this._outerRadius,this._iconRadius,this._innerRadius);
            _loc2_.id = _loc1_;
            _loc2_.rotation = this._startingAngle + 360 / this._numButtons * _loc1_;
            _loc2_.addEventListener(Event.SELECT,this.onSelect,false,0,true);
            addChild(_loc2_);
            this._buttons.push(_loc2_);
            _loc1_++;
         }
      }
      
      public function hide() : void
      {
         visible = false;
         if(stage != null)
         {
            stage.removeEventListener(MouseEvent.MOUSE_UP,this.onStageMouseUp);
         }
      }
      
      public function setItem(param1:int, param2:Object, param3:Object = null) : void
      {
         this._buttons[param1].setIcon(param2);
         this._items[param1] = param3;
      }
      
      public function show() : void
      {
         parent.addChild(this);
         x = Math.round(parent.mouseX);
         y = Math.round(parent.mouseY);
         this._selectedIndex = -1;
         visible = true;
         stage.addEventListener(MouseEvent.MOUSE_UP,this.onStageMouseUp,true,0,true);
      }
      
      protected function onAddedToStage(param1:Event) : void
      {
         this.hide();
         addEventListener(Event.REMOVED_FROM_STAGE,this.onRemovedFromStage,false,0,true);
      }
      
      protected function onRemovedFromStage(param1:Event) : void
      {
         stage.removeEventListener(MouseEvent.MOUSE_UP,this.onStageMouseUp);
         removeEventListener(Event.REMOVED_FROM_STAGE,this.onRemovedFromStage);
      }
      
      protected function onSelect(param1:Event) : void
      {
         this._selectedIndex = param1.target.id;
         dispatchEvent(new Event(Event.SELECT));
      }
      
      protected function onStageMouseUp(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      public function set borderColor(param1:uint) : void
      {
         this._borderColor = param1;
         var _loc2_:int = 0;
         while(_loc2_ < this._numButtons)
         {
            this._buttons[_loc2_].borderColor = this._borderColor;
            _loc2_++;
         }
      }
      
      public function get borderColor() : uint
      {
         return this._borderColor;
      }
      
      public function set color(param1:uint) : void
      {
         this._color = param1;
         var _loc2_:int = 0;
         while(_loc2_ < this._numButtons)
         {
            this._buttons[_loc2_].color = this._color;
            _loc2_++;
         }
      }
      
      public function get color() : uint
      {
         return this._color;
      }
      
      public function set highlightColor(param1:uint) : void
      {
         this._highlightColor = param1;
         var _loc2_:int = 0;
         while(_loc2_ < this._numButtons)
         {
            this._buttons[_loc2_].highlightColor = this._highlightColor;
            _loc2_++;
         }
      }
      
      public function get highlightColor() : uint
      {
         return this._highlightColor;
      }
      
      public function get selectedIndex() : int
      {
         return this._selectedIndex;
      }
      
      public function get selectedItem() : Object
      {
         return this._items[this._selectedIndex];
      }
   }
}

import com.mmc.components.Label;
import flash.display.DisplayObject;
import flash.display.Shape;
import flash.display.Sprite;
import flash.events.Event;
import flash.events.MouseEvent;

class ArcButton extends Sprite
{
   
   public var id:int;
   
   protected var _arc:Number;
   
   protected var _bg:Shape;
   
   protected var _borderColor:uint = 13421772;
   
   protected var _color:uint = 16777215;
   
   protected var _highlightColor:uint = 15658734;
   
   protected var _icon:DisplayObject;
   
   protected var _iconHolder:Sprite;
   
   protected var _iconRadius:Number;
   
   protected var _innerRadius:Number;
   
   protected var _outerRadius:Number;
   
   public function ArcButton(param1:Number, param2:Number, param3:Number, param4:Number)
   {
      super();
      this._arc = param1;
      this._outerRadius = param2;
      this._iconRadius = param3;
      this._innerRadius = param4;
      this._bg = new Shape();
      addChild(this._bg);
      this._iconHolder = new Sprite();
      addChild(this._iconHolder);
      this.drawArc(16777215);
      addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver,false,0,true);
      addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut,false,0,true);
      addEventListener(MouseEvent.MOUSE_UP,this.onMouseGoUp,false,0,true);
   }
   
   protected function drawArc(param1:uint) : void
   {
      this._bg.graphics.clear();
      this._bg.graphics.lineStyle(2,this._borderColor);
      this._bg.graphics.beginFill(param1);
      this._bg.graphics.moveTo(this._innerRadius,0);
      this._bg.graphics.lineTo(this._outerRadius,0);
      var _loc2_:Number = 0;
      while(_loc2_ < this._arc)
      {
         this._bg.graphics.lineTo(Math.cos(_loc2_) * this._outerRadius,Math.sin(_loc2_) * this._outerRadius);
         _loc2_ += 0.05;
      }
      this._bg.graphics.lineTo(Math.cos(this._arc) * this._outerRadius,Math.sin(this._arc) * this._outerRadius);
      this._bg.graphics.lineTo(Math.cos(this._arc) * this._innerRadius,Math.sin(this._arc) * this._innerRadius);
      _loc2_ = Number(this._arc);
      while(_loc2_ > 0)
      {
         this._bg.graphics.lineTo(Math.cos(_loc2_) * this._innerRadius,Math.sin(_loc2_) * this._innerRadius);
         _loc2_ -= 0.05;
      }
      this._bg.graphics.lineTo(this._innerRadius,0);
      graphics.endFill();
   }
   
   public function setIcon(param1:Object) : void
   {
      var _loc2_:Number = NaN;
      if(param1 == null)
      {
         return;
      }
      while(this._iconHolder.numChildren > 0)
      {
         this._iconHolder.removeChildAt(0);
      }
      if(param1 is Class)
      {
         this._icon = new (param1 as Class)() as DisplayObject;
      }
      else if(param1 is DisplayObject)
      {
         this._icon = param1 as DisplayObject;
      }
      else if(param1 is String)
      {
         this._icon = new Label(param1 as String);
         (this._icon as Label).draw();
      }
      if(this._icon != null)
      {
         _loc2_ = this._bg.rotation * Math.PI / 180;
         this._icon.x = Math.round(-this._icon.width / 2);
         this._icon.y = Math.round(-this._icon.height / 2);
         this._iconHolder.addChild(this._icon);
         this._iconHolder.x = Math.round(Math.cos(_loc2_ + this._arc / 2) * this._iconRadius);
         this._iconHolder.y = Math.round(Math.sin(_loc2_ + this._arc / 2) * this._iconRadius);
      }
   }
   
   protected function onMouseOver(param1:MouseEvent) : void
   {
      this.drawArc(this._highlightColor);
   }
   
   protected function onMouseOut(param1:MouseEvent) : void
   {
      this.drawArc(this._color);
   }
   
   protected function onMouseGoUp(param1:MouseEvent) : void
   {
      dispatchEvent(new Event(Event.SELECT));
   }
   
   public function set borderColor(param1:uint) : void
   {
      this._borderColor = param1;
      this.drawArc(this._color);
   }
   
   public function get borderColor() : uint
   {
      return this._borderColor;
   }
   
   public function set color(param1:uint) : void
   {
      this._color = param1;
      this.drawArc(this._color);
   }
   
   public function get color() : uint
   {
      return this._color;
   }
   
   public function set highlightColor(param1:uint) : void
   {
      this._highlightColor = param1;
   }
   
   public function get highlightColor() : uint
   {
      return this._highlightColor;
   }
   
   override public function set rotation(param1:Number) : void
   {
      this._bg.rotation = param1;
   }
   
   override public function get rotation() : Number
   {
      return this._bg.rotation;
   }
}
