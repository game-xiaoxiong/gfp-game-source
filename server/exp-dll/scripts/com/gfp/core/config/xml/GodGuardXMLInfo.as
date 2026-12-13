package com.gfp.core.config.xml
{
   import com.gfp.core.info.GodSummonGuardInfo;
   import com.gfp.core.info.SummonGroupEffectInfo;
   import com.gfp.core.info.SummonGroupInfo;
   import com.gfp.core.info.SummonShenTongInfo;
   import com.gfp.core.info.SummonShenTongStepInfo;
   import org.taomee.ds.HashMap;
   
   public class GodGuardXMLInfo
   {
      
      private static var _summonHash:HashMap;
      
      private static var _godHash:HashMap;
      
      private static var _summonGroupHash:HashMap;
      
      private static var _summonShenHash:HashMap;
      
      private static var xmlClass:Class = GodGuardXMLInfo_xmlClass;
      
      public static const typeLanguageMap:Object = {
         1:"生命",
         2:"精力",
         3:"攻击",
         4:"防御",
         5:"命中",
         6:"闪避",
         7:"致命"
      };
      
      public static const strLanguageMap:Object = {
         "hp":"生命",
         "mp":"精力",
         "atk":"攻击",
         "def":"防御",
         "hit":"命中",
         "dodge":"闪避",
         "crit":"致命"
      };
      
      public static const numLanguageMap:Object = {
         1:"一",
         2:"二",
         3:"三",
         4:"四",
         5:"伍",
         6:"六",
         7:"七",
         8:"八",
         9:"九",
         10:"十"
      };
      
      setup();
      
      public function GodGuardXMLInfo()
      {
         super();
      }
      
      public static function setup() : void
      {
         var _loc3_:GodSummonGuardInfo = null;
         var _loc4_:XML = null;
         var _loc5_:XMLList = null;
         var _loc6_:XMLList = null;
         var _loc7_:XMLList = null;
         var _loc8_:SummonGroupInfo = null;
         var _loc9_:SummonShenTongInfo = null;
         var _loc1_:XML = XML(new xmlClass());
         _summonHash = new HashMap();
         _godHash = new HashMap();
         _summonGroupHash = new HashMap();
         _summonShenHash = new HashMap();
         var _loc2_:XMLList = _loc1_.descendants("Numen");
         for each(_loc4_ in _loc2_)
         {
            _loc3_ = new GodSummonGuardInfo(_loc4_,GodSummonGuardInfo.GOD_TYPE);
            _godHash.add(_loc3_.id,_loc3_);
         }
         _loc5_ = _loc1_.descendants("Summon");
         for each(_loc4_ in _loc5_)
         {
            _loc3_ = new GodSummonGuardInfo(_loc4_,GodSummonGuardInfo.SUMMON_TYPE);
            _summonHash.add(_loc3_.id,_loc3_);
         }
         _loc6_ = _loc1_.Groups[0].Star;
         for each(_loc4_ in _loc6_)
         {
            _loc8_ = parseGodGroup(_loc4_);
            _summonGroupHash.add(_loc8_.id,_loc8_);
         }
         _loc7_ = _loc1_.skills[0].skill;
         for each(_loc4_ in _loc7_)
         {
            _loc9_ = parseShenTong(_loc4_);
            _summonShenHash.add(_loc9_.id,_loc9_);
         }
      }
      
      private static function parseShenTong(param1:XML) : SummonShenTongInfo
      {
         var _loc7_:XML = null;
         var _loc8_:SummonShenTongStepInfo = null;
         var _loc2_:SummonShenTongInfo = new SummonShenTongInfo();
         _loc2_.id = int(param1.@ID);
         _loc2_.name = param1.@Name;
         _loc2_.des = param1.@des;
         var _loc3_:Array = param1.@Mons.toString().split(" ");
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc2_.addSummon(parseInt(_loc3_[_loc5_]));
            _loc5_++;
         }
         var _loc6_:XMLList = param1.step;
         for each(_loc7_ in _loc6_)
         {
            _loc8_ = parseShenTongStep(_loc7_);
            _loc8_.shenTongId = _loc2_.id;
            _loc2_.addEffectInfo(_loc8_);
         }
         return _loc2_;
      }
      
      private static function parseGodGroup(param1:XML) : SummonGroupInfo
      {
         var _loc7_:XML = null;
         var _loc8_:SummonGroupEffectInfo = null;
         var _loc2_:SummonGroupInfo = new SummonGroupInfo();
         _loc2_.id = parseInt(param1.@ID);
         _loc2_.name = param1.@Name;
         _loc2_.nick = param1.@nick;
         var _loc3_:Array = param1.@Mons.toString().split(" ");
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc2_.addSummon(parseInt(_loc3_[_loc5_]));
            _loc5_++;
         }
         var _loc6_:XMLList = param1.Step;
         for each(_loc7_ in _loc6_)
         {
            _loc8_ = parseEffectGroup(_loc7_);
            _loc8_.groupId = _loc2_.id;
            _loc2_.addEffectInfo(_loc8_);
         }
         return _loc2_;
      }
      
      private static function parseShenTongStep(param1:XML) : SummonShenTongStepInfo
      {
         var _loc2_:SummonShenTongStepInfo = new SummonShenTongStepInfo();
         _loc2_.count = int(param1.@Cnt);
         _loc2_.skillId = int(param1.@skillId);
         _loc2_.des = param1.@des;
         if(param1.hasOwnProperty("@skillLevel"))
         {
            _loc2_.skillLevel = int(param1.@skillLevel);
         }
         return _loc2_;
      }
      
      private static function parseEffectGroup(param1:XML) : SummonGroupEffectInfo
      {
         var _loc2_:SummonGroupEffectInfo = new SummonGroupEffectInfo();
         _loc2_.count = parseInt(param1.@Cnt);
         _loc2_.hp = parseInt(param1.@Hp);
         _loc2_.hpLevel = parseInt(param1.@HpLevel);
         _loc2_.mp = parseInt(param1.@Mp);
         _loc2_.mpLevel = parseInt(param1.@MpLevel);
         _loc2_.atk = parseInt(param1.@Atk);
         _loc2_.atkLevel = parseInt(param1.@AtkLevel);
         _loc2_.def = parseInt(param1.@Def);
         _loc2_.defLevel = parseInt(param1.@DefLevel);
         _loc2_.hit = parseInt(param1.@Hit);
         _loc2_.hitLevel = parseInt(param1.@HitLevel);
         _loc2_.dodge = parseInt(param1.@Dodge);
         _loc2_.dodgeLevel = parseInt(param1.@DodgeLevel);
         _loc2_.crit = parseInt(param1.@Crit);
         _loc2_.critLevel = parseInt(param1.@CritLevel);
         return _loc2_;
      }
      
      public static function getSummonGroupInfo(param1:int) : SummonGroupInfo
      {
         return _summonGroupHash.getValue(param1);
      }
      
      public static function getGodGuardInfo(param1:uint, param2:uint) : GodSummonGuardInfo
      {
         if(param2 == GodSummonGuardInfo.GOD_TYPE)
         {
            return _godHash.getValue(param1) as GodSummonGuardInfo;
         }
         return _summonHash.getValue(param1) as GodSummonGuardInfo;
      }
      
      public static function getGodFightPower(param1:uint) : int
      {
         var _loc2_:GodSummonGuardInfo = _godHash.getValue(param1) as GodSummonGuardInfo;
         if(_loc2_)
         {
            return _loc2_.fightPower;
         }
         return 0;
      }
      
      public static function getSummonGroupIds() : Array
      {
         return _summonGroupHash.getKeys();
      }
      
      public static function getSummonGroupInfos() : Array
      {
         return _summonGroupHash.getValues();
      }
      
      public static function getSummonShenTongInfos() : Array
      {
         return _summonShenHash.getValues().reverse();
      }
      
      public static function getSummonShenTongInfo(param1:int) : SummonShenTongInfo
      {
         return _summonShenHash.getValue(param1);
      }
      
      public static function isShenTongRecommend(param1:uint) : Boolean
      {
         var _loc3_:SummonShenTongInfo = null;
         param1 = int(param1 / 10) * 10 + 1;
         var _loc2_:Array = _summonShenHash.getValues();
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_.getSummonIds().indexOf(param1) != -1)
            {
               return true;
            }
         }
         return false;
      }
      
      public static function getShenTongByRoleID(param1:uint) : SummonShenTongInfo
      {
         var _loc3_:SummonShenTongInfo = null;
         param1 = int(param1 / 10) * 10 + 1;
         var _loc2_:Array = _summonShenHash.getValues();
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_.getSummonIds().indexOf(param1) != -1)
            {
               return _loc3_;
            }
         }
         return null;
      }
   }
}

