package com.gfp.core.info.fightTeam
{
   public class FightTeamSummonConfig
   {
      
      public static const SUMMONS:Array = [1000,2000,3000];
      
      private static var _summonMaxCount:Array = [0,1,1,2,2,2,2,3,3,3,3];
      
      private static var _growUpperLimit:Array = [[800,2000,4000,7200,12000],[2000,5600,12400,24000,42000],[5000,13300,28200,53000,91000]];
      
      private static var _summonAddProp0:Array = [["5|500","5|800","5|1200","5|2000","5|3200","5|5000"],["5|1000","5|2000","5|3600","5|6000","5|10000","5|18000"]];
      
      private static var _summonAddProp1:Array = [["7|50","7|80","7|120","7|200","7|320","7|500"],["7|100","7|200","7|360","7|600","7|1000","7|1800"]];
      
      private static var _summonAddProp2:Array = [["11|50","11|80","11|120","11|200","11|320","11|500"],["11|100","11|200","11|360","11|600","11|1000","11|1800"]];
      
      public function FightTeamSummonConfig()
      {
         super();
      }
      
      public static function getSummonMaxCount(param1:int) : int
      {
         return _summonMaxCount[param1];
      }
      
      public static function getGrowUpperLimit(param1:int, param2:int) : int
      {
         var _loc3_:int = SUMMONS.indexOf(param1);
         return _loc3_ == -1 ? 0 : int(_growUpperLimit[_loc3_][param2 - 1]);
      }
      
      public static function getSummonAddPropInfo(param1:int, param2:int, param3:Boolean) : String
      {
         var _loc10_:String = null;
         var _loc11_:Array = null;
         var _loc4_:String = "";
         var _loc5_:int = SUMMONS.indexOf(param1);
         var _loc6_:Array = _loc5_ == 0 ? _summonAddProp0 : (_loc5_ == 1 ? _summonAddProp1 : _summonAddProp2);
         var _loc7_:String = _loc6_[param3 ? 1 : 0][param2 - 1];
         var _loc8_:Array = _loc7_.split(",");
         var _loc9_:uint = 0;
         while(_loc9_ < _loc8_.length)
         {
            _loc10_ = _loc8_[_loc9_];
            _loc11_ = _loc10_.split("|");
            if(_loc11_.length > 1)
            {
               _loc4_ += getChineseProp(_loc11_[0]) + "+" + _loc11_[1] + "\n";
            }
            _loc9_++;
         }
         return _loc4_;
      }
      
      private static function getChineseProp(param1:uint) : String
      {
         switch(param1)
         {
            case 1:
               return "力量";
            case 2:
               return "体质";
            case 3:
               return "敏捷";
            case 4:
               return "气力";
            case 5:
               return "生命";
            case 6:
               return "精力";
            case 7:
               return "攻击";
            case 8:
               return "命中";
            case 9:
               return "防御";
            case 10:
               return "闪避";
            case 11:
               return "致命一击";
            default:
               return "";
         }
      }
   }
}

