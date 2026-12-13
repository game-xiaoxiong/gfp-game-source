package com.gfp.core.model
{
   import com.gfp.core.config.xml.RoleXMLInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.utils.SpriteType;
   
   public class SolidModel extends UserModel
   {
      
      public function SolidModel(param1:UserInfo)
      {
         super(param1);
         _spriteType = SpriteType.SOLID;
         _info.lv = RoleXMLInfo.getLv(_info.roleType);
      }
      
      override protected function initial() : void
      {
         super.initial();
         _nickLvShow = false;
         upDateNickText();
      }
   }
}

