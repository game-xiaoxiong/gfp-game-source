package com.gfp.core.net
{
   import com.gfp.core.events.XMLEvent;
   import com.gfp.core.utils.Logger;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.events.ProgressEvent;
   import flash.events.SecurityErrorEvent;
   import flash.net.URLRequest;
   import flash.net.URLStream;
   import flash.utils.ByteArray;
   
   public class XMLLoader extends EventDispatcher
   {
      
      private var _loader:URLStream;
      
      private var _isCompress:Boolean;
      
      public function XMLLoader()
      {
         super();
         this._loader = new URLStream();
         this._loader.addEventListener(Event.COMPLETE,this.onComplete);
         this._loader.addEventListener(Event.OPEN,this.onOpen);
         this._loader.addEventListener(ProgressEvent.PROGRESS,this.onProgress);
         this._loader.addEventListener(IOErrorEvent.IO_ERROR,this.onIoError);
         this._loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onSecurityError);
      }
      
      public function get connected() : Boolean
      {
         return this._loader.connected;
      }
      
      public function load(param1:String, param2:Boolean = false) : void
      {
         this._loader.load(new URLRequest(param1));
         this._isCompress = param2;
      }
      
      public function close() : void
      {
         if(this._loader.connected)
         {
            this._loader.close();
         }
      }
      
      public function destroy() : void
      {
         this.close();
         this._loader.removeEventListener(Event.COMPLETE,this.onComplete);
         this._loader.removeEventListener(Event.OPEN,this.onOpen);
         this._loader.removeEventListener(ProgressEvent.PROGRESS,this.onProgress);
         this._loader.removeEventListener(IOErrorEvent.IO_ERROR,this.onIoError);
         this._loader.removeEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onSecurityError);
         this._loader = null;
      }
      
      private function onOpen(param1:Event) : void
      {
         dispatchEvent(param1);
      }
      
      private function onComplete(param1:Event) : void
      {
         var _loc2_:ByteArray = new ByteArray();
         this._loader.readBytes(_loc2_);
         if(this._isCompress)
         {
            _loc2_.uncompress();
         }
         if(_loc2_.bytesAvailable > 0)
         {
            dispatchEvent(new XMLEvent(XMLEvent.COMPLETE,XML(_loc2_.readUTFBytes(_loc2_.bytesAvailable))));
         }
      }
      
      private function onProgress(param1:ProgressEvent) : void
      {
         dispatchEvent(param1);
      }
      
      private function onIoError(param1:IOErrorEvent) : void
      {
         dispatchEvent(param1);
         Logger.error(this,param1.text);
      }
      
      private function onSecurityError(param1:SecurityErrorEvent) : void
      {
         dispatchEvent(param1);
         throw new SecurityError(param1.text);
      }
   }
}

