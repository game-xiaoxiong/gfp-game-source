package com.mmc.components
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   
   public class HBox extends Box
   {
      
      public function HBox()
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
            _loc3_.x = _loc1_;
            _loc1_ += _loc3_.width;
            _loc1_ += _spacing;
            _width += _loc3_.width;
            _height = Math.max(_height,_loc3_.height);
            _loc2_++;
         }
         _width += _spacing * (numChildren - 1);
         dispatchEvent(new Event(Event.RESIZE));
      }
   }
}

