package com.mmc.components
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   
   public class VBox extends Box
   {
      
      public function VBox()
      {
         super();
      }
      
      override public function draw() : void
      {
         super.draw();
         this.drawLayout();
      }
      
      protected function drawLayout() : void
      {
         var _loc3_:DisplayObject = null;
         _width = 0;
         _height = 0;
         var _loc1_:Number = 0;
         var _loc2_:int = 0;
         while(_loc2_ < numChildren)
         {
            _loc3_ = getChildAt(_loc2_);
            _loc3_.y = _loc1_;
            _loc1_ += _loc3_.height;
            _loc1_ += _spacing;
            _height += _loc3_.height;
            _width = Math.max(_width,_loc3_.width);
            _loc2_++;
         }
         _height += _spacing * (numChildren - 1);
         dispatchEvent(new Event(Event.RESIZE));
      }
   }
}

