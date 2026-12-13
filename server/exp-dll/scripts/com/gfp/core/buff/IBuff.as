package com.gfp.core.buff
{
   import com.gfp.core.model.IActionSprite;
   
   public interface IBuff
   {
      
      function get id() : uint;
      
      function get info() : BuffInfo;
      
      function get isNet() : Boolean;
      
      function set isNet(param1:Boolean) : void;
      
      function execute(param1:IActionSprite) : void;
      
      function setInterval(param1:int) : Boolean;
      
      function hide() : void;
      
      function show() : void;
      
      function destroy() : void;
   }
}

