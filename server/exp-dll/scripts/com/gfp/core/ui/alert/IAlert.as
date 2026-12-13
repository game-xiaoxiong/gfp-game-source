package com.gfp.core.ui.alert
{
   import com.gfp.core.manager.alert.AlertInfo;
   import flash.display.Sprite;
   import flash.events.IEventDispatcher;
   
   public interface IAlert extends IEventDispatcher
   {
      
      function get info() : AlertInfo;
      
      function get content() : Sprite;
      
      function show() : void;
      
      function hide() : void;
      
      function destroy() : void;
   }
}

