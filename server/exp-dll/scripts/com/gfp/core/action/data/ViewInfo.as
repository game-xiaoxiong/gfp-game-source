package com.gfp.core.action.data
{
   public class ViewInfo
   {
      
      public var viewID:uint;
      
      public var viewRepeat:uint;
      
      public var viewDuration:uint;
      
      public var scaleX:int;
      
      public function ViewInfo()
      {
         super();
      }
      
      public function clone() : ViewInfo
      {
         var _loc1_:ViewInfo = new ViewInfo();
         _loc1_.viewID = this.viewID;
         _loc1_.viewDuration = this.viewDuration;
         _loc1_.viewRepeat = this.viewRepeat;
         _loc1_.scaleX = this.scaleX;
         return _loc1_;
      }
   }
}

