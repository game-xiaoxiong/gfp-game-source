package org.taomee.text.elements
{
   import flash.display.DisplayObject;
   import flash.display.Loader;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.net.URLRequest;
   import flash.text.engine.ContentElement;
   import flash.text.engine.ElementFormat;
   import flash.text.engine.GraphicElement;
   import org.taomee.text.utils.HtmlProp;
   
   public class ImgElement extends BaseElement
   {
      
      private var _imageLoading:Class = ImgElement__imageLoading;
      
      private var _imageError:Class = ImgElement__imageError;
      
      private var _src:String;
      
      private var _loader:Loader;
      
      private var _element:GraphicElement;
      
      public function ImgElement()
      {
         super();
         var _loc1_:DisplayObject = new this._imageLoading() as DisplayObject;
         addChild(_loc1_);
         this._element = new GraphicElement(this,_loc1_.width,_loc1_.height);
      }
      
      override public function get element() : ContentElement
      {
         return this._element;
      }
      
      override public function apply(param1:XML, param2:ElementFormat, param3:Object = null) : void
      {
         super.apply(param1,param2,param3);
         this._element.elementFormat = param2;
         if(HtmlProp.src in _node)
         {
            this._src = String(_node.@src);
            if(HtmlProp.width in _node)
            {
               this._element.elementWidth = parseFloat(_node.@width);
            }
            if(HtmlProp.height in _node)
            {
               this._element.elementHeight = parseFloat(_node.@height);
            }
            this._loader = new Loader();
            this._loader.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onComplete,false,0,true);
            this._loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,this.onIoError,false,0,true);
            this._loader.load(new URLRequest(this._src));
         }
      }
      
      private function onComplete(param1:Event) : void
      {
         var _loc2_:DisplayObject = this._loader.content;
         _loc2_.width = this._element.elementWidth;
         _loc2_.height = this._element.elementHeight;
         clearChildren();
         addChild(_loc2_);
         dispatchEvent(new Event(Event.CHANGE));
         this._loader.unload();
      }
      
      private function onIoError(param1:IOErrorEvent) : void
      {
         clearChildren();
         var _loc2_:DisplayObject = new this._imageError() as DisplayObject;
         this._element.elementWidth = Math.max(_loc2_.width,_width);
         this._element.elementHeight = Math.max(_loc2_.height,_height);
         addChild(_loc2_);
         dispatchEvent(new Event(Event.CHANGE));
      }
   }
}

