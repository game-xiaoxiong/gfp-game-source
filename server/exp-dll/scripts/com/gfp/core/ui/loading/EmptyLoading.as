package com.gfp.core.ui.loading
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.events.EventDispatcher;
   
   public class EmptyLoading extends EventDispatcher implements ILoading
   {
      
      public function EmptyLoading()
      {
         super();
      }
      
      public function setPercent(param1:Number, param2:Number) : void
      {
      }
      
      public function destroy() : void
      {
      }
      
      public function show() : void
      {
      }
      
      public function hide() : void
      {
      }
      
      public function set title(param1:String) : void
      {
      }
      
      public function set text(param1:String) : void
      {
      }
      
      public function set closeEnabled(param1:Boolean) : void
      {
      }
      
      public function get parent() : DisplayObjectContainer
      {
         return null;
      }
      
      public function get loadingBar() : DisplayObject
      {
         return null;
      }
      
      public function get key() : String
      {
         return "";
      }
   }
}

