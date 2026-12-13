package org.taomee.module
{
   import flash.events.IEventDispatcher;
   
   public interface IModule extends IEventDispatcher
   {
      
      function setup() : void;
      
      function init(param1:Object = null) : void;
      
      function show() : void;
      
      function hide() : void;
      
      function destroy() : void;
   }
}

