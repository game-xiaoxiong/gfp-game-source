package com.gfp.core.utils
{
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import flash.net.URLLoader;
   import flash.net.URLLoaderDataFormat;
   import flash.net.URLRequest;
   
   public class XmlLoaderHelper
   {
      
      private var callBack:Function;
      
      private var loader:URLLoader;
      
      public function XmlLoaderHelper()
      {
         super();
      }
      
      public function load(param1:String, param2:Function) : void
      {
         this.callBack = param2;
         this.loader = new URLLoader();
         this.loader.dataFormat = URLLoaderDataFormat.TEXT;
         this.loader.addEventListener(IOErrorEvent.IO_ERROR,this.onIoError);
         this.loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onIoError);
         this.loader.addEventListener(Event.COMPLETE,this.onUrlLoaderComplete);
         this.loader.load(new URLRequest(param1));
      }
      
      private function onIoError(param1:IOErrorEvent) : void
      {
         this.clearLoader();
      }
      
      private function onUrlLoaderComplete(param1:Event) : void
      {
         var _loc2_:XML = XML(this.loader.data);
         if(this.callBack != null)
         {
            this.callBack(_loc2_);
         }
         this.clearLoader();
      }
      
      private function clearLoader() : void
      {
         this.loader.removeEventListener(IOErrorEvent.IO_ERROR,this.onIoError);
         this.loader.removeEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onIoError);
         this.loader.removeEventListener(Event.COMPLETE,this.onUrlLoaderComplete);
         this.loader = null;
      }
   }
}

