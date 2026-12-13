package org.taomee.text.elements
{
   import flash.events.IEventDispatcher;
   import flash.text.engine.ContentElement;
   import flash.text.engine.ElementFormat;
   
   public interface IElement extends IEventDispatcher
   {
      
      function apply(param1:XML, param2:ElementFormat, param3:Object = null) : void;
      
      function get element() : ContentElement;
   }
}

