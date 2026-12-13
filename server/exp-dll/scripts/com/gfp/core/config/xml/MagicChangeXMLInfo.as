package com.gfp.core.config.xml
{
   import com.gfp.core.info.MagicConfigRoleInfo;
   import com.gfp.core.info.MagicConfigSkillInfo;
   import com.gfp.core.info.fight.SkillInfo;
   import flash.utils.Dictionary;
   
   public class MagicChangeXMLInfo
   {
      
      private static var _dataHash:Dictionary;
      
      private static var _starExps:Array;
      
      private static var _roleExps:Array;
      
      private static var _addExpItemMap:Dictionary;
      
      private static var xmlClass:Class = MagicChangeXMLInfo_xmlClass;
      
      public static const MAX_STAR_LEVEL:int = 20;
      
      public static const MAX_ROLE_LEVEL:int = 100;
      
      setup();
      
      public function MagicChangeXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc3_:XML = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:MagicConfigRoleInfo = null;
         var _loc8_:XMLList = null;
         var _loc9_:XML = null;
         var _loc10_:MagicConfigSkillInfo = null;
         var _loc11_:Array = null;
         var _loc1_:XML = XML(new xmlClass());
         var _loc2_:XMLList = _loc1_.TacticsStar[0].TStar;
         _starExps = [];
         for each(_loc3_ in _loc2_)
         {
            _loc6_ = int(_loc3_.@Star);
            _starExps[_loc6_ - 1] = int(_loc3_.@TotalExp);
         }
         _loc2_ = _loc1_.TacticsLevel[0].TLevel;
         _roleExps = [];
         for each(_loc3_ in _loc2_)
         {
            _loc6_ = int(_loc3_.@Level);
            _roleExps[_loc6_ - 1] = int(_loc3_.@TotalExp);
         }
         _addExpItemMap = new Dictionary();
         _loc4_ = String(_loc1_.ItemExp[0].@IEArray).split(" ");
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _addExpItemMap[int(_loc4_[_loc5_])] = int(_loc4_[++_loc5_]);
            _loc5_++;
         }
         _loc2_ = _loc1_.elements("Method");
         _dataHash = new Dictionary();
         for each(_loc3_ in _loc2_)
         {
            _loc7_ = new MagicConfigRoleInfo();
            _loc7_.id = int(_loc3_.@ID);
            _loc7_.name = _loc3_.@Name;
            _dataHash[_loc7_.id] = _loc7_;
            _loc7_.grow = int(_loc3_.@Grow);
            _loc7_.expRatio = int(_loc3_.@ExpRatio);
            _loc7_.baseDurationTime = int(_loc3_.@BaseDurationTm);
            _loc7_.skillInfos = new Vector.<MagicConfigSkillInfo>();
            _loc8_ = _loc3_.elements("Skill");
            for each(_loc9_ in _loc8_)
            {
               _loc10_ = new MagicConfigSkillInfo();
               _loc10_.id = int(_loc9_.@ID);
               _loc10_.needRoleLevel = [];
               _loc10_.turnBack = int(_loc9_.@IsRcn) == 1;
               _loc11_ = _loc9_.@NeedLv.toString().split(" ");
               while(_loc11_.length)
               {
                  _loc10_.needRoleLevel.push(int(_loc11_.shift()));
               }
               _loc7_.skillInfos.push(_loc10_);
            }
         }
      }
      
      public static function getRoleName(param1:int) : String
      {
         var _loc2_:MagicConfigRoleInfo = _dataHash[param1];
         return _loc2_ ? _loc2_.name : null;
      }
      
      public static function getAddExpValueByItemID(param1:int) : int
      {
         if(param1 in _addExpItemMap)
         {
            return _addExpItemMap[param1];
         }
         return 0;
      }
      
      public static function getStarLevelByExp(param1:int) : int
      {
         var _loc2_:int = 0;
         while(_starExps[_loc2_] <= param1)
         {
            _loc2_++;
         }
         _loc2_ = MAX_STAR_LEVEL;
         _loc2_ > MAX_STAR_LEVEL && (_loc2_);
         return _loc2_;
      }
      
      public static function getTargetExpByStarLevel(param1:int) : int
      {
         return _starExps[param1 - 1];
      }
      
      public static function getTargetExpByRoleLevel(param1:int, param2:int) : int
      {
         return _roleExps[param1 - 1] * (_dataHash[param2] as MagicConfigRoleInfo).expRatio * 0.01;
      }
      
      public static function getSkills(param1:int, param2:int, param3:Boolean) : Vector.<SkillInfo>
      {
         var _loc6_:MagicConfigSkillInfo = null;
         var _loc7_:SkillInfo = null;
         var _loc8_:int = 0;
         var _loc4_:Vector.<SkillInfo> = new Vector.<SkillInfo>();
         var _loc5_:MagicConfigRoleInfo = _dataHash[param1];
         if(_loc5_)
         {
            for each(_loc6_ in _loc5_.skillInfos)
            {
               if(_loc6_.turnBack == param3 && _loc6_.needRoleLevel.length > 1)
               {
                  _loc7_ = new SkillInfo();
                  _loc7_.id = _loc6_.id;
                  _loc8_ = 0;
                  while(_loc6_.needRoleLevel[_loc8_] <= param2)
                  {
                     _loc8_++;
                  }
                  _loc7_.lv = _loc8_;
                  _loc4_.push(_loc7_);
               }
            }
         }
         return _loc4_;
      }
      
      public static function getRoleGrowFactor(param1:int) : int
      {
         var _loc2_:MagicConfigRoleInfo = _dataHash[param1];
         if(_loc2_)
         {
            return _loc2_.grow;
         }
         return 100;
      }
      
      public static function getChangeTimeByStarLevel(param1:int, param2:int) : int
      {
         var _loc3_:MagicConfigRoleInfo = _dataHash[param1];
         if(_loc3_)
         {
            return _loc3_.baseDurationTime + (param2 - 1) * 10;
         }
         return 0;
      }
   }
}

