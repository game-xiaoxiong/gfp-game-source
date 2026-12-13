package com.gfp.core.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   
   public interface IPanel
   {
      
      function get type() : int;
      
      function get sprite() : Sprite;
      
      function show(param1:DisplayObjectContainer = null) : void;
      
      function hide() : void;
      
      function destroy() : void;
   }
}

