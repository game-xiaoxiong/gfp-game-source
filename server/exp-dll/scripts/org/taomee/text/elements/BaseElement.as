package org.taomee.text.elements
{
   import flash.display.Sprite;
   import flash.text.engine.ContentElement;
   import flash.text.engine.ElementFormat;
   
   public class BaseElement extends Sprite implements IElement
   {
      
      protected var _node:XML;
      
      protected var _width:Number;
      
      protected var _height:Number;
      
      protected var _format:ElementFormat;
      
      protected var _data:Object;
      
      public function BaseElement()
      {
         super();
      }
      
      public function apply(param1:XML, param2:ElementFormat, param3:Object = null) : void
      {
         this._node = param1;
         this._format = param2;
         this._data = param3;
      }
      
      public function get element() : ContentElement
      {
         return null;
      }
      
      public function clearChildren() : void
      {
         while(numChildren)
         {
            removeChildAt(0);
         }
      }
   }
}

