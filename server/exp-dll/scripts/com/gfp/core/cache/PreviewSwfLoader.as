package com.gfp.core.cache
{
   import com.gfp.core.config.ClientConfig;
   import flash.display.Loader;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.net.URLRequest;
   
   public class PreviewSwfLoader extends EventDispatcher
   {
      
      private var _info:PreviewSwfLoaderInfo;
      
      private var _loader:Loader;
      
      private var _isLoading:Boolean;
      
      public function PreviewSwfLoader()
      {
         super();
         this._loader = new Loader();
         this._loader.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onComplete);
         this._loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,this.onError);
      }
      
      public function get info() : PreviewSwfLoaderInfo
      {
         return this._info;
      }
      
      public function get isLoading() : Boolean
      {
         return this._isLoading;
      }
      
      public function set isLoading(param1:Boolean) : void
      {
         this._isLoading = param1;
      }
      
      public function get loader() : Loader
      {
         return this._loader;
      }
      
      public function load(param1:PreviewSwfLoaderInfo) : void
      {
         this._info = param1;
         this._isLoading = true;
         this._loader.load(new URLRequest(ClientConfig.getItemPrev(this._info.resID)));
      }
      
      public function unload() : void
      {
         this._loader.unload();
      }
      
      public function close() : void
      {
         if(!this._isLoading)
         {
            return;
         }
         this._isLoading = false;
         try
         {
            this._loader.close();
         }
         catch(e:Error)
         {
         }
      }
      
      public function destroy() : void
      {
         this.close();
         this.unload();
         this._info = null;
         this._loader.contentLoaderInfo.removeEventListener(Event.COMPLETE,this.onComplete);
         this._loader.contentLoaderInfo.removeEventListener(IOErrorEvent.IO_ERROR,this.onError);
         this._loader = null;
      }
      
      private function onComplete(param1:Event) : void
      {
         dispatchEvent(param1);
      }
      
      private function onError(param1:IOErrorEvent) : void
      {
         dispatchEvent(param1);
         this._isLoading = false;
      }
   }
}

