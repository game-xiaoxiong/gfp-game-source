package com.gfp.core.utils
{
   import com.gfp.core.config.xml.GloryXMLInfo;
   import com.gfp.core.info.TitleXmlInfo;
   import com.gfp.core.info.UserInfo;
   
   public class UserAttributeUtil
   {
      
      public function UserAttributeUtil()
      {
         super();
      }
      
      public static function getStrength(param1:UserInfo) : int
      {
         return param1.strength;
      }
      
      public static function getAgility(param1:UserInfo) : int
      {
         return param1.agility;
      }
      
      public static function getPhysique(param1:UserInfo) : int
      {
         return param1.bodyQuality;
      }
      
      public static function getPower(param1:UserInfo) : int
      {
         return param1.stamina;
      }
      
      public static function getAtk(param1:UserInfo) : int
      {
         return param1.atk;
      }
      
      public static function getDef(param1:UserInfo) : int
      {
         return param1.defRate;
      }
      
      public static function getHit(param1:UserInfo) : int
      {
         return param1.hitRate;
      }
      
      public static function getDodge(param1:UserInfo) : int
      {
         return param1.dodgeRate;
      }
      
      public static function getSuperAtk(param1:UserInfo) : int
      {
         return param1.critRate;
      }
      
      private static function getTitleInfoByUserInfo(param1:UserInfo) : TitleXmlInfo
      {
         var _loc2_:TitleXmlInfo = GloryXMLInfo.getTitleDetail(param1.titleID);
         if(_loc2_ == null)
         {
            _loc2_ = new TitleXmlInfo();
         }
         return _loc2_;
      }
   }
}

