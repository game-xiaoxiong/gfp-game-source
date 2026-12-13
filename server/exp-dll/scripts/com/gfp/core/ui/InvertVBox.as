package com.gfp.core.ui
{
   import com.mmc.components.VBox;
   import flash.display.DisplayObject;
   import flash.events.Event;
   
   public class InvertVBox extends VBox
   {
      
      public function InvertVBox()
      {
         super();
      }
      
      override protected function drawLayout() : void
      {
         var _loc1_:DisplayObject = null;
         var _loc3_:int = 0;
         _width = 0;
         _height = 0;
         var _loc2_:Number = 0;
         var _loc4_:int = 0;
         while(_loc3_ < numChildren)
         {
            _loc1_ = getChildAt(_loc3_);
            _loc1_.y = _loc2_;
            _loc2_ -= _loc1_.height;
            if(_loc1_.height > 0)
            {
               _loc4_++;
               _loc2_ -= _spacing;
            }
            _height += _loc1_.height;
            _width = Math.max(_width,_loc1_.width);
            _loc3_++;
         }
         _height += _spacing * (_loc4_ - 1);
         dispatchEvent(new Event(Event.RESIZE));
      }
   }
}

