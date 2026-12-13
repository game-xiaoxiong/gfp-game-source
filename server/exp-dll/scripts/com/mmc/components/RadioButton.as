package com.mmc.components
{
   import com.mmc.core.Component;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class RadioButton extends Component
   {
      
      protected static var buttons:Array;
      
      protected var _back:Sprite;
      
      protected var _button:Sprite;
      
      protected var _selected:Boolean = false;
      
      protected var _label:Label;
      
      protected var _labelText:String = "";
      
      protected var _groupName:String = "defaultRadioGroup";
      
      public function RadioButton(param1:String = "", param2:Boolean = false, param3:Function = null)
      {
         RadioButton.addButton(this);
         this._selected = param2;
         this._labelText = param1;
         super();
         if(param3 != null)
         {
            addEventListener(MouseEvent.CLICK,param3,false,0,true);
         }
      }
      
      protected static function addButton(param1:RadioButton) : void
      {
         if(buttons == null)
         {
            buttons = new Array();
         }
         buttons.push(param1);
      }
      
      protected static function clear(param1:RadioButton) : void
      {
         var _loc2_:RadioButton = null;
         for each(_loc2_ in buttons)
         {
            if(_loc2_ != param1 && _loc2_.groupName == param1.groupName)
            {
               _loc2_.selected = false;
            }
         }
      }
      
      override protected function init() : void
      {
         super.init();
         buttonMode = true;
         useHandCursor = true;
         addEventListener(MouseEvent.CLICK,this.onClick,false,1,true);
         this.selected = this._selected;
      }
      
      override protected function addChildren() : void
      {
         this._back = new Sprite();
         this._back.filters = [Style.getShadow(2,true)];
         addChild(this._back);
         this._button = new Sprite();
         this._button.filters = [Style.getShadow(1)];
         this._button.visible = false;
         addChild(this._button);
         this._label = new Label(this._labelText);
         addChild(this._label);
         this.draw();
         mouseChildren = false;
      }
      
      override public function draw() : void
      {
         super.draw();
         this._back.graphics.clear();
         this._back.graphics.beginFill(Style.BACKGROUND);
         this._back.graphics.drawCircle(5,5,5);
         this._back.graphics.endFill();
         this._button.graphics.clear();
         this._button.graphics.beginFill(Style.BUTTON_FACE);
         this._button.graphics.drawCircle(5,5,3);
         this._label.x = 12;
         this._label.y = (10 - this._label.height) / 2;
         this._label.text = this._labelText;
         this._label.draw();
         _width = this._label.width + 12;
         _height = 10;
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         this.selected = true;
      }
      
      public function set selected(param1:Boolean) : void
      {
         this._selected = param1;
         this._button.visible = this._selected;
         if(this._selected)
         {
            RadioButton.clear(this);
         }
      }
      
      public function get selected() : Boolean
      {
         return this._selected;
      }
      
      public function set label(param1:String) : void
      {
         this._labelText = param1;
         invalidate();
      }
      
      public function get label() : String
      {
         return this._labelText;
      }
      
      public function get groupName() : String
      {
         return this._groupName;
      }
      
      public function set groupName(param1:String) : void
      {
         this._groupName = param1;
      }
   }
}

