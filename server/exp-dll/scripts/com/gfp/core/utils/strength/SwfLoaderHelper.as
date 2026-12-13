package com.gfp.core.utils.strength
{
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.ProgressEvent;
   import flash.net.URLRequest;
   import flash.system.LoaderContext;
   
   public class SwfLoaderHelper
   {
      
      public var path:String;
      
      public var callBack:Function;
      
      public var data:Object;
      
      public function SwfLoaderHelper()
      {
         super();
      }
      
      public function loadFile(param1:String, param2:Function, param3:Object = null) : void
      {
         this.path = param1;
         this.callBack = param2;
         this.data = param3;
         var _loc4_:Loader = new Loader();
         _loc4_.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onLoaderCompleteHandler);
         _loc4_.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,this.onLoaderIoErrorHandler);
         _loc4_.contentLoaderInfo.addEventListener(ProgressEvent.PROGRESS,this.onLoaderProgressHandler);
         var _loc5_:LoaderContext = new LoaderContext();
         _loc5_.allowCodeImport = true;
         _loc4_.load(new URLRequest(param1),_loc5_);
      }
      
      private function clearLoaderEvent(param1:Loader) : void
      {
         param1.contentLoaderInfo.removeEventListener(Event.COMPLETE,this.onLoaderCompleteHandler);
         param1.contentLoaderInfo.removeEventListener(IOErrorEvent.IO_ERROR,this.onLoaderIoErrorHandler);
         param1.contentLoaderInfo.removeEventListener(ProgressEvent.PROGRESS,this.onLoaderProgressHandler);
      }
      
      private function onLoaderCompleteHandler(param1:Event) : void
      {
         var _loc2_:Loader = (param1.currentTarget as LoaderInfo).loader;
         this.clearLoaderEvent(_loc2_);
         if(this.data)
         {
            this.callBack(_loc2_,this.data);
         }
         else
         {
            this.callBack(_loc2_);
         }
         _loc2_.unloadAndStop();
      }
      
      private function onLoaderIoErrorHandler(param1:IOErrorEvent) : void
      {
         var _loc2_:Loader = (param1.currentTarget as LoaderInfo).loader;
         this.clearLoaderEvent(_loc2_);
      }
      
      private function onLoaderProgressHandler(param1:ProgressEvent) : void
      {
      }
   }
}

