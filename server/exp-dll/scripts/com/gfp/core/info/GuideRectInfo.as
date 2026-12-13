package com.gfp.core.info
{
   public class GuideRectInfo extends RectInfo
   {
      
      public var funName:String;
      
      public var arrowInfo:GuideArrowInfo;
      
      public var keyCode:int;
      
      public var mouseNotThrougth:Boolean;
      
      public function GuideRectInfo()
      {
         super();
      }
      
      public function transfer(param1:RectInfo) : void
      {
         this.bottom = param1.bottom;
         this.left = param1.left;
         this.top = param1.top;
         this.right = param1.right;
         this.height = param1.height;
         this.width = param1.width;
         this.isVeCenter = param1.isVeCenter;
         this.isHoCenter = param1.isHoCenter;
         this.veValue = param1.veValue;
         this.hoValue = param1.hoValue;
      }
   }
}

