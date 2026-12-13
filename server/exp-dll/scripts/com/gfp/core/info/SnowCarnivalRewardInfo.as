package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class SnowCarnivalRewardInfo
   {
      
      public var uniqueId:uint;
      
      public var userId:uint;
      
      public var roleTime:uint;
      
      public var rewardId:uint;
      
      public var rewardTime:uint;
      
      public var rewardFlag:uint;
      
      public function SnowCarnivalRewardInfo(param1:IDataInput)
      {
         super();
         this.uniqueId = param1.readUnsignedInt();
         this.userId = param1.readUnsignedInt();
         this.roleTime = param1.readUnsignedInt();
         this.rewardId = param1.readUnsignedInt();
         this.rewardTime = param1.readUnsignedInt();
         this.rewardFlag = param1.readUnsignedInt();
      }
   }
}

