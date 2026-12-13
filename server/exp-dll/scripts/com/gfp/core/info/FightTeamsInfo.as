package com.gfp.core.info
{
   import com.gfp.core.manager.FightTeamsManager;
   import com.gfp.core.utils.TimeUtil;
   import flash.utils.IDataInput;
   
   public class FightTeamsInfo
   {
      
      public var teamId:uint;
      
      public var teamName:String;
      
      public var teamMasterId:uint;
      
      public var teamMasterName:String;
      
      public var teamLv:uint;
      
      public var teamExp:uint;
      
      public var teamNums:uint;
      
      public var teamIntegral:uint;
      
      public var teamMasterCreateTime:uint;
      
      public var recommendValue:uint;
      
      public var recommendEndSeconds:uint;
      
      public var iconType:uint;
      
      public var isApplyFull:Boolean;
      
      public var joinType:uint;
      
      public var index:uint;
      
      public function FightTeamsInfo(param1:IDataInput)
      {
         super();
         if(param1)
         {
            this.teamId = param1.readUnsignedInt();
            this.teamName = param1.readUTFBytes(16);
            this.teamMasterId = param1.readUnsignedInt();
            this.teamMasterCreateTime = param1.readUnsignedInt();
            this.teamMasterName = param1.readUTFBytes(16);
            this.teamExp = param1.readUnsignedInt();
            this.teamLv = FightTeamsManager.instance.caculateLv(this.teamExp);
            this.teamNums = param1.readUnsignedInt();
            this.teamIntegral = param1.readUnsignedInt();
            this.recommendValue = param1.readUnsignedInt();
            this.recommendEndSeconds = param1.readUnsignedInt();
            if(this.recommendValue > 0 && this.recommendEndSeconds < TimeUtil.getServerSecond())
            {
               this.recommendValue = 0;
               this.recommendEndSeconds = 0;
            }
            this.isApplyFull = param1.readUnsignedInt() > 0;
            this.iconType = param1.readUnsignedInt();
            this.joinType = param1.readUnsignedInt();
         }
      }
   }
}

