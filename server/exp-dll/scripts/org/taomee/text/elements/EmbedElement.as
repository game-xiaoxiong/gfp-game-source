package org.taomee.text.elements
{
   import flash.display.DisplayObject;
   import flash.text.engine.ContentElement;
   import flash.text.engine.ElementFormat;
   import flash.text.engine.GraphicElement;
   import org.taomee.text.utils.HtmlProp;
   
   public class EmbedElement extends BaseElement
   {
      
      private var _src:String;
      
      private var _element:GraphicElement;
      
      public function EmbedElement()
      {
         super();
         graphics.beginFill(13421772);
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
         var _loc4_:DisplayObject = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         super.apply(param1,param2,param3);
         this._element.elementFormat = param2;
         if(_data is Class)
         {
            _loc4_ = new _data() as DisplayObject;
            if(_loc4_)
            {
               if(HtmlProp.hspace in _node)
               {
                  _loc5_ = parseInt(_node.@hspace);
               }
               if(HtmlProp.vspace in _node)
               {
                  _loc6_ = parseInt(_node.@vspace);
               }
               if(HtmlProp.width in _node)
               {
                  _width = parseFloat(_node.@width);
                  this._element.elementWidth = _width + _loc5_ * 2;
                  _loc4_.width = _width;
               }
               else
               {
                  this._element.elementWidth = _loc4_.width + _loc5_ * 2;
               }
               if(HtmlProp.height in _node)
               {
                  _height = parseFloat(_node.@height);
                  this._element.elementHeight = _height + _loc6_ * 2;
                  _loc4_.height = _height;
               }
               else
               {
                  this._element.elementHeight = _loc4_.height + _loc6_ * 2;
               }
               _loc4_.x = _loc5_;
               _loc4_.y = _loc6_;
               graphics.clear();
               addChild(_loc4_);
            }
         }
      }
   }
}

