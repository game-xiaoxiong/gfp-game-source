package com.gfp.core.ui.tabGroup
{
   import flash.display.MovieClip;
   import flash.events.*;
   import flash.utils.Dictionary;
   
   public class TabButtonGroup extends EventDispatcher
   {
      
      public var buttonDic:Dictionary;
      
      public function TabButtonGroup()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         this.buttonDic = new Dictionary(true);
      }
      
      public function addTabButton(param1:MovieClip) : void
      {
         if(!param1)
         {
            return;
         }
         param1.stop();
         this.buttonDic[param1] = param1;
         this.setMouseEnable(param1,true);
         this.addListener(param1);
      }
      
      public function addTabButtons(... rest) : void
      {
         var _loc3_:MovieClip = null;
         if(rest == null)
         {
            return;
         }
         var _loc2_:uint = 0;
         while(_loc2_ < rest.length)
         {
            _loc3_ = rest[_loc2_];
            if(_loc3_)
            {
               this.addTabButton(_loc3_);
            }
            _loc2_++;
         }
      }
      
      public function removeTabButton(param1:MovieClip) : void
      {
         this.removeListener(param1);
         this.setMouseEnable(param1,false);
         if(this.buttonDic[param1])
         {
            delete this.buttonDic[param1];
         }
      }
      
      private function addListener(param1:MovieClip) : void
      {
         param1.addEventListener(MouseEvent.MOUSE_DOWN,this.onButtonMouse);
         param1.addEventListener(MouseEvent.MOUSE_OVER,this.onButtonMouse);
         param1.addEventListener(MouseEvent.MOUSE_OUT,this.onButtonMouse);
      }
      
      private function removeListener(param1:MovieClip) : void
      {
         param1.removeEventListener(MouseEvent.MOUSE_DOWN,this.onButtonMouse);
         param1.removeEventListener(MouseEvent.MOUSE_OVER,this.onButtonMouse);
         param1.removeEventListener(MouseEvent.MOUSE_OUT,this.onButtonMouse);
      }
      
      private function onButtonMouse(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.selectBo)
         {
            return;
         }
         if(param1.type == MouseEvent.CLICK)
         {
            this.click(_loc2_);
         }
         if(param1.type == MouseEvent.MOUSE_DOWN)
         {
            this.click(_loc2_);
         }
         if(param1.type == MouseEvent.MOUSE_OVER)
         {
            _loc2_.gotoAndStop(2);
         }
         if(param1.type == MouseEvent.MOUSE_OUT)
         {
            _loc2_.gotoAndStop(1);
         }
      }
      
      private function click(param1:MovieClip = null) : void
      {
         var _loc2_:MovieClip = null;
         for each(_loc2_ in this.buttonDic)
         {
            this.setEnable(_loc2_,true);
         }
         if(param1)
         {
            this.setEnable(param1,false);
            dispatchEvent(new TabButtonGroupEvent(TabButtonGroupEvent.BUTTON_CLICK,param1));
         }
      }
      
      public function setDefaultTab(param1:MovieClip = null) : void
      {
         if(!param1)
         {
            this.click();
         }
         else
         {
            param1.dispatchEvent(new MouseEvent(MouseEvent.MOUSE_DOWN));
         }
      }
      
      public function setEnable(param1:MovieClip, param2:Boolean) : void
      {
         if(param2)
         {
            param1.gotoAndStop(1);
            param1.selectBo = !param2;
         }
         else
         {
            param1.gotoAndStop(3);
            param1.selectBo = !param2;
         }
         this.setMouseEnable(param1,param2);
      }
      
      private function setMouseEnable(param1:MovieClip, param2:Boolean) : void
      {
         param1.mouseEnabled = param2;
         param1.enabled = param2;
         param1.buttonMode = param2;
         param1.mouseChildren = param2;
      }
      
      public function destroy() : void
      {
         this.clear();
         this.buttonDic = null;
      }
      
      public function clear() : void
      {
         var _loc1_:MovieClip = null;
         for each(_loc1_ in this.buttonDic)
         {
            this.removeTabButton(_loc1_);
            delete this.buttonDic[_loc1_];
         }
      }
   }
}

