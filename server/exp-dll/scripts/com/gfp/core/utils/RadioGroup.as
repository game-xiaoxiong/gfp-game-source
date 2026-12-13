package com.gfp.core.utils
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   
   public class RadioGroup extends EventDispatcher
   {
      
      protected var _group:Vector.<MovieClip>;
      
      protected var _currentIndex:int;
      
      public function RadioGroup(param1:Vector.<MovieClip>, param2:int = -1)
      {
         super();
         this._group = param1;
         this.addListeners();
         if(param2 != -1 && param2 < this._group.length)
         {
            this._currentIndex = param2;
            this._group[param2].gotoAndStop(3);
         }
      }
      
      protected function addListeners() : void
      {
         var _loc1_:MovieClip = null;
         for each(_loc1_ in this._group)
         {
            _loc1_.gotoAndStop(1);
            _loc1_.buttonMode = true;
            _loc1_.addEventListener(MouseEvent.CLICK,this.onMouseEvent);
         }
      }
      
      private function onMouseEvent(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         var _loc3_:int = this._group.indexOf(_loc2_);
         this.setCurrentIndex(_loc3_,true);
      }
      
      protected function removeListeners() : void
      {
         while(this._group.length)
         {
            this._group.shift().removeEventListener(MouseEvent.CLICK,this.onMouseEvent);
         }
      }
      
      public function get currentIndex() : int
      {
         return this._currentIndex;
      }
      
      public function set currentIndex(param1:int) : void
      {
         if(this._currentIndex != param1)
         {
            this.setCurrentIndex(param1,false);
         }
      }
      
      private function setCurrentIndex(param1:int, param2:Boolean) : void
      {
         if(param1 == this._currentIndex)
         {
            return;
         }
         if(this._currentIndex != -1)
         {
            this._group[this._currentIndex].gotoAndStop(1);
         }
         this._currentIndex = param1;
         if(this._currentIndex != -1)
         {
            this._group[this._currentIndex].gotoAndStop(3);
         }
         if(param2)
         {
            dispatchEvent(new Event(Event.CHANGE));
         }
      }
      
      public function destroy() : void
      {
         this.removeListeners();
         this._group = null;
      }
   }
}

