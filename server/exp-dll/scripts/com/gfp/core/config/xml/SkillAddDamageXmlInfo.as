package com.gfp.core.config.xml
{
   import com.gfp.core.info.fight.SkillAddDamageLevelInfo;
   import org.taomee.ds.HashMap;
   
   public class SkillAddDamageXmlInfo
   {
      
      private static var _arr:Array;
      
      private static var xmlClass1:Class = SkillAddDamageXmlInfo_xmlClass1;
      
      private static var xmlClass2:Class = SkillAddDamageXmlInfo_xmlClass2;
      
      private static var xmlClass3:Class = SkillAddDamageXmlInfo_xmlClass3;
      
      private static var xmlClass4:Class = SkillAddDamageXmlInfo_xmlClass4;
      
      setup();
      
      public function SkillAddDamageXmlInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         _arr = new Array();
         parseXML(xmlClass1);
         parseXML(xmlClass2);
         parseXML(xmlClass3);
         parseXML(xmlClass4);
      }
      
      private static function parseXML(param1:Class) : void
      {
         var _loc5_:XML = null;
         var _loc6_:SkillAddDamageLevelInfo = null;
         var _loc2_:XML = XML(new param1());
         var _loc3_:HashMap = new HashMap();
         var _loc4_:XMLList = _loc2_.elements("level");
         for each(_loc5_ in _loc4_)
         {
            _loc6_ = new SkillAddDamageLevelInfo(_loc5_);
            _loc3_.add(uint(_loc5_.@lv),_loc6_);
         }
         _arr.push(_loc3_);
      }
      
      public static function getAddDamage(param1:uint, param2:uint, param3:uint, param4:uint, param5:uint) : int
      {
         var _loc7_:SkillAddDamageLevelInfo = null;
         var _loc6_:HashMap = _arr[param1 - 1];
         if(_loc6_)
         {
            _loc7_ = _loc6_.getValue(param3 + param4 * (param5 - 1));
            if(_loc7_)
            {
               return _loc7_.damageArr[param2 - 1];
            }
         }
         return 0;
      }
   }
}

