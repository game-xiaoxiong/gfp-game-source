package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class SkillUpgradeInfo
   {
      
      public var skillID:uint;
      
      public var skillLv:uint;
      
      public var coins:uint;
      
      public var leftPoint:uint;
      
      public var deleteItemID:int;
      
      public var deleteItemCount:int;
      
      public function SkillUpgradeInfo(param1:IDataInput)
      {
         super();
         if(param1)
         {
            this.skillID = param1.readUnsignedInt();
            this.skillLv = param1.readUnsignedInt();
            this.leftPoint = param1.readUnsignedInt();
            this.coins = param1.readUnsignedInt();
            this.deleteItemID = param1.readUnsignedInt();
            this.deleteItemCount = param1.readUnsignedInt();
         }
      }
   }
}

