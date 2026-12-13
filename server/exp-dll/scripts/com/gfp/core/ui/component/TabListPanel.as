package com.gfp.core.ui.component
{
   import com.gfp.core.ui.events.TabButtonEvent;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class TabListPanel extends Sprite
   {
      
      private var _groupList:Array;
      
      private var _currentTab:MovieClip;
      
      public function TabListPanel(... rest)
      {
         super();
         this._groupList = rest;
      }
      
      public function init(... rest) : void
      {
         var _loc3_:MovieClip = null;
         this._groupList = rest;
         var _loc2_:uint = 0;
         while(_loc2_ < this._groupList.length)
         {
            _loc3_ = this._groupList[_loc2_];
            _loc3_.gotoAndStop(1);
            _loc3_.buttonMode = true;
            _loc3_.addEventListener(MouseEvent.CLICK,this.onTabButtonClick);
            _loc2_++;
         }
      }
      
      public function setSelected(param1:int) : void
      {
         var _loc3_:uint = 0;
         var _loc2_:MovieClip = this._groupList[param1] as MovieClip;
         if(this._currentTab == _loc2_)
         {
            return;
         }
         while(_loc3_ < this._groupList.length)
         {
            this._groupList[_loc3_].gotoAndStop(1);
            if(_loc3_ == param1)
            {
               this._groupList[_loc3_].gotoAndStop(2);
               dispatchEvent(new TabButtonEvent(TabButtonEvent.TABBUTTON_CLICK,_loc3_));
            }
            _loc3_++;
         }
         this._currentTab = _loc2_;
      }
      
      private function onTabButtonClick(param1:MouseEvent) : void
      {
         var _loc3_:uint = 0;
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(this._currentTab == _loc2_)
         {
            return;
         }
         while(_loc3_ < this._groupList.length)
         {
            this._groupList[_loc3_].gotoAndStop(1);
            if(this._groupList[_loc3_] == _loc2_)
            {
               this._groupList[_loc3_].gotoAndStop(2);
               dispatchEvent(new TabButtonEvent(TabButtonEvent.TABBUTTON_CLICK,_loc3_));
            }
            _loc3_++;
         }
         this._currentTab = _loc2_;
      }
      
      public function destroy() : void
      {
         var _loc2_:MovieClip = null;
         var _loc1_:uint = 0;
         while(_loc1_ < this._groupList.length)
         {
            _loc2_ = this._groupList[_loc1_];
            _loc2_.removeEventListener(MouseEvent.CLICK,this.onTabButtonClick);
            _loc2_ = null;
            _loc1_++;
         }
         this._currentTab = null;
         this._groupList.length = 0;
      }
   }
}

