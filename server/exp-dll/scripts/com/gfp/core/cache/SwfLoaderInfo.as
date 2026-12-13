package com.gfp.core.cache
{
   public class SwfLoaderInfo
   {
      
      public var name:String = "";
      
      public var url:String;
      
      private var _event:Function;
      
      public var error:Function;
      
      public function SwfLoaderInfo()
      {
         super();
      }
      
      public function get event() : Function
      {
         return this._event;
      }
      
      public function set event(param1:Function) : void
      {
         this._event = param1;
      }
   }
}

