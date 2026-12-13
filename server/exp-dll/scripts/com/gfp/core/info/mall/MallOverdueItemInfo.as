package com.gfp.core.info.mall
{
   public class MallOverdueItemInfo
   {
      
      public var productInfo:MallProductInfo;
      
      public var strLv:uint;
      
      public function MallOverdueItemInfo(param1:MallProductInfo, param2:uint)
      {
         super();
         this.productInfo = param1;
         this.strLv = param2;
      }
   }
}

