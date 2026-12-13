package com.mmc.components
{
   import flash.display.Shape;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class Calendar extends Panel
   {
      
      protected var _dateLabel:Label;
      
      protected var _day:int;
      
      protected var _dayButtons:Array = new Array();
      
      protected var _month:int;
      
      protected var _monthNames:Array = ["January","February","March","April","May","June","July","August","September","October","November","December"];
      
      protected var _selection:Shape;
      
      protected var _year:int;
      
      public function Calendar()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
         setSize(140,140);
         var _loc1_:Date = new Date();
         this.setDate(_loc1_);
      }
      
      override protected function addChildren() : void
      {
         var _loc6_:int = 0;
         var _loc7_:PushButton = null;
         super.addChildren();
         var _loc1_:int = 0;
         while(_loc1_ < 6)
         {
            _loc6_ = 0;
            while(_loc6_ < 7)
            {
               _loc7_ = new PushButton();
               _loc7_.move(_loc6_ * 20,20 + _loc1_ * 20);
               content.addChild(_loc7_);
               _loc7_.setSize(19,19);
               _loc7_.addEventListener(MouseEvent.CLICK,this.onDayClick,false,0,true);
               this._dayButtons.push(_loc7_);
               _loc6_++;
            }
            _loc1_++;
         }
         this._dateLabel = new Label();
         this._dateLabel.move(25,0);
         content.addChild(this._dateLabel);
         this._dateLabel.autoSize = true;
         var _loc2_:PushButton = new PushButton("«");
         _loc2_.move(2,2);
         content.addChild(_loc2_);
         _loc2_.addEventListener(MouseEvent.CLICK,this.onPrevYear,false,0,true);
         _loc2_.setSize(14,14);
         var _loc3_:PushButton = new PushButton("<");
         _loc3_.move(17,2);
         content.addChild(_loc3_);
         _loc3_.addEventListener(MouseEvent.CLICK,this.onPrevMonth,false,0,true);
         _loc3_.setSize(14,14);
         var _loc4_:PushButton = new PushButton(">");
         _loc4_.move(108,2);
         content.addChild(_loc4_);
         _loc4_.addEventListener(MouseEvent.CLICK,this.onNextMonth,false,0,true);
         _loc4_.setSize(14,14);
         var _loc5_:PushButton = new PushButton("»");
         _loc5_.move(124,2);
         content.addChild(_loc5_);
         _loc5_.addEventListener(MouseEvent.CLICK,this.onNextYear,false,0,true);
         _loc5_.setSize(14,14);
         this._selection = new Shape();
         this._selection.graphics.beginFill(0,0.15);
         this._selection.graphics.drawRect(1,1,18,18);
         this.content.addChild(this._selection);
      }
      
      protected function getEndDay(param1:int, param2:int) : int
      {
         switch(param1)
         {
            case 0:
            case 2:
            case 4:
            case 6:
            case 7:
            case 9:
            case 11:
               return 31;
            case 1:
               if(param2 % 400 == 0 || param2 % 100 != 0 && param2 % 4 == 0)
               {
                  return 29;
               }
               return 28;
               break;
            default:
               return 30;
         }
      }
      
      public function setDate(param1:Date) : void
      {
         var _loc4_:int = 0;
         var _loc5_:PushButton = null;
         this._year = param1.fullYear;
         this._month = param1.month;
         this._day = param1.date;
         var _loc2_:int = new Date(this._year,this._month,1).day;
         var _loc3_:int = this.getEndDay(this._month,this._year);
         _loc4_ = 0;
         while(_loc4_ < 42)
         {
            this._dayButtons[_loc4_].visible = false;
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = this._dayButtons[_loc4_ + _loc2_];
            _loc5_.visible = true;
            _loc5_.label = (_loc4_ + 1).toString();
            _loc5_.tag = _loc4_ + 1;
            if(_loc4_ + 1 == this._day)
            {
               this._selection.x = _loc5_.x;
               this._selection.y = _loc5_.y;
            }
            _loc4_++;
         }
         this._dateLabel.text = this._monthNames[this._month] + "  " + this._year;
         this._dateLabel.draw();
         this._dateLabel.x = (width - this._dateLabel.width) / 2;
      }
      
      public function setYearMonthDay(param1:int, param2:int, param3:int) : void
      {
         this.setDate(new Date(param1,param2,param3));
      }
      
      protected function onNextMonth(param1:MouseEvent) : void
      {
         ++this._month;
         if(this._month > 11)
         {
            this._month = 0;
            ++this._year;
         }
         this._day = Math.min(this._day,this.getEndDay(this._month,this._year));
         this.setYearMonthDay(this._year,this._month,this._day);
      }
      
      protected function onPrevMonth(param1:MouseEvent) : void
      {
         --this._month;
         if(this._month < 0)
         {
            this._month = 11;
            --this._year;
         }
         this._day = Math.min(this._day,this.getEndDay(this._month,this._year));
         this.setYearMonthDay(this._year,this._month,this._day);
      }
      
      protected function onNextYear(param1:MouseEvent) : void
      {
         ++this._year;
         this._day = Math.min(this._day,this.getEndDay(this._month,this._year));
         this.setYearMonthDay(this._year,this._month,this._day);
      }
      
      protected function onPrevYear(param1:MouseEvent) : void
      {
         --this._year;
         this._day = Math.min(this._day,this.getEndDay(this._month,this._year));
         this.setYearMonthDay(this._year,this._month,this._day);
      }
      
      protected function onDayClick(param1:MouseEvent) : void
      {
         this._day = param1.target.tag;
         this.setYearMonthDay(this._year,this._month,this._day);
         dispatchEvent(new Event(Event.SELECT));
      }
      
      public function get selectedDate() : Date
      {
         return new Date(this._year,this._month,this._day);
      }
      
      public function get month() : int
      {
         return this._month;
      }
      
      public function get year() : int
      {
         return this._year;
      }
      
      public function get day() : int
      {
         return this._day;
      }
   }
}

