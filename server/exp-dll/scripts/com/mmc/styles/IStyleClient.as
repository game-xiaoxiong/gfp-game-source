package com.mmc.styles
{
   import com.mmc.core.IDisplayObject;
   import flash.events.IEventDispatcher;
   
   public interface IStyleClient extends IEventDispatcher, IDisplayObject
   {
      
      function get className() : String;
      
      function styleChanged(param1:String = "") : void;
      
      function getStyleSelector() : String;
      
      function setStyleSelector(param1:String, param2:Boolean = true) : void;
      
      function getStyleDeclaration() : CSSStyleDeclaration;
      
      function setStyleDeclaration(param1:CSSStyleDeclaration, param2:Boolean = true) : void;
      
      function getStyle(param1:String) : *;
      
      function setStyle(param1:String, param2:*, param3:Boolean = true) : void;
      
      function clearStyle(param1:String, param2:Boolean = true) : void;
   }
}

