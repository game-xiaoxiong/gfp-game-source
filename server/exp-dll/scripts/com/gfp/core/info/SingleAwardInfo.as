package com.gfp.core.info
{
   public class SingleAwardInfo
   {
      
      public var id:uint;
      
      public var dailyID:uint;
      
      public var giveID:uint;
      
      public var costID:uint;
      
      public var costCount:uint;
      
      public var sort:uint;
      
      public var limit:uint;
      
      public var limitTime:String;
      
      public function SingleAwardInfo(param1:XML)
      {
         super();
         this.id = uint(param1.@id);
         this.dailyID = uint(param1.@dailyID);
         this.giveID = uint(param1.@giveID);
         this.costID = uint(param1.@costID);
         this.costCount = uint(param1.@costCount);
         this.sort = uint(param1.@sort);
         this.limit = uint(param1.@limit);
         if("@limitTime" in param1)
         {
            this.limitTime = String(param1.@limitTime);
         }
      }
   }
}

