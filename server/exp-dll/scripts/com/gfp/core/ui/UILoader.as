package com.gfp.core.ui
{
   import com.gfp.core.events.UILoadEvent;
   import com.gfp.core.manager.LoadingManager;
   import com.gfp.core.ui.loading.ILoading;
   import com.gfp.core.utils.Logger;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.events.ProgressEvent;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import org.taomee.utils.DisplayUtil;
   
   public class UILoader extends EventDispatcher
   {
      
      private var _loadingView:ILoading;
      
      private var _autoCloseLoading:Boolean;
      
      private var _parent:DisplayObjectContainer;
      
      private var _url:String;
      
      private var _loader:Loader;
      
      private var _isCurrentApp:Boolean;
      
      private var _isLoading:Boolean = false;
      
      public function UILoader(param1:String = "", param2:DisplayObjectContainer = null, param3:int = -1, param4:String = "", param5:Boolean = true, param6:Boolean = false)
      {
         super();
         this._isCurrentApp = param6;
         this._url = param1;
         this._parent = param2;
         this._autoCloseLoading = param5;
         this._loader = new Loader();
         this._loader.contentLoaderInfo.addEventListener(Event.OPEN,this.onOpenHandler);
         this._loader.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onCompleteHandler);
         this._loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,this.onErrorHandler);
         this._loader.contentLoaderInfo.addEventListener(ProgressEvent.PROGRESS,this.onProgressHandler);
         this._loadingView = LoadingManager.getLoading(param3,param2,param4);
         this._loadingView.addEventListener(Event.CLOSE,this.onLoadingCloseHandler);
      }
      
      public function get loading() : ILoading
      {
         return this._loadingView;
      }
      
      public function get loader() : Loader
      {
         return this._loader;
      }
      
      public function set parent(param1:DisplayObjectContainer) : void
      {
         this._parent = param1;
      }
      
      public function get parent() : DisplayObjectContainer
      {
         return this._parent;
      }
      
      public function set closeEnabled(param1:Boolean) : void
      {
         this._loadingView.closeEnabled = param1;
      }
      
      public function get sharedEvents() : EventDispatcher
      {
         return this._loader.contentLoaderInfo.sharedEvents;
      }
      
      public function get content() : DisplayObject
      {
         return this._loader.content;
      }
      
      public function load(param1:String = "") : void
      {
         var _loc2_:LoaderContext = new LoaderContext();
         _loc2_.allowCodeImport = true;
         if(this._isCurrentApp)
         {
            _loc2_.applicationDomain = ApplicationDomain.currentDomain;
         }
         if(param1 != "")
         {
            this._url = param1;
         }
         if(this._url != "")
         {
            this._loader.load(new URLRequest(this._url),_loc2_);
            this._isLoading = true;
         }
      }
      
      public function close() : void
      {
         if(this._loader.content is MovieClip)
         {
            DisplayUtil.stopAllMovieClip(this._loader.content as DisplayObjectContainer);
         }
         this._isLoading = false;
         this._loadingView.hide();
         try
         {
            this._loader.close();
         }
         catch(e:Error)
         {
         }
         dispatchEvent(new UILoadEvent(UILoadEvent.CLOSE,this));
      }
      
      public function destroy(param1:Boolean = false) : void
      {
         this.close();
         this._loader.contentLoaderInfo.removeEventListener(Event.OPEN,this.onOpenHandler);
         this._loader.contentLoaderInfo.removeEventListener(Event.COMPLETE,this.onCompleteHandler);
         this._loader.contentLoaderInfo.removeEventListener(IOErrorEvent.IO_ERROR,this.onErrorHandler);
         this._loader.contentLoaderInfo.removeEventListener(ProgressEvent.PROGRESS,this.onProgressHandler);
         if(param1)
         {
            this._loader.unloadAndStop();
         }
         this._loadingView.removeEventListener(Event.CLOSE,this.onLoadingCloseHandler);
         this._loadingView.destroy();
         this._loadingView = null;
         this._parent = null;
         this._loader = null;
      }
      
      private function onOpenHandler(param1:Event) : void
      {
         this._loadingView.show();
         dispatchEvent(new UILoadEvent(UILoadEvent.OPEN,this));
      }
      
      private function onCompleteHandler(param1:Event) : void
      {
         this._isLoading = false;
         if(this._autoCloseLoading)
         {
            this._loadingView.hide();
         }
         dispatchEvent(new UILoadEvent(UILoadEvent.COMPLETE,this));
      }
      
      private function onErrorHandler(param1:IOErrorEvent) : void
      {
         this._isLoading = false;
         dispatchEvent(param1);
         Logger.error(this,"加载出错！" + this._url);
      }
      
      private function onProgressHandler(param1:ProgressEvent) : void
      {
         this._loadingView.setPercent(param1.bytesLoaded,param1.bytesTotal);
      }
      
      private function onLoadingCloseHandler(param1:Event) : void
      {
         this.close();
      }
      
      public function get url() : String
      {
         return this._url;
      }
   }
}

