package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class SideRankInfo extends RankInfo
   {
      
      public var side:int;
      
      public function SideRankInfo(param1:IDataInput = null)
      {
         super(param1);
         if(param1)
         {
            this.side = param1.readInt();
         }
      }
   }
}

