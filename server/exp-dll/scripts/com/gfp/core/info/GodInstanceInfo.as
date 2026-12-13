package com.gfp.core.info
{
   import com.gfp.core.config.xml.RoleXMLInfo;
   import com.gfp.core.info.fight.SkillInfo;
   
   public class GodInstanceInfo
   {
      
      public var nick:String;
      
      public var roleType:int;
      
      public var sate:int;
      
      public var skillArr:Vector.<SkillInfo>;
      
      private var _fixSkillInfo:SkillInfo;
      
      public var level:int;
      
      public var exp:Number;
      
      public var currentAtk:int;
      
      public var currentCrit:int;
      
      public var currentHit:int;
      
      public var power:int;
      
      public var quality:int;
      
      public var atk:int = 79;
      
      public var hp:int = 5000;
      
      public var duration:int = 1000;
      
      public var hatchItemID:int;
      
      public function GodInstanceInfo()
      {
         super();
      }
      
      public function get dps() : Number
      {
         var _loc1_:int = this.atk * 10000 / this.duration;
         return _loc1_ / 10;
      }
      
      public function getFixSkillIndfo() : SkillInfo
      {
         if(this._fixSkillInfo == null)
         {
            this._fixSkillInfo = new SkillInfo();
            this._fixSkillInfo.id = RoleXMLInfo.getSkillID(this.roleType);
            this._fixSkillInfo.lv = 1;
         }
         return this._fixSkillInfo;
      }
   }
}

