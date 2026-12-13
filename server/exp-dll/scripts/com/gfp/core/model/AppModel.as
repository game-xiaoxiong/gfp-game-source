package com.gfp.core.model
{
   import com.gfp.core.events.GfpEvent;
   import com.gfp.core.events.UILoadEvent;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.ModuleManager;
   import com.gfp.core.ui.UILoader;
   import com.gfp.core.ui.loading.LoadingType;
   import com.gfp.core.utils.Logger;
   import com.gfp.core.utils.PanelType;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import flash.events.IOErrorEvent;
   import org.taomee.module.IDisplayModule;
   
   public class AppModel extends EventDispatcher
   {
      
      public var isEsc:Boolean = true;
      
      private var _state:int = 1;
      
      private var _isLoading:Boolean = false;
      
      private var _url:String;
      
      private var _title:String;
      
      private var _mode:IDisplayModule;
      
      private var _data:Object;
      
      private var _loader:UILoader;
      
      private var _events:IEventDispatcher = new EventDispatcher();
      
      private var _depth:int;
      
      public function AppModel(param1:String, param2:String)
      {
         super();
         this._url = param1;
         this._title = param2;
      }
      
      public function get url() : String
      {
         return this._url;
      }
      
      public function get events() : IEventDispatcher
      {
         return this._events;
      }
      
      public function get module() : IDisplayModule
      {
         return this._mode;
      }
      
      public function get hasParent() : Boolean
      {
         if(this._mode)
         {
            return this._mode.parentContainer == null ? false : true;
         }
         return false;
      }
      
      public function setup() : void
      {
         if(this._mode)
         {
            return;
         }
         if(this._isLoading)
         {
            return;
         }
         this._isLoading = true;
         this._loader = new UILoader(this._url,LayerManager.topLevel,LoadingType.TITLE_AND_PERCENT,this._title);
         this._loader.addEventListener(UILoadEvent.COMPLETE,this.onLoadComplete);
         this._loader.addEventListener(UILoadEvent.CLOSE,this.onLoadClose);
         this._loader.addEventListener(IOErrorEvent.IO_ERROR,this.onError);
         this._loader.load();
      }
      
      public function init(param1:Object = null) : void
      {
         this._data = param1;
         if(this._data != null && this._data.hasOwnProperty("isEsc"))
         {
            this.isEsc = this._data["isEsc"];
         }
         if(this._mode)
         {
            this._mode.init(param1);
         }
         this.setup();
      }
      
      public function show() : void
      {
         this._state = PanelType.SHOW;
         if(!this.hasParent || !this.toggle)
         {
            if(this._mode)
            {
               this._mode.show();
            }
         }
         this.setup();
      }
      
      public function hide() : void
      {
         this._state = PanelType.HIDE;
         if(this.hasParent)
         {
            this._mode.hide();
         }
      }
      
      public function destroy() : void
      {
         this._isLoading = false;
         ModuleManager.remove(this._url);
         this.clearLoaderEvent();
         if(this._loader)
         {
            this._loader.destroy(true);
            this._loader = null;
         }
         this.clearModeEvent();
         if(this._mode)
         {
            this._mode.destroy();
            this._mode = null;
         }
         this._data = null;
         this._events = null;
         dispatchEvent(new GfpEvent(GfpEvent.DESTROY));
      }
      
      private function clearLoaderEvent() : void
      {
         if(this._loader)
         {
            this._loader.removeEventListener(UILoadEvent.COMPLETE,this.onLoadComplete);
            this._loader.removeEventListener(UILoadEvent.CLOSE,this.onLoadClose);
            this._loader.removeEventListener(IOErrorEvent.IO_ERROR,this.onError);
         }
      }
      
      private function clearModeEvent() : void
      {
         if(this._mode)
         {
            this._mode.removeEventListener(GfpEvent.SHOW,this.onModeShow);
            this._mode.removeEventListener(GfpEvent.HIDE,this.onModeHide);
            this._mode.removeEventListener(GfpEvent.DESTROY,this.onModeDestroy);
         }
      }
      
      private function onLoadComplete(param1:UILoadEvent) : void
      {
         this._loader.removeEventListener(UILoadEvent.COMPLETE,this.onLoadComplete);
         this._loader.removeEventListener(UILoadEvent.CLOSE,this.onLoadClose);
         this._loader.removeEventListener(IOErrorEvent.IO_ERROR,this.onError);
         this._isLoading = false;
         this._mode = param1.uiloader.content as IDisplayModule;
         this._mode.setup();
         this._mode.addEventListener(GfpEvent.SHOW,this.onModeShow);
         this._mode.addEventListener(GfpEvent.HIDE,this.onModeHide);
         this._mode.addEventListener(GfpEvent.DESTROY,this.onModeDestroy);
         this._events = this._mode as IEventDispatcher;
         if(this._data != null)
         {
            this._mode.init(this._data);
         }
         if(this._state == PanelType.SHOW)
         {
            this._mode.show();
         }
         dispatchEvent(new Event(Event.COMPLETE));
      }
      
      private function onLoadClose(param1:UILoadEvent) : void
      {
         this.destroy();
         dispatchEvent(new Event(Event.CLOSE));
      }
      
      private function onError(param1:IOErrorEvent) : void
      {
         this.destroy();
         dispatchEvent(param1);
         Logger.error(this,"应用模块加载出错" + param1.text);
      }
      
      public function get toggle() : Boolean
      {
         if(this._mode == null || !Object(this._mode).hasOwnProperty("toggle"))
         {
            return true;
         }
         return this._mode["toggle"];
      }
      
      private function onModeShow(param1:Event) : void
      {
         this._state = PanelType.SHOW;
         dispatchEvent(param1);
      }
      
      private function onModeHide(param1:Event) : void
      {
         this._state = PanelType.HIDE;
         dispatchEvent(param1);
      }
      
      private function onModeDestroy(param1:Event) : void
      {
         this._isLoading = false;
         ModuleManager.remove(this._url);
         this.clearLoaderEvent();
         if(this._loader)
         {
            this._loader.destroy(true);
            this._loader = null;
         }
         this.clearModeEvent();
         if(this._mode)
         {
            this._mode = null;
         }
         this._data = null;
         this._events = null;
         dispatchEvent(new GfpEvent(GfpEvent.DESTROY));
      }
      
      public function get state() : uint
      {
         return this._state;
      }
      
      public function get depth() : int
      {
         return this._depth;
      }
      
      public function set depth(param1:int) : void
      {
         this._depth = param1;
      }
   }
}

