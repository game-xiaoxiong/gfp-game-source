package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class OnHookInfo
   {
      
      public var leftCoins:uint;
      
      public var leftHuntPoint:uint;
      
      public var actorStartTime:uint;
      
      public var hookSummonType:uint;
      
      public var hookSummonUniqId:uint;
      
      public var summonStartTime:uint;
      
      public function OnHookInfo(param1:IDataInput)
      {
         super();
         if(param1)
         {
            this.leftCoins = param1.readUnsignedInt();
            this.leftHuntPoint = param1.readUnsignedInt();
            this.actorStartTime = param1.readUnsignedInt();
            this.hookSummonType = param1.readUnsignedInt();
            this.hookSummonUniqId = param1.readUnsignedInt();
            this.summonStartTime = param1.readUnsignedInt();
         }
      }
   }
}

