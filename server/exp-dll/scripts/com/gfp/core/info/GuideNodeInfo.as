package com.gfp.core.info
{
   public class GuideNodeInfo
   {
      
      public var id:int;
      
      public var nodes:Vector.<GuideInfo>;
      
      public var funName:String;
      
      public function GuideNodeInfo()
      {
         super();
         this.nodes = new Vector.<GuideInfo>();
      }
      
      public function getInfoById(param1:int) : GuideInfo
      {
         var _loc2_:GuideInfo = null;
         if(this.nodes)
         {
            for each(_loc2_ in this.nodes)
            {
               if(_loc2_.id == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
   }
}

