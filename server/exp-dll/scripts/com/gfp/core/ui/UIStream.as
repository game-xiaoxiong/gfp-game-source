package com.gfp.core.ui
{
   import com.gfp.core.manager.LoadingManager;
   import com.gfp.core.ui.loading.ILoading;
   import com.gfp.core.utils.Logger;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.events.ProgressEvent;
   import flash.net.URLRequest;
   import flash.net.URLStream;
   
   public class UIStream extends EventDispatcher
   {
      
      private var _loadingView:ILoading;
      
      private var _autoCloseLoading:Boolean;
      
      private var _parent:DisplayObjectContainer;
      
      private var _url:String;
      
      private var _stream:URLStream;
      
      public function UIStream(param1:DisplayObjectContainer = null, param2:int = -1, param3:String = "", param4:Boolean = true)
      {
         super();
         this._parent = param1;
         this._autoCloseLoading = param4;
         this._stream = new URLStream();
         this._stream.addEventListener(Event.OPEN,this.onOpenHandler);
         this._stream.addEventListener(Event.COMPLETE,this.onCompleteHandler);
         this._stream.addEventListener(IOErrorEvent.IO_ERROR,this.onErrorHandler);
         this._stream.addEventListener(ProgressEvent.PROGRESS,this.onProgressHandler);
         this._loadingView = LoadingManager.getLoading(param2,param1,param3);
         this._loadingView.addEventListener(Event.CLOSE,this.onLoadingCloseHandler);
      }
      
      public function get loading() : ILoading
      {
         return this._loadingView;
      }
      
      public function get stream() : URLStream
      {
         return this._stream;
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
      
      public function load(param1:String) : void
      {
         this._url = param1;
         this._stream.load(new URLRequest(this._url));
         this._loadingView.show();
      }
      
      public function close() : void
      {
         this._loadingView.hide();
         if(this._stream.connected)
         {
            this._stream.close();
         }
         dispatchEvent(new Event(Event.CLOSE));
      }
      
      public function destroy() : void
      {
         this.close();
         this._stream.removeEventListener(Event.OPEN,this.onOpenHandler);
         this._stream.removeEventListener(Event.COMPLETE,this.onCompleteHandler);
         this._stream.removeEventListener(IOErrorEvent.IO_ERROR,this.onErrorHandler);
         this._stream.removeEventListener(ProgressEvent.PROGRESS,this.onProgressHandler);
         this._loadingView.removeEventListener(Event.CLOSE,this.onLoadingCloseHandler);
         this._loadingView.destroy();
         this._loadingView = null;
         this._parent = null;
         this._stream = null;
      }
      
      private function onOpenHandler(param1:Event) : void
      {
         dispatchEvent(param1);
      }
      
      private function onCompleteHandler(param1:Event) : void
      {
         if(this._autoCloseLoading)
         {
            this._loadingView.hide();
         }
         dispatchEvent(param1);
      }
      
      private function onErrorHandler(param1:IOErrorEvent) : void
      {
         Logger.error(this,"加载出错！" + this._url);
         dispatchEvent(param1);
      }
      
      private function onProgressHandler(param1:ProgressEvent) : void
      {
         this._loadingView.setPercent(param1.bytesLoaded,param1.bytesTotal);
      }
      
      private function onLoadingCloseHandler(param1:Event) : void
      {
         this.close();
      }
   }
}

