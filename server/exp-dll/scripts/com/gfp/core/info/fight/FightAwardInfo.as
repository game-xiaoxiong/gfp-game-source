package com.gfp.core.info.fight
{
   import com.gfp.core.utils.Logger;
   import flash.utils.IDataInput;
   
   public class FightAwardInfo
   {
      
      public var stageType:int;
      
      public var passTime:int;
      
      public var bruiseNum:int;
      
      public var passSkill:int;
      
      public var operateSkill:int;
      
      public var passsScore:int;
      
      public var passExp:int;
      
      public var evaluationScore:int;
      
      public var evaluationExp:int;
      
      public var vipScore:int;
      
      public var vipExp:int;
      
      public var totalExp:int;
      
      public var totalMoney:int;
      
      public var grade:int;
      
      public var gradeTime:uint;
      
      public var gradeHurt:uint;
      
      public var gradeSkill:uint;
      
      public var moneyEva:uint;
      
      public var moneyVip:uint;
      
      public var pointEva:uint;
      
      public var pointVip:uint;
      
      public var point:uint;
      
      public var teamScore:int;
      
      public var teamExp:int;
      
      public var stageId:int;
      
      public function FightAwardInfo(param1:IDataInput)
      {
         super();
         if(param1)
         {
            this.initData(param1);
         }
      }
      
      public function initData(param1:IDataInput) : void
      {
         this.stageType = param1.readUnsignedInt();
         this.passTime = param1.readUnsignedInt();
         this.bruiseNum = param1.readUnsignedInt();
         this.passSkill = param1.readUnsignedInt();
         this.operateSkill = param1.readUnsignedInt();
         this.passSkill += this.operateSkill;
         this.passsScore = param1.readUnsignedInt();
         this.passExp = param1.readUnsignedInt();
         this.evaluationScore = param1.readUnsignedInt();
         this.evaluationExp = param1.readUnsignedInt();
         this.teamScore = param1.readUnsignedInt();
         this.teamExp = param1.readUnsignedInt();
         this.vipScore = param1.readUnsignedInt();
         this.vipExp = param1.readUnsignedInt();
         this.totalExp = param1.readUnsignedInt();
         this.totalMoney = param1.readUnsignedInt();
         this.grade = param1.readUnsignedInt();
         this.point = param1.readUnsignedInt();
         this.gradeTime = param1.readUnsignedInt();
         this.gradeHurt = param1.readUnsignedInt();
         this.gradeSkill = param1.readUnsignedInt();
         this.moneyEva = param1.readUnsignedInt();
         this.moneyVip = param1.readUnsignedInt();
         this.pointEva = param1.readUnsignedInt();
         this.pointVip = param1.readUnsignedInt();
         Logger.info(this,"通关时间 = " + this.passTime);
         Logger.info(this,"受伤次数 = " + this.bruiseNum);
         Logger.info(this,"过关技巧得分 = " + this.passSkill);
         Logger.info(this,"操作技巧得分 = " + this.operateSkill);
         Logger.info(this,"过关经验-百分比 = " + this.passsScore);
         Logger.info(this,"过关经验-经验 = " + this.passExp);
         Logger.info(this,"评价经验-百分比 = " + this.evaluationScore);
         Logger.info(this,"评价经验-经验 = " + this.evaluationExp);
         Logger.info(this,"VIP-百分比 = " + this.vipScore);
         Logger.info(this,"VIP-经验 = " + this.vipExp);
         Logger.info(this,"总经验 = " + this.totalExp);
         Logger.info(this,"总金钱 = " + this.totalMoney);
      }
      
      public function initTestData() : void
      {
         Logger.info(this,"测试代码 请注意修改");
         this.passTime = 5000;
         this.bruiseNum = 66;
         this.passSkill = 6;
         this.operateSkill = 1345;
         this.passExp = 5466;
         this.evaluationExp = 5561;
         this.passsScore = 20;
         this.evaluationScore = 30;
         this.vipScore = 80;
         this.grade = Math.round(5);
         this.teamScore = 20;
         this.teamExp = 974545;
         this.totalExp = 152589;
         this.totalMoney = 1523656;
      }
   }
}

