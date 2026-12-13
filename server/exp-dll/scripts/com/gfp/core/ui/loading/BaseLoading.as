package com.gfp.core.ui.loading
{
   import com.gfp.core.manager.LoadingManager;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.InteractiveObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import org.taomee.utils.DisplayUtil;
   
   public class BaseLoading extends EventDispatcher implements ILoading
   {
      
      private static const KEY:String = "baseLoading";
      
      protected var _loadingBar:MovieClip;
      
      protected var _parent:DisplayObjectContainer;
      
      protected var _percent:Number;
      
      protected var _closeEnabled:Boolean;
      
      protected var _closeBtn:InteractiveObject;
      
      protected var _percentBar:DisplayObject;
      
      protected var _percentText:TextField;
      
      public function BaseLoading(param1:DisplayObjectContainer = null, param2:Boolean = false)
      {
         super();
         this._parent = param1;
         this._loadingBar = this.getLoadingBar();
         this._closeBtn = this._loadingBar["closeBtn"];
         this._percentBar = this._loadingBar["loadingbar"];
         this._percentText = this._loadingBar["perNum"];
         if(this._percentText)
         {
            this._percentText.text = "0%";
         }
         if(this._closeBtn)
         {
            if(this._closeBtn is Sprite)
            {
               Sprite(this._closeBtn).buttonMode = true;
            }
         }
         this.closeEnabled = param2;
      }
      
      protected function getLoadingBar() : MovieClip
      {
         return LoadingManager.getMovieClip(this.key);
      }
      
      public function setPercent(param1:Number, param2:Number) : void
      {
         this._percent = Math.floor(param1 / param2 * 100);
      }
      
      public function show() : void
      {
         if(this._parent)
         {
            this._parent.addChild(this._loadingBar);
         }
      }
      
      public function hide() : void
      {
         DisplayUtil.removeForParent(this._loadingBar);
      }
      
      public function destroy() : void
      {
         if(this._closeBtn != null)
         {
            this._closeBtn.removeEventListener(MouseEvent.CLICK,this.onCloseHandler);
            this._closeBtn = null;
         }
         DisplayUtil.removeForParent(this._loadingBar);
         this._loadingBar = null;
         this._parent = null;
         this._percentText = null;
      }
      
      public function get loadingBar() : DisplayObject
      {
         return this._loadingBar;
      }
      
      public function get parent() : DisplayObjectContainer
      {
         return this._parent;
      }
      
      public function set closeEnabled(param1:Boolean) : void
      {
         this._closeEnabled = param1;
         if(this._closeBtn != null)
         {
            if(this._closeEnabled)
            {
               this._closeBtn.visible = this._closeEnabled;
               this._closeBtn.addEventListener(MouseEvent.CLICK,this.onCloseHandler);
            }
            else
            {
               this._closeBtn.visible = this._closeEnabled;
               this._closeBtn.removeEventListener(MouseEvent.CLICK,this.onCloseHandler);
            }
         }
      }
      
      public function set title(param1:String) : void
      {
      }
      
      public function get key() : String
      {
         return KEY;
      }
      
      public function set text(param1:String) : void
      {
      }
      
      private function onCloseHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(Event.CLOSE));
      }
   }
}

