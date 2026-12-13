package com.gfp.core.ui.loading
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.events.IEventDispatcher;
   
   public interface ILoading extends IEventDispatcher
   {
      
      function setPercent(param1:Number, param2:Number) : void;
      
      function destroy() : void;
      
      function show() : void;
      
      function hide() : void;
      
      function set title(param1:String) : void;
      
      function set text(param1:String) : void;
      
      function set closeEnabled(param1:Boolean) : void;
      
      function get parent() : DisplayObjectContainer;
      
      function get loadingBar() : DisplayObject;
      
      function get key() : String;
   }
}

