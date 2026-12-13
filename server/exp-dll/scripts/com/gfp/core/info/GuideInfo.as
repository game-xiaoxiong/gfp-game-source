package com.gfp.core.info
{
   public class GuideInfo
   {
      
      public var id:int;
      
      public var rect:GuideRectInfo;
      
      public var nextInfo:GuideInfo;
      
      public var quickShow:Boolean;
      
      public var funName:String;
      
      public function GuideInfo()
      {
         super();
         this.rect = new GuideRectInfo();
      }
   }
}

