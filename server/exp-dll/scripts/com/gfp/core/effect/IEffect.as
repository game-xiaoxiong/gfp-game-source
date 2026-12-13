package com.gfp.core.effect
{
   import com.gfp.core.model.IActionSprite;
   import flash.events.IEventDispatcher;
   
   public interface IEffect extends IEventDispatcher
   {
      
      function start() : void;
      
      function stop() : void;
      
      function destroy() : void;
      
      function get name() : String;
      
      function set params(param1:Object) : void;
      
      function get target() : IActionSprite;
      
      function set target(param1:IActionSprite) : void;
      
      function set delay(param1:int) : void;
      
      function get delay() : int;
      
      function set duration(param1:int) : void;
      
      function get duration() : int;
   }
}

