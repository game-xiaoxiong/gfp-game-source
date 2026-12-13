package com.gfp.core.ui
{
   import com.gfp.core.cache.ShareObjectByteCache;
   import com.gfp.core.cache.SharedObjectCacheObj;
   import com.gfp.core.manager.LoadingManager;
   import com.gfp.core.ui.loading.ILoading;
   import com.gfp.core.utils.Logger;
   import flash.display.DisplayObjectContainer;
   import flash.display.Loader;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.events.ProgressEvent;
   import flash.net.URLRequest;
   import flash.net.URLStream;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.utils.ByteArray;
   
   public class UICacheLoader extends EventDispatcher
   {
      
      private var _loadingView:ILoading;
      
      private var _autoCloseLoading:Boolean;
      
      private var _parent:DisplayObjectContainer;
      
      private var _url:String;
      
      private var _resLoader:Loader;
      
      private var _urlStream:URLStream;
      
      private var _isCurrentApp:Boolean;
      
      private var _isLoading:Boolean = false;
      
      public var content:Object;
      
      public function UICacheLoader(param1:DisplayObjectContainer = null, param2:int = -1, param3:String = "", param4:Boolean = true, param5:Boolean = false)
      {
         super();
         this._isCurrentApp = param5;
         this._parent = param1;
         this._autoCloseLoading = param4;
         this._loadingView = LoadingManager.getLoading(param2,param1,param3);
         this._loadingView.addEventListener(Event.CLOSE,this.onLoadingCloseHandler);
      }
      
      private function initUrlStream() : void
      {
         this._urlStream = new URLStream();
         this._urlStream.addEventListener(ProgressEvent.PROGRESS,this.onProgressHandler);
         this._urlStream.addEventListener(Event.OPEN,this.onOpenHandler);
         this._urlStream.addEventListener(Event.COMPLETE,this.onCompleteHandler);
         this._urlStream.addEventListener(IOErrorEvent.IO_ERROR,this.onErrorHandler);
      }
      
      public function load(param1:String, param2:Boolean = true) : void
      {
         var _loc3_:SharedObjectCacheObj = null;
         if(param1 == null || param1 == "")
         {
            return;
         }
         this._url = param1;
         if(param2)
         {
            _loc3_ = ShareObjectByteCache.getCacheByteArry(param1);
            if(_loc3_ != null)
            {
               this._loadingView.show();
               this.parseByteArray(_loc3_.nativeObj as ByteArray);
            }
            else
            {
               this.loadFromInternet();
            }
         }
         else
         {
            this.loadFromInternet();
         }
      }
      
      private function loadFromInternet() : void
      {
         if(this._urlStream == null)
         {
            this.initUrlStream();
         }
         this._urlStream.load(new URLRequest(this._url));
         this._isLoading = true;
      }
      
      public function close() : void
      {
         this._isLoading = false;
         this._loadingView.hide();
         try
         {
            if(this._resLoader)
            {
               this._resLoader.close();
            }
            this._urlStream.close();
         }
         catch(e:Error)
         {
         }
         this._loadingView.removeEventListener(Event.COMPLETE,this.complete);
         dispatchEvent(new Event(Event.CLOSE));
      }
      
      public function destroy() : void
      {
         this.close();
         if(this._resLoader)
         {
            this._resLoader.unloadAndStop();
         }
         if(this._urlStream)
         {
            this._urlStream.removeEventListener(Event.OPEN,this.onOpenHandler);
            this._urlStream.removeEventListener(Event.COMPLETE,this.onCompleteHandler);
            this._urlStream.removeEventListener(IOErrorEvent.IO_ERROR,this.onErrorHandler);
            this._urlStream.removeEventListener(ProgressEvent.PROGRESS,this.onProgressHandler);
            this._loadingView.removeEventListener(Event.CLOSE,this.onLoadingCloseHandler);
         }
         if(this._resLoader)
         {
            this._resLoader.contentLoaderInfo.removeEventListener(Event.COMPLETE,this.onParseComplete);
         }
         this._loadingView.destroy();
         this._loadingView = null;
         this._parent = null;
         this._urlStream = null;
         this._resLoader = null;
      }
      
      private function onOpenHandler(param1:Event) : void
      {
         this._loadingView.show();
      }
      
      private function onCompleteHandler(param1:Event) : void
      {
         var _loc2_:ByteArray = new ByteArray();
         this._urlStream.readBytes(_loc2_);
         ShareObjectByteCache.refreshSoCache(this._url,_loc2_);
         this.parseByteArray(_loc2_);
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
      
      public function get loader() : Loader
      {
         return this._resLoader;
      }
      
      private function parseByteArray(param1:ByteArray) : void
      {
         var _loc2_:LoaderContext = null;
         if(this._resLoader == null)
         {
            this._resLoader = new Loader();
            _loc2_ = new LoaderContext();
            this._resLoader.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onParseComplete);
         }
         if(this._loadingView.parent == null)
         {
            this._loadingView.show();
         }
         if(this._isCurrentApp)
         {
            _loc2_.applicationDomain = ApplicationDomain.currentDomain;
         }
         this._resLoader.loadBytes(param1,_loc2_);
      }
      
      private function onParseComplete(param1:Event) : void
      {
         this.content = param1.target.content;
         if(Boolean(this._loadingView) && Object(this._loadingView).hasOwnProperty("runComplete"))
         {
            if(this._loadingView["runComplete"])
            {
               this.complete();
            }
            else
            {
               this._loadingView.addEventListener(Event.COMPLETE,this.complete);
            }
         }
         else
         {
            this.complete();
         }
      }
      
      private function complete(param1:Event = null) : void
      {
         this._loadingView.removeEventListener(Event.COMPLETE,this.complete);
         this._isLoading = false;
         if(this._autoCloseLoading)
         {
            this._loadingView.hide();
         }
         dispatchEvent(new Event(Event.COMPLETE));
      }
   }
}

