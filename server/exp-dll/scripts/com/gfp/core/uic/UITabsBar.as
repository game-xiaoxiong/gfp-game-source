package com.gfp.core.uic
{
   import com.gfp.core.events.ItemEvent;
   import flash.display.InteractiveObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import org.taomee.manager.DepthManager;
   
   public class UITabsBar extends EventDispatcher
   {
      
      private var _tabs:Array = [];
      
      private var _selectItem:InteractiveObject;
      
      private var _useHandCursor:Boolean = true;
      
      private var _index:int;
      
      public function UITabsBar()
      {
         super();
      }
      
      public function destroy() : void
      {
         this._tabs.forEach(function(param1:InteractiveObject, param2:int, param3:Array):void
         {
            param1.removeEventListener(MouseEvent.CLICK,onClick);
         });
         this._tabs = null;
         this._selectItem = null;
      }
      
      public function get index() : int
      {
         return this._index;
      }
      
      public function get useHandCursor() : Boolean
      {
         return this._useHandCursor;
      }
      
      public function set useHandCursor(param1:Boolean) : void
      {
         var value:Boolean = param1;
         this._useHandCursor = value;
         this._tabs.forEach(function(param1:InteractiveObject, param2:int, param3:Array):void
         {
            setHandCursor(param1,_useHandCursor);
         });
      }
      
      public function addTab(param1:InteractiveObject) : void
      {
         if(param1 is MovieClip)
         {
            MovieClip(param1).gotoAndStop(1);
         }
         this._tabs.push(param1);
         this.setHandCursor(param1,this._useHandCursor);
         param1.addEventListener(MouseEvent.CLICK,this.onClick);
         if(this._tabs.length == 1)
         {
            this.setSelectItem(this._tabs[0]);
         }
      }
      
      public function removeTab(param1:InteractiveObject) : void
      {
         param1.removeEventListener(MouseEvent.CLICK,this.onClick);
         var _loc2_:int = this._tabs.indexOf(param1);
         if(_loc2_ != -1)
         {
            this._tabs.splice(_loc2_,1);
         }
         if(param1 == this._selectItem)
         {
            if(this._tabs.length > 0)
            {
               this.setSelectItem(this._tabs[0]);
            }
         }
      }
      
      public function setSelectIndex(param1:int) : void
      {
         this.setSelectItem(this._tabs[param1]);
      }
      
      public function setSelectItem(param1:InteractiveObject) : void
      {
         var index:int;
         var o:InteractiveObject = param1;
         if(o == this._selectItem)
         {
            return;
         }
         index = this._tabs.indexOf(o);
         if(index == -1)
         {
            return;
         }
         this._index = index;
         this._tabs.forEach(function(param1:InteractiveObject, param2:int, param3:Array):void
         {
            param1.mouseEnabled = true;
            DepthManager.bringToBottom(param1);
            if(param1 is MovieClip)
            {
               MovieClip(param1).gotoAndStop(1);
            }
         });
         DepthManager.bringToTop(o);
         this._selectItem = o;
         this._selectItem.mouseEnabled = false;
         if(this._selectItem is MovieClip)
         {
            MovieClip(this._selectItem).gotoAndStop(2);
         }
      }
      
      private function setHandCursor(param1:InteractiveObject, param2:Boolean) : void
      {
         if(param1 is Sprite)
         {
            Sprite(param1).buttonMode = true;
            Sprite(param1).useHandCursor = param2;
         }
         else if(param1 is SimpleButton)
         {
            SimpleButton(param1).useHandCursor = param2;
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:InteractiveObject = param1.currentTarget as InteractiveObject;
         if(_loc2_ == null)
         {
            return;
         }
         this.setSelectItem(_loc2_);
         dispatchEvent(new ItemEvent(ItemEvent.ITEM_CLICK,null,this._tabs.indexOf(_loc2_),_loc2_));
      }
   }
}

