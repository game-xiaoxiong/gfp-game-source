package com.gfp.core.info
{
   import com.gfp.core.config.xml.PlantsXMLInfo;
   import flash.utils.IDataInput;
   
   public class PlantsInfo extends UserInfo
   {
      
      public var fieldID:uint;
      
      public var plantsStatus:uint;
      
      public var stateTime:uint;
      
      public var waterTime:uint;
      
      public var manureID:uint;
      
      public function PlantsInfo()
      {
         super();
      }
      
      public static function setForPlantsInfo(param1:PlantsInfo, param2:IDataInput) : void
      {
         param1.fieldID = param2.readUnsignedInt();
         param1.roleType = param2.readUnsignedInt();
         param1.userID = param2.readUnsignedInt();
         param1.plantsStatus = param2.readUnsignedInt();
         param1.stateTime = param2.readUnsignedInt();
         param1.waterTime = param2.readUnsignedInt();
         param1.pos = PlantsXMLInfo.getPos(param1.fieldID);
         param1.nick = PlantsXMLInfo.getName(param1.roleType);
      }
      
      public static function setForFieldInfo(param1:FieldInfo, param2:PlantsInfo) : void
      {
         param1.fieldID = param2.fieldID;
         param1.plantID = param2.roleType;
         param1.uniqueID = param2.userID;
      }
   }
}

