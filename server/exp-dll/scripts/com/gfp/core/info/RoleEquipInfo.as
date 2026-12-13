package com.gfp.core.info
{
   public class RoleEquipInfo
   {
      
      public var roleType:uint;
      
      public var equips:XMLList;
      
      public function RoleEquipInfo(param1:XML)
      {
         super();
         this.roleType = uint(param1.@roleType);
         this.equips = param1.elements("items");
      }
   }
}

