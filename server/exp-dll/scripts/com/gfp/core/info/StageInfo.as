package com.gfp.core.info
{
   import com.gfp.core.config.xml.TollgateXMLInfo;
   
   public class StageInfo
   {
      
      public var stageID:uint;
      
      public var stageName:String;
      
      public var stageLevel:String;
      
      public var stageMonster:String;
      
      public var stageDesc:String;
      
      public var stageStar:uint;
      
      public var userLv:uint;
      
      public var minDifficultStep:uint;
      
      public var maxDifficultStep:uint;
      
      public var isTeamOnly:Boolean;
      
      public var isSingleOnly:Boolean;
      
      public var isIgnoreOtherDifficult:Boolean;
      
      public var isStepDifficult:Boolean;
      
      public var isSpecial:Boolean;
      
      public function StageInfo()
      {
         super();
      }
      
      public function initInfoForStageId(param1:int) : void
      {
         this.stageID = param1;
         if(TollgateXMLInfo.isTurnBackTollgate(this.stageID))
         {
            this.stageLevel = "转生后" + TollgateXMLInfo.getMinLv(this.stageID) + "-" + TollgateXMLInfo.getMaxLv(this.stageID) + "级";
         }
         else
         {
            this.stageLevel = TollgateXMLInfo.getMinLv(this.stageID) + "-" + TollgateXMLInfo.getMaxLv(this.stageID) + "级";
         }
         this.stageName = TollgateXMLInfo.getName(this.stageID);
         this.stageMonster = TollgateXMLInfo.getMonsters(this.stageID);
         this.stageDesc = TollgateXMLInfo.getDesc(this.stageID);
         this.stageStar = TollgateXMLInfo.getStar(this.stageID);
         this.userLv = TollgateXMLInfo.getUserLv(this.stageID);
         this.minDifficultStep = TollgateXMLInfo.getMinDifficultStep(this.stageID);
         this.maxDifficultStep = TollgateXMLInfo.getMaxDifficultStep(this.stageID);
         this.isTeamOnly = TollgateXMLInfo.isTeamOnly(this.stageID);
         this.isSingleOnly = TollgateXMLInfo.isSingleOnly(this.stageID);
         this.isIgnoreOtherDifficult = TollgateXMLInfo.isIgnoreOtherDifficult(this.stageID);
         this.isStepDifficult = TollgateXMLInfo.isStepDiff(this.stageID);
         this.isSpecial = TollgateXMLInfo.isSpecialTollgate(this.stageID);
      }
      
      public function isDifVisible(param1:uint) : Boolean
      {
         return TollgateXMLInfo.isDiffVisible(this.stageID,param1);
      }
      
      public function isDiffAvailable(param1:uint) : Boolean
      {
         return TollgateXMLInfo.isDiffAvailable(this.stageID,param1);
      }
   }
}

