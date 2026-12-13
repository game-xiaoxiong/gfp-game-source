package com.gfp.module
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import org.taomee.utils.DisplayUtil;
   
   public class BasePanelProxy
   {
      
      protected var _closeBtn:SimpleButton;
      
      protected var _ui:MovieClip;
      
      protected var _parent:DisplayObjectContainer;
      
      protected var _host:Object;
      
      protected var _isShow:Boolean;
      
      public function BasePanelProxy(param1:MovieClip, param2:DisplayObjectContainer, param3:Object)
      {
         super();
         this._ui = param1;
         this._parent = param2;
         this._host = param3;
         this._closeBtn = param1["closeBtn"];
      }
      
      protected function addEvent() : void
      {
         if(this._closeBtn)
         {
            this._closeBtn.addEventListener(MouseEvent.CLICK,this.onCloseClick);
         }
      }
      
      protected function removeEvent() : void
      {
         if(this._closeBtn)
         {
            this._closeBtn.removeEventListener(MouseEvent.CLICK,this.onCloseClick);
         }
      }
      
      protected function onCloseClick(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      public function show(... rest) : void
      {
         this._ui.visible = true;
         this._parent.addChild(this._ui);
         this.addEvent();
         this._isShow = true;
      }
      
      public function hide() : void
      {
         this._ui.visible = false;
         DisplayUtil.removeForParent(this._ui);
         this.removeEvent();
         this._isShow = false;
      }
      
      public function get isShow() : Boolean
      {
         return this._isShow;
      }
      
      public function dispose() : void
      {
         this.removeEvent();
         this._parent = null;
         this._ui = null;
      }
   }
}

