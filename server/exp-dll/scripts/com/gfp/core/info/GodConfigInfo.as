package com.gfp.core.info
{
   import com.gfp.core.info.dailyActivity.CostInfo;
   
   public class GodConfigInfo
   {
      
      public var id:int;
      
      public var name:String;
      
      public var classID:int;
      
      public var needGodID:int;
      
      public var costInfos:Vector.<CostInfo>;
      
      public var skills:Vector.<int>;
      
      public var baseAttack:int;
      
      public var baseCrit:int;
      
      public var baseHit:int;
      
      public var stepAttack:int;
      
      public var stepCrit:int;
      
      public var stepHit:int;
      
      public var skillGene:int;
      
      public var attack:int;
      
      public var crit:int;
      
      public var hit:int;
      
      public var power:int;
      
      public function GodConfigInfo(param1:XML)
      {
         var _loc3_:XML = null;
         var _loc4_:XMLList = null;
         var _loc5_:CostInfo = null;
         super();
         this.id = int(param1.@ID);
         this.name = String(param1.@Name);
         this.classID = int(param1.@classId);
         this.needGodID = int(param1.@PreID);
         this.baseAttack = int(param1.@BaseAttack);
         this.baseCrit = int(param1.@BaseCrit);
         this.baseHit = int(param1.@BaseHit);
         this.stepAttack = int(param1.@StepAttack);
         this.stepCrit = int(param1.@StepCrit);
         this.stepHit = int(param1.@StepHit);
         this.skillGene = int(param1.@Skillgene) == 0 ? 100 : int(param1.@Skillgene);
         this.attack = this.baseAttack + 109 * this.stepAttack;
         this.crit = this.baseCrit + 109 * this.stepCrit;
         this.hit = this.baseHit + 109 * this.stepHit;
         this.power = int((this.attack + int(this.crit / 4) + int(this.hit / 20)) * this.skillGene / 100);
         var _loc2_:XMLList = param1.elements("Skill");
         this.skills = new Vector.<int>();
         for each(_loc3_ in _loc2_)
         {
            this.skills.push(int(_loc3_.@ID));
         }
         _loc4_ = param1.descendants("Cost");
         this.costInfos = new Vector.<CostInfo>();
         for each(_loc3_ in _loc4_)
         {
            _loc5_ = new CostInfo();
            _loc5_.type = int(_loc3_.@give_type);
            _loc5_.id = int(_loc3_.@give_id);
            _loc5_.count = int(_loc3_.@count);
            _loc5_.name = String(_loc3_.@Name);
            _loc5_.roleType = int(_loc3_.@role_type);
            this.costInfos.push(_loc5_);
         }
      }
   }
}

