package com.gfp.core.info
{
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.info.fight.SkillLevelInfo;
   
   public class RideInfo
   {
      
      public var rideEquipID:uint;
      
      public var rideID:uint;
      
      public var name:String = "";
      
      public var from:String = "";
      
      public var speed:uint;
      
      public var desc:String = "";
      
      private var _skillID:uint;
      
      private var _beSkillID:uint;
      
      private var _unBeSkillID:uint;
      
      public var endTimeInSecond:uint;
      
      public var skillInfo:SkillLevelInfo;
      
      public var beSkillInfo:SkillLevelInfo;
      
      public var unBeSkillInfo:SkillLevelInfo;
      
      public var unqieid:int = -1;
      
      public function RideInfo()
      {
         super();
      }
      
      public function get skillID() : uint
      {
         return this._skillID;
      }
      
      public function set skillID(param1:uint) : void
      {
         this._skillID = param1;
         this.skillInfo = SkillXMLInfo.getLevelInfo(param1,1);
      }
      
      public function get beSkillID() : uint
      {
         return this._beSkillID;
      }
      
      public function set beSkillID(param1:uint) : void
      {
         this._beSkillID = param1;
         if(param1 != 0)
         {
            this.beSkillInfo = SkillXMLInfo.getLevelInfo(param1,1);
         }
      }
      
      public function get unBeSkillID() : uint
      {
         return this._unBeSkillID;
      }
      
      public function set unBeSkillID(param1:uint) : void
      {
         this._unBeSkillID = param1;
         if(param1 != 0)
         {
            this.unBeSkillInfo = SkillXMLInfo.getLevelInfo(param1,1);
         }
      }
   }
}

