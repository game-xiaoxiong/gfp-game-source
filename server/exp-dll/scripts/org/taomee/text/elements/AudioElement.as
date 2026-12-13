package org.taomee.text.elements
{
   import flash.text.engine.ContentElement;
   import flash.text.engine.ElementFormat;
   import flash.text.engine.GraphicElement;
   
   public class AudioElement extends BaseElement
   {
      
      private var _src:String;
      
      private var _element:GraphicElement;
      
      public function AudioElement()
      {
         super();
         graphics.beginFill(65280);
         graphics.drawRect(0,0,15,15);
         graphics.endFill();
         this._element = new GraphicElement(this,width,height);
      }
      
      override public function get element() : ContentElement
      {
         return this._element;
      }
      
      override public function apply(param1:XML, param2:ElementFormat, param3:Object = null) : void
      {
         super.apply(param1,param2,param3);
      }
   }
}

