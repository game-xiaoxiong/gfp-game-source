package com.mmc.components
{
   import com.mmc.core.Component;
   import flash.events.Event;
   
   public class Accordion extends Component
   {
      
      protected var _windows:Array;
      
      protected var _winWidth:Number = 100;
      
      protected var _winHeight:Number = 100;
      
      protected var _vbox:VBox;
      
      public function Accordion()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
         this.setSize(100,120);
      }
      
      override protected function addChildren() : void
      {
         var _loc2_:Window = null;
         this._vbox = new VBox();
         addChild(this._vbox);
         this._vbox.spacing = 0;
         this._windows = new Array();
         var _loc1_:int = 0;
         while(_loc1_ < 2)
         {
            _loc2_ = new Window("Section " + (_loc1_ + 1));
            this._vbox.addChild(_loc2_);
            _loc2_.grips.visible = false;
            _loc2_.draggable = false;
            _loc2_.addEventListener(Event.SELECT,this.onWindowSelect,false,0,true);
            if(_loc1_ != 0)
            {
               _loc2_.minimized = true;
            }
            this._windows.push(_loc2_);
            _loc1_++;
         }
      }
      
      public function addWindow(param1:String) : void
      {
         var _loc2_:Window = new Window(param1);
         this._vbox.addChild(_loc2_);
         _loc2_.minimized = true;
         _loc2_.draggable = false;
         _loc2_.grips.visible = false;
         _loc2_.addEventListener(Event.SELECT,this.onWindowSelect,false,0,true);
         this._windows.push(_loc2_);
         this._winHeight = _height - (this._windows.length - 1) * 20;
         this.setSize(this._winWidth,this._winHeight);
      }
      
      override public function setSize(param1:Number, param2:Number) : void
      {
         super.setSize(param1,param2);
         this._winWidth = param1;
         this._winHeight = param2 - (this._windows.length - 1) * 20;
         this.draw();
      }
      
      override public function draw() : void
      {
         super.draw();
         this._winHeight = Math.max(this._winHeight,40);
         var _loc1_:int = 0;
         while(_loc1_ < this._windows.length)
         {
            this._windows[_loc1_].setSize(this._winWidth,this._winHeight);
            this._vbox.draw();
            _loc1_++;
         }
      }
      
      public function getWindowAt(param1:int) : Window
      {
         return this._windows[param1];
      }
      
      protected function onWindowSelect(param1:Event) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Window = param1.target as Window;
         if(_loc2_.minimized)
         {
            _loc3_ = 0;
            while(_loc3_ < this._windows.length)
            {
               this._windows[_loc3_].minimized = true;
               _loc3_++;
            }
            _loc2_.minimized = false;
         }
         this._vbox.draw();
      }
      
      override public function set width(param1:Number) : void
      {
         this._winWidth = param1;
         super.width = param1;
      }
      
      override public function set height(param1:Number) : void
      {
         this._winHeight = param1 - (this._windows.length - 1) * 20;
         super.height = param1;
      }
   }
}

