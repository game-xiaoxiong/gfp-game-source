package com.gfp.core.info
{
   import com.gfp.core.manager.UIManager;
   import flash.display.DisplayObject;
   import flash.text.engine.ContentElement;
   import flash.text.engine.ElementFormat;
   import flash.text.engine.GraphicElement;
   import org.taomee.text.elements.BaseElement;
   
   public class EmotionElement extends BaseElement
   {
      
      private var _element:GraphicElement;
      
      public function EmotionElement()
      {
         super();
         this._element = new GraphicElement(this,36,30);
      }
      
      override public function get element() : ContentElement
      {
         return this._element;
      }
      
      override public function apply(param1:XML, param2:ElementFormat, param3:Object = null) : void
      {
         var _loc5_:DisplayObject = null;
         super.apply(param1,param2,param3);
         this._element.elementFormat = param2;
         var _loc4_:uint = uint(param1.toString());
         if(_loc4_ >= 0)
         {
            _loc5_ = UIManager.getMovieClip("e" + _loc4_);
            if(_loc5_)
            {
               addChild(_loc5_);
            }
         }
      }
   }
}

