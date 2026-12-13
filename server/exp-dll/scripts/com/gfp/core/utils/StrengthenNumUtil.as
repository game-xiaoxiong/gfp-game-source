package com.gfp.core.utils
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.utils.strength.StrengthAttackUtil;
   import com.gfp.core.utils.strength.StrengthClothSubJoinAddUtil;
   import com.gfp.core.utils.strength.StrengthWeaponSubJoinAddUtil;
   import org.taomee.ds.HashMap;
   
   public class StrengthenNumUtil
   {
      
      private static const ATK_ADDED:Array = [[8026,10032,12540,15048,18058,21670,26003,31204,40565,52735,63281,94922,142383],[10032,12540,15048,18058,21670,26003,31204,40565,52735,63281,94922,142383,213574],[12540,15048,18058,21670,26003,31204,40565,52735,63281,94922,142383,213574,427148],[15048,18058,21670,26003,31204,40565,52735,63281,94922,142383,213574,427148,640722],[18058,21670,26003,31204,40565,52735,63281,94922,142383,213574,427148,640722]];
      
      private static const HP_ADDED:Array = [[112361,140451,175563,210676,252811,303374,364048,436858,567915,738290,885938,1328906,1993359],[140451,175563,210676,252811,303374,364048,436858,567915,738290,885938,1328906,1993359,2990039],[175563,210676,252811,303374,364048,436858,567915,738290,885938,1328906,1993359,2990039,5980078],[210676,252811,303374,364048,436858,567915,738290,885938,1328906,1993359,2990039,5980078,8970112],[252811,303374,364048,436858,567915,738290,885938,1328906,1993359,2990039,5980078,8970112]];
      
      private static const HP_ADDED_UNTURN:Array = [101597,121917,146300,175560,210672,252807,303368,364042,400446,440491,484540];
      
      private static const DEF_ADDED:Array = [[32103,40129,50161,60193,72232,86678,104014,124817,162262,210940,253125,379688,569531],[40129,50161,60193,72232,86678,104014,124817,162262,210940,253125,379688,569531,854297],[50161,60193,72232,86678,104014,124817,162262,210940,253125,379688,569531,854297,1708594],[60193,72232,86678,104014,124817,162262,210940,253125,379688,569531,854297,1708594,2562891],[72232,86678,104014,124817,162262,210940,253125,379688,569531,854297,1708594,2562891]];
      
      private static const DEF_ADDED_UNTURN:Array = [29028,34833,41800,50160,60192,72231,86677,104012,114413,125855,138440];
      
      private static var STRENGTHEN_FACTOR:Array = [];
      
      private static var STRENGTHEN_FACTOR_UNTURN:Array = [];
      
      private static const ATK_ADDED_UNTURN:Array = [7257,8708,10450,12540,15048,18058,21669,26003,28603,31464,34610,38071];
      
      private static var PART:Object = {
         1:0.2,
         3:0.15,
         6:0.2,
         7:0.13,
         8:0.17,
         9:0.15
      };
      
      private static var PART_UNTURN:Object = {
         1:0.2,
         3:0.15,
         6:0.2,
         7:0.13,
         8:0.17,
         9:0.15
      };
      
      public static var startStr:String = CoreLanguageDefine.STRENGTH_MSG_ARR[0];
      
      public static var endStr:String = CoreLanguageDefine.STRENGTH_MSG_ARR[1];
      
      public function StrengthenNumUtil()
      {
         super();
      }
      
      public static function buildStrenthenFactor() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < 122)
         {
            if(_loc1_ <= 34)
            {
               STRENGTHEN_FACTOR[_loc1_] = 0.02 + _loc1_ * 0.02;
               STRENGTHEN_FACTOR_UNTURN[_loc1_] = 0.02 + _loc1_ * 0.02;
            }
            else
            {
               STRENGTHEN_FACTOR[_loc1_] = 0.71 + (_loc1_ - 35) * 0.01;
               STRENGTHEN_FACTOR_UNTURN[_loc1_] = 0.71 + (_loc1_ - 35) * 0.01;
            }
            _loc1_++;
         }
      }
      
      public static function getEquiptStrengthenAtkAdd(param1:SingleEquipInfo) : uint
      {
         var _loc5_:uint = 0;
         var _loc2_:uint = param1.strengthenLV;
         var _loc3_:uint = uint(ItemXMLInfo.getQualityLevel(param1.itemID));
         if(_loc3_ == ItemXMLInfo.QUALITY_GLOD)
         {
            return StrengthAttackUtil.getGoldAtk(param1.itemID,_loc2_);
         }
         var _loc4_:int = int(ItemXMLInfo.getUserLevel(param1.itemID));
         if(_loc4_ >= 115)
         {
            _loc4_ = 120;
         }
         if(ItemXMLInfo.isTurnBack(param1.itemID))
         {
            if(_loc2_ == 0)
            {
               return 0;
            }
            return uint(STRENGTHEN_FACTOR[_loc2_ - 1] * ATK_ADDED[_loc3_ - 2][uint((_loc4_ - 30) / 10)] * 0.2);
         }
         if(_loc4_ < 30)
         {
            _loc4_ = 30;
         }
         switch(_loc3_)
         {
            case ItemXMLInfo.QUALITY_WHITE:
            case ItemXMLInfo.QUALITY_GREEN:
               _loc5_ = STRENGTHEN_FACTOR_UNTURN[_loc2_ - 1] * ATK_ADDED_UNTURN[uint((_loc4_ - 30) / 10)] * 0.2;
               break;
            case ItemXMLInfo.QUALITY_BLUE:
               _loc5_ = STRENGTHEN_FACTOR_UNTURN[_loc2_ - 1] * ATK_ADDED_UNTURN[uint((_loc4_ - 20) / 10)] * 0.2;
               break;
            case ItemXMLInfo.QUALITY_PURPLE:
               _loc5_ = STRENGTHEN_FACTOR_UNTURN[_loc2_ - 1] * ATK_ADDED_UNTURN[uint((_loc4_ - 10) / 10)] * 0.2;
               break;
            case ItemXMLInfo.QUALITY_SILVERY:
               _loc5_ = STRENGTHEN_FACTOR_UNTURN[_loc2_ - 1] * ATK_ADDED_UNTURN[uint(_loc4_ / 10)] * 0.2;
         }
         return _loc5_;
      }
      
      public static function getClothDefAddByLevel(param1:int, param2:int) : uint
      {
         var _loc3_:uint = ItemXMLInfo.getQualityLevel(param1);
         var _loc4_:int = int(ItemXMLInfo.getUserLevel(param1));
         if(_loc4_ >= 115)
         {
            _loc4_ = 120;
         }
         var _loc5_:Number = ItemXMLInfo.getEquipPart(param1);
         if(_loc3_ == ItemXMLInfo.QUALITY_GLOD)
         {
            return STRENGTHEN_FACTOR[param2 - 1] * (DEF_ADDED[_loc3_ - 3][uint((_loc4_ - 30) / 10)] + 0.2 * (DEF_ADDED[_loc3_ - 3][uint((_loc4_ - 30) / 10) + 1] - DEF_ADDED[_loc3_ - 3][uint((_loc4_ - 30) / 10)])) * 0.2 * PART[_loc5_];
         }
         if(ItemXMLInfo.isTurnBack(param1) && param2 > 0)
         {
            if(_loc3_ < 2)
            {
               return 0;
            }
            if(PART[_loc5_] != null)
            {
               _loc5_ = Number(PART[_loc5_]);
            }
            else
            {
               _loc5_ = 1;
            }
            return STRENGTHEN_FACTOR[param2 - 1] * DEF_ADDED[_loc3_ - 2][uint((_loc4_ - 30) / 10)] * 0.2 * _loc5_;
         }
         if(PART_UNTURN[_loc5_] != null)
         {
            _loc5_ = Number(PART_UNTURN[_loc5_]);
         }
         else
         {
            _loc5_ = 1;
         }
         if(_loc4_ < 30)
         {
            _loc4_ = 30;
         }
         if(_loc3_ < 2)
         {
            _loc3_ = 2;
         }
         return STRENGTHEN_FACTOR_UNTURN[param2 - 1] * DEF_ADDED_UNTURN[uint((_loc4_ + _loc3_ * 10 - 20) / 10) - 3] * 0.2 * _loc5_;
      }
      
      public static function getEquipStrengthenAtkAddByLevel(param1:int, param2:int) : uint
      {
         var _loc5_:uint = 0;
         var _loc3_:uint = uint(param2);
         var _loc4_:uint = uint(ItemXMLInfo.getQualityLevel(param1));
         var _loc6_:int = int(ItemXMLInfo.getUserLevel(param1));
         if(_loc6_ >= 115)
         {
            _loc6_ = 120;
         }
         if(_loc4_ == ItemXMLInfo.QUALITY_GLOD)
         {
            return StrengthAttackUtil.getGoldAtk(param1,_loc3_);
         }
         if(ItemXMLInfo.isTurnBack(param1))
         {
            return uint(STRENGTHEN_FACTOR[_loc3_ - 1] * ATK_ADDED[_loc4_ - 2][uint((_loc6_ - 30) / 10)] * 0.2);
         }
         if(_loc6_ < 30)
         {
            _loc6_ = 30;
         }
         switch(_loc4_)
         {
            case ItemXMLInfo.QUALITY_WHITE:
            case ItemXMLInfo.QUALITY_GREEN:
               _loc5_ = STRENGTHEN_FACTOR_UNTURN[_loc3_ - 1] * ATK_ADDED_UNTURN[uint(_loc6_ / 10) - 3] * 0.2;
               break;
            case ItemXMLInfo.QUALITY_BLUE:
            case ItemXMLInfo.QUALITY_PURPLE:
            case ItemXMLInfo.QUALITY_SILVERY:
               _loc5_ = STRENGTHEN_FACTOR_UNTURN[_loc3_ - 1] * ATK_ADDED_UNTURN[uint((_loc6_ + _loc4_ * 10 - 20) / 10) - 3] * 0.2;
         }
         return _loc5_;
      }
      
      public static function getWeaponSubjoinAdd(param1:uint, param2:uint) : HashMap
      {
         return StrengthWeaponSubJoinAddUtil.getWeaponSubjoinAdd(param1,param2);
      }
      
      public static function getClothoesSubjoinAdd(param1:uint, param2:uint) : HashMap
      {
         return StrengthClothSubJoinAddUtil.getClothoesSubjoinAdd(param1,param2);
      }
      
      public static function getClothDefAdd(param1:SingleEquipInfo) : uint
      {
         var _loc2_:Number = ItemXMLInfo.getEquipPart(param1.itemID);
         var _loc3_:uint = ItemXMLInfo.getQualityLevel(param1.itemID);
         var _loc4_:int = int(ItemXMLInfo.getUserLevel(param1.itemID));
         if(_loc4_ >= 115)
         {
            _loc4_ = 120;
         }
         if(_loc3_ == ItemXMLInfo.QUALITY_GLOD)
         {
            return STRENGTHEN_FACTOR[param1.strengthenLV - 1] * (DEF_ADDED[_loc3_ - 3][uint((_loc4_ - 30) / 10)] + 0.2 * (DEF_ADDED[_loc3_ - 3][uint((_loc4_ - 30) / 10) + 1] - DEF_ADDED[_loc3_ - 3][uint((_loc4_ - 30) / 10)])) * 0.2 * PART[_loc2_];
         }
         if(ItemXMLInfo.isTurnBack(param1.itemID) && param1.strengthenLV > 0)
         {
            if(_loc3_ < 2)
            {
               return 0;
            }
            if(PART[_loc2_] != null)
            {
               _loc2_ = Number(PART[_loc2_]);
            }
            else
            {
               _loc2_ = 1;
            }
            return STRENGTHEN_FACTOR[param1.strengthenLV - 1] * DEF_ADDED[_loc3_ - 2][uint((_loc4_ - 30) / 10)] * 0.2 * _loc2_;
         }
         if(PART[_loc2_] != null)
         {
            _loc2_ = Number(PART[_loc2_]);
         }
         else
         {
            _loc2_ = 1;
         }
         if(_loc4_ < 30)
         {
            _loc4_ = 30;
         }
         return STRENGTHEN_FACTOR_UNTURN[param1.strengthenLV - 1] * DEF_ADDED_UNTURN[uint((_loc4_ + _loc3_ * 10 - 20) / 10) - 3] * 0.2 * _loc2_;
      }
      
      public static function getClothHpAdd(param1:SingleEquipInfo) : uint
      {
         var _loc2_:Number = ItemXMLInfo.getEquipPart(param1.itemID);
         var _loc3_:uint = ItemXMLInfo.getQualityLevel(param1.itemID);
         var _loc4_:int = int(ItemXMLInfo.getUserLevel(param1.itemID));
         if(_loc4_ >= 115)
         {
            _loc4_ = 120;
         }
         if(_loc3_ == ItemXMLInfo.QUALITY_GLOD)
         {
            return STRENGTHEN_FACTOR[param1.strengthenLV - 1] * (HP_ADDED[_loc3_ - 3][uint((_loc4_ - 30) / 10)] + 0.2 * (HP_ADDED[_loc3_ - 3][uint((_loc4_ - 30) / 10) + 1] - HP_ADDED[_loc3_ - 3][uint((_loc4_ - 30) / 10)])) * 0.2 * PART[_loc2_];
         }
         if(param1.strengthenLV > 0 && ItemXMLInfo.isTurnBack(param1.itemID))
         {
            if(_loc3_ < 2)
            {
               return 0;
            }
            if(PART[_loc2_] != null)
            {
               _loc2_ = Number(PART[_loc2_]);
            }
            else
            {
               _loc2_ = 1;
            }
            return STRENGTHEN_FACTOR[param1.strengthenLV - 1] * HP_ADDED[_loc3_ - 2][uint((_loc4_ - 30) / 10)] * 0.2 * _loc2_;
         }
         if(PART[_loc2_] != null)
         {
            _loc2_ = Number(PART[_loc2_]);
         }
         else
         {
            _loc2_ = 1;
         }
         if(_loc4_ < 30)
         {
            _loc4_ = 30;
         }
         return STRENGTHEN_FACTOR_UNTURN[param1.strengthenLV - 1] * HP_ADDED_UNTURN[uint((_loc4_ + _loc3_ * 10 - 20) / 10) - 3] * 0.2 * _loc2_;
      }
      
      public static function getClothHpAddByLevel(param1:int, param2:int) : uint
      {
         var _loc3_:uint = ItemXMLInfo.getQualityLevel(param1);
         var _loc4_:int = int(ItemXMLInfo.getUserLevel(param1));
         if(_loc4_ >= 115)
         {
            _loc4_ = 120;
         }
         var _loc5_:Number = ItemXMLInfo.getEquipPart(param1);
         if(_loc3_ == ItemXMLInfo.QUALITY_GLOD)
         {
            return STRENGTHEN_FACTOR[param2 - 1] * (HP_ADDED[_loc3_ - 3][uint((_loc4_ - 30) / 10)] + 0.2 * (HP_ADDED[_loc3_ - 3][uint((_loc4_ - 30) / 10) + 1] - HP_ADDED[_loc3_ - 3][uint((_loc4_ - 30) / 10)])) * 0.2 * PART[_loc5_];
         }
         if(param2 > 0 && ItemXMLInfo.isTurnBack(param1))
         {
            if(_loc3_ < 2)
            {
               return 0;
            }
            if(PART[_loc5_] != null)
            {
               _loc5_ = Number(PART[_loc5_]);
            }
            else
            {
               _loc5_ = 1;
            }
            return STRENGTHEN_FACTOR[param2 - 1] * HP_ADDED[_loc3_ - 2][uint((_loc4_ - 30) / 10)] * 0.2 * _loc5_;
         }
         if(PART[_loc5_] != null)
         {
            _loc5_ = Number(PART[_loc5_]);
         }
         else
         {
            _loc5_ = 1;
         }
         if(_loc4_ < 30)
         {
            _loc4_ = 30;
         }
         return STRENGTHEN_FACTOR_UNTURN[param2 - 1] * HP_ADDED_UNTURN[uint((_loc4_ + _loc3_ * 10 - 20) / 10) - 3] * 0.2 * _loc5_;
      }
      
      public static function getClothoesSubjoinAddStr(param1:SingleEquipInfo) : String
      {
         var _loc4_:HashMap = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc2_:uint = 11184810;
         var _loc3_:String = "";
         if(ItemXMLInfo.getQualityLevel(param1.itemID) >= ItemXMLInfo.QUALITY_WHITE)
         {
            _loc4_ = getClothoesSubjoinAdd(param1.itemID,12);
            _loc5_ = startStr + "+20" + endStr + CoreLanguageDefine.STRENGTH_MSG_ARR[2] + _loc4_.getValue("bodyQuality") + "\n";
            if(param1.strengthenLV < 20)
            {
               _loc5_ = generateColorHtmlStr(_loc2_,_loc5_);
            }
            if(uint(_loc4_.getValue("bodyQuality")) > 0)
            {
               _loc3_ += _loc5_;
            }
            if(ItemXMLInfo.getQualityLevel(param1.itemID) >= ItemXMLInfo.QUALITY_WHITE)
            {
               _loc6_ = ItemXMLInfo.isTurnBack(param1.itemID) ? "liqi" : "hp";
               _loc7_ = ItemXMLInfo.isTurnBack(param1.itemID) ? CoreLanguageDefine.STRENGTH_MSG_ARR[9] + _loc4_.getValue(_loc6_) : CoreLanguageDefine.STRENGTH_MSG_ARR[3] + _loc4_.getValue(_loc6_);
               _loc8_ = startStr + "+40" + endStr + _loc7_ + "\n";
               if(param1.strengthenLV < 40)
               {
                  _loc8_ = generateColorHtmlStr(_loc2_,_loc8_);
               }
               if(uint(_loc4_.getValue(_loc6_)) > 0)
               {
                  _loc3_ += _loc8_;
               }
               _loc9_ = startStr + "+80" + endStr + CoreLanguageDefine.STRENGTH_MSG_ARR[4] + _loc4_.getValue("dodge") + "\n";
               if(param1.strengthenLV < 80)
               {
                  _loc9_ = generateColorHtmlStr(_loc2_,_loc9_);
               }
               if(uint(_loc4_.getValue("dodge")) > 0)
               {
                  _loc3_ += _loc9_;
               }
            }
         }
         return _loc3_;
      }
      
      public static function getAddStrByLevel(param1:int, param2:int) : String
      {
         var _loc5_:HashMap = null;
         if(param2 < 4)
         {
            return "";
         }
         var _loc3_:uint = ItemXMLInfo.getEquipPart(param1);
         var _loc4_:String = "";
         if(_loc3_ == ItemXMLInfo.EQUIPT_PART_WEAPON)
         {
            _loc5_ = getWeaponSubjoinAdd(param1,param2);
         }
         else
         {
            _loc5_ = getClothoesSubjoinAdd(param1,param2);
         }
         if(int(_loc5_.getValue("agility")) > 0)
         {
            _loc4_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[4] + "+" + _loc5_.getValue("agility") + "(+20激活)\n";
         }
         if(int(_loc5_.getValue("strength")) > 0)
         {
            _loc4_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[3] + "+" + _loc5_.getValue("strength") + "(+40激活)\n";
         }
         if(int(_loc5_.getValue("hit")) > 0)
         {
            _loc4_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[8] + "+" + _loc5_.getValue("hit") + "(+80激活)\n";
         }
         if(int(_loc5_.getValue("bodyQuality")) > 0)
         {
            _loc4_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[5] + "+" + _loc5_.getValue("bodyQuality") + "(+20激活)\n";
         }
         if(int(_loc5_.getValue("hp")) > 0)
         {
            _loc4_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[6] + "+" + _loc5_.getValue("hp") + "\n";
         }
         if(int(_loc5_.getValue("liqi")) > 0)
         {
            _loc4_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[25] + "+" + _loc5_.getValue("liqi") + "(+40激活)\n";
         }
         if(int(_loc5_.getValue("dodge")) > 0)
         {
            _loc4_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[9] + "+" + _loc5_.getValue("dodge") + "(+80激活)\n";
         }
         return _loc4_;
      }
      
      public static function getAddStr(param1:SingleEquipInfo) : Array
      {
         var _loc3_:HashMap = null;
         var _loc2_:int = 0;
         if(param1.strengthenLV < 4)
         {
            _loc2_ = 4;
         }
         else if(param1.strengthenLV < 8)
         {
            _loc2_ = 8;
         }
         else
         {
            _loc2_ = 12;
         }
         if(param1.strengthenLV == 12)
         {
            return null;
         }
         if(ItemXMLInfo.getEquipPart(param1.itemID) == ItemXMLInfo.EQUIPT_PART_WEAPON)
         {
            _loc3_ = getWeaponSubjoinAdd(param1.itemID,_loc2_);
            if(_loc2_ == 4)
            {
               return [_loc2_,CoreLanguageDefine.ITEM_INFO_TIP_ARR[4] + "+" + _loc3_.getValue("agility")];
            }
            if(_loc2_ == 8)
            {
               return [_loc2_,CoreLanguageDefine.ITEM_INFO_TIP_ARR[3] + "+" + _loc3_.getValue("strength")];
            }
            return [_loc2_,CoreLanguageDefine.ITEM_INFO_TIP_ARR[8] + "+" + _loc3_.getValue("hit")];
         }
         _loc3_ = getClothoesSubjoinAdd(param1.itemID,_loc2_);
         if(_loc2_ == 4)
         {
            return [_loc2_,CoreLanguageDefine.ITEM_INFO_TIP_ARR[5] + "+" + _loc3_.getValue("bodyQuality")];
         }
         if(_loc2_ == 8)
         {
            if(ItemXMLInfo.isTurnBack(param1.itemID))
            {
               return [_loc2_,CoreLanguageDefine.ITEM_INFO_TIP_ARR[25] + "+" + _loc3_.getValue("liqi")];
            }
            return [_loc2_,CoreLanguageDefine.ITEM_INFO_TIP_ARR[6] + "+" + _loc3_.getValue("hp")];
         }
         return [_loc2_,CoreLanguageDefine.ITEM_INFO_TIP_ARR[9] + "+" + _loc3_.getValue("dodge")];
      }
      
      public static function getWeaponSubjoinAddStr(param1:SingleEquipInfo) : String
      {
         var _loc4_:HashMap = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc2_:uint = 11184810;
         var _loc3_:String = "";
         if(ItemXMLInfo.getQualityLevel(param1.itemID) >= ItemXMLInfo.QUALITY_WHITE)
         {
            _loc4_ = getWeaponSubjoinAdd(param1.itemID,12);
            _loc5_ = startStr + "+20" + endStr + CoreLanguageDefine.STRENGTH_MSG_ARR[5] + _loc4_.getValue("agility") + "\n";
            if(param1.strengthenLV < 20)
            {
               _loc5_ = generateColorHtmlStr(_loc2_,_loc5_);
            }
            if(uint(_loc4_.getValue("agility")) > 0)
            {
               _loc3_ += _loc5_;
            }
            if(ItemXMLInfo.getQualityLevel(param1.itemID) >= ItemXMLInfo.QUALITY_WHITE)
            {
               _loc6_ = startStr + "+40" + endStr + CoreLanguageDefine.STRENGTH_MSG_ARR[6] + _loc4_.getValue("strength") + "\n";
               if(param1.strengthenLV < 40)
               {
                  _loc6_ = generateColorHtmlStr(_loc2_,_loc6_);
               }
               if(uint(_loc4_.getValue("strength")) > 0)
               {
                  _loc3_ += _loc6_;
               }
               _loc7_ = startStr + "+80" + endStr + CoreLanguageDefine.STRENGTH_MSG_ARR[7] + _loc4_.getValue("hit") + "\n";
               if(param1.strengthenLV < 80)
               {
                  _loc7_ = generateColorHtmlStr(_loc2_,_loc7_);
               }
               if(uint(_loc4_.getValue("hit")) > 0)
               {
                  _loc3_ += _loc7_;
               }
            }
         }
         return _loc3_;
      }
      
      private static function generateColorHtmlStr(param1:uint, param2:String) : String
      {
         return "<font color=\'#" + param1.toString(16) + "\'>" + param2 + "</font>";
      }
      
      private static function getFloor(param1:Number) : uint
      {
         return uint(param1);
      }
   }
}

