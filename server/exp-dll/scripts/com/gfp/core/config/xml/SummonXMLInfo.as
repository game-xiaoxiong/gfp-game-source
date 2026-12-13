package com.gfp.core.config.xml
{
   import com.gfp.core.info.SummonConfigInfo;
   import com.gfp.core.info.SummonInfo;
   import com.gfp.core.info.fight.SkillInfo;
   import com.gfp.core.manager.SummonManager;
   import org.taomee.ds.HashMap;
   
   public class SummonXMLInfo
   {
      
      private static var _summonHash:HashMap;
      
      private static var _hatchHash:HashMap;
      
      private static var _lvHash:HashMap;
      
      private static var _summonStepMap:HashMap;
      
      private static var _summonClassMap:HashMap;
      
      private static var _hatchSummonTypeMap:HashMap;
      
      private static var xmlClass:Class = SummonXMLInfo_xmlClass;
      
      private static const classArr:Array = ["地系","水系","火系","风系","暗系","光系"];
      
      setup();
      
      public function SummonXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc2_:XML = null;
         var _loc3_:uint = 0;
         var _loc4_:XMLList = null;
         var _loc5_:SummonConfigInfo = null;
         var _loc1_:XMLList = XML(new xmlClass()).elements("Summon");
         _summonHash = new HashMap();
         _lvHash = new HashMap();
         _summonStepMap = new HashMap();
         _summonClassMap = new HashMap();
         _hatchSummonTypeMap = new HashMap();
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = uint(_loc2_.@ID);
            _loc5_ = new SummonConfigInfo(_loc2_);
            _summonHash.add(_loc3_,_loc5_);
            addLvHash(_loc2_);
            addStepHash(_loc5_);
            addClassHash(_loc5_);
         }
         _loc4_ = XML(new xmlClass()).elements("Hatch");
         _hatchHash = new HashMap();
         for each(_loc2_ in _loc4_)
         {
            _loc3_ = uint(_loc2_.@HatchItem);
            _hatchHash.add(_loc3_,_loc2_);
            addHatchSummonType(_loc3_,_loc2_.@SummonID);
         }
      }
      
      private static function addLvHash(param1:XML) : void
      {
         var _loc2_:HashMap = _lvHash.getValue(param1.@Type);
         if(_loc2_ == null)
         {
            _loc2_ = new HashMap();
            _lvHash.add(param1.@Type,_loc2_);
         }
         _loc2_.add(param1.@ID,param1.@Lv);
      }
      
      private static function addStepHash(param1:SummonConfigInfo) : void
      {
         var _loc2_:Array = _summonStepMap.getValue(param1.type);
         if(_loc2_ == null)
         {
            _loc2_ = new Array();
            _summonStepMap.add(param1.type,_loc2_);
         }
         if(param1.summonType != param1.type)
         {
            _loc2_.push(param1.summonType);
         }
      }
      
      private static function addClassHash(param1:SummonConfigInfo) : void
      {
         if(param1.classId <= 0)
         {
            return;
         }
         var _loc2_:Array = _summonClassMap.getValue(param1.classId);
         if(_loc2_ == null)
         {
            _loc2_ = new Array();
            _summonClassMap.add(param1.classId,_loc2_);
         }
         _loc2_.push(param1.summonType);
      }
      
      private static function addHatchSummonType(param1:int, param2:int) : void
      {
         var _loc3_:Array = _hatchSummonTypeMap.getValue(param2);
         if(_loc3_ == null)
         {
            _loc3_ = new Array();
            _hatchSummonTypeMap.add(param2,_loc3_);
         }
         _loc3_.push(param1);
      }
      
      public static function getName(param1:uint) : String
      {
         var _loc2_:SummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.summonName;
         }
         return "";
      }
      
      public static function getEscapeTimes(param1:int) : int
      {
         var _loc2_:SummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.escapeTimes;
         }
         return 0;
      }
      
      public static function getEvolveLv(param1:uint) : uint
      {
         var _loc2_:SummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.summonEvolveLv;
         }
         return 100;
      }
      
      public static function getGradation(param1:uint) : uint
      {
         var _loc2_:int = int(getSummonType(param1));
         if(_loc2_ == 0)
         {
            return 0;
         }
         var _loc3_:SummonConfigInfo = _summonHash.getValue(_loc2_);
         if(_loc3_)
         {
            return _loc3_.gradation;
         }
         return 0;
      }
      
      public static function getSummonByGradation(param1:int, param2:int) : Array
      {
         var result:Array = null;
         var gradation:int = param1;
         var level:int = param2;
         result = [];
         _summonHash.eachValue(function(param1:SummonConfigInfo):void
         {
            if(param1.gradation == gradation && param1.lv == level && param1.type == param1.summonType)
            {
               result.push(param1);
            }
         });
         return result;
      }
      
      public static function getEnchantedSummons() : Array
      {
         var result:Array = null;
         result = [];
         _summonHash.eachValue(function(param1:SummonConfigInfo):void
         {
            if(isEnchantedSummon(param1.summonType))
            {
               result.push(param1);
            }
         });
         return result;
      }
      
      public static function getEnchantedType(param1:uint) : uint
      {
         var _loc2_:SummonConfigInfo = _summonHash.getValue(getSummonType(param1));
         if(_loc2_)
         {
            return _loc2_.enchantedType;
         }
         return 0;
      }
      
      public static function isEnchantedSummon(param1:int) : Boolean
      {
         return param1 > 41000;
      }
      
      public static function getPreID(param1:uint) : int
      {
         var _loc2_:int = int(getSummonType(param1));
         if(_loc2_ == 0)
         {
            return 0;
         }
         var _loc3_:SummonConfigInfo = _summonHash.getValue(_loc2_);
         if(_loc3_)
         {
            return _loc3_.preID;
         }
         return 0;
      }
      
      public static function getNecessity(param1:uint, param2:String = "") : Array
      {
         var _loc3_:int = int(getSummonType(param1));
         if(_loc3_ == 0)
         {
            return [];
         }
         var _loc4_:SummonConfigInfo = _summonHash.getValue(_loc3_);
         if(_loc4_)
         {
            return String(_loc4_.necessity).split(param2);
         }
         return [];
      }
      
      public static function getReviveTime(param1:uint) : uint
      {
         var _loc2_:SummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.reviveTime;
         }
         return 0;
      }
      
      public static function getBaseGrow(param1:uint) : uint
      {
         var _loc2_:SummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.baseAttr;
         }
         return 0;
      }
      
      public static function getHatchItems() : Array
      {
         return _hatchHash.getKeys();
      }
      
      public static function getHatchNeedMonster(param1:uint) : int
      {
         var _loc2_:XML = _hatchHash.getValue(param1);
         var _loc3_:int = 0;
         if(_loc2_)
         {
            _loc3_ = int(_loc2_.@needMonster);
         }
         return _loc3_;
      }
      
      public static function getHatchLv(param1:uint) : uint
      {
         var _loc2_:XML = _hatchHash.getValue(param1);
         if(_loc2_)
         {
            return uint(_loc2_.@HatchLv);
         }
         return 0;
      }
      
      public static function getHatchSummon(param1:uint) : uint
      {
         var _loc2_:XML = _hatchHash.getValue(param1);
         if(_loc2_)
         {
            return uint(_loc2_.@SummonID);
         }
         return 0;
      }
      
      public static function isOver(param1:uint) : Boolean
      {
         var _loc2_:SummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.isOver;
         }
         return true;
      }
      
      public static function getSummonType(param1:uint) : uint
      {
         var _loc2_:SummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.type;
         }
         return 0;
      }
      
      public static function getSummonFuncType(param1:uint) : uint
      {
         var _loc2_:SummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.summonFuncType;
         }
         return 0;
      }
      
      public static function getLvHashById(param1:uint) : HashMap
      {
         return getLvHashByType(getSummonType(param1));
      }
      
      public static function getLvHashByType(param1:uint) : HashMap
      {
         return _lvHash.getValue(param1);
      }
      
      public static function getSkillListByType(param1:uint) : Array
      {
         var _loc2_:SummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.skillList;
         }
         return new Array();
      }
      
      public static function getSkillInfo(param1:int, param2:int, param3:int) : SkillInfo
      {
         var _loc5_:SkillInfo = null;
         var _loc4_:Array = getSkillListByType(param1);
         for each(_loc5_ in _loc4_)
         {
            if(_loc5_.id == param2 && _loc5_.lv == param3)
            {
               return _loc5_;
            }
         }
         return null;
      }
      
      public static function getRageSkill(param1:uint) : uint
      {
         var _loc2_:SummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.rageSkill;
         }
         return 0;
      }
      
      public static function getNeedItem(param1:uint) : int
      {
         var _loc2_:SummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.needItem;
         }
         return 0;
      }
      
      public static function getNeedItemCount(param1:uint) : int
      {
         var _loc2_:SummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.needItemCount;
         }
         return 0;
      }
      
      public static function getSummonStepMap() : HashMap
      {
         return _summonStepMap;
      }
      
      public static function getSummonStepArrByType(param1:int) : Array
      {
         return _summonStepMap.getValue(param1);
      }
      
      public static function getAllSummonTypeArr() : Array
      {
         return _summonStepMap.getKeys();
      }
      
      public static function getSummonMainInfo(param1:int) : SummonConfigInfo
      {
         var _loc2_:int = int(getSummonType(param1));
         return getSummonConfigInfoBySummonType(_loc2_);
      }
      
      public static function getSummonConfigInfoBySummonType(param1:int) : SummonConfigInfo
      {
         return _summonHash.getValue(param1);
      }
      
      public static function getSummonClassArr(param1:int) : Array
      {
         return _summonClassMap.getValue(param1);
      }
      
      public static function getSummonClassArrGradationMin(param1:int, param2:int, param3:Boolean = false, param4:Boolean = false, param5:Boolean = false) : Array
      {
         var _loc8_:Boolean = false;
         var _loc9_:SummonInfo = null;
         var _loc10_:int = 0;
         var _loc11_:SummonInfo = null;
         var _loc12_:uint = 0;
         var _loc6_:Array = getSummonClassArr(param1);
         var _loc7_:Array = [];
         for each(_loc10_ in _loc6_)
         {
            if(getGradation(_loc10_) >= param2)
            {
               if(getPreID(_loc10_) > 0 || param3)
               {
                  if(param3)
                  {
                     if(param4)
                     {
                        for each(_loc11_ in SummonManager.getActorSummonInfo().summonList)
                        {
                           _loc12_ = getSummonType(_loc11_.roleID);
                           if(_loc12_ == _loc10_ && _loc12_ < 8000)
                           {
                              _loc7_.push(_loc11_);
                           }
                        }
                     }
                     else if(param5)
                     {
                        if(getPreID(_loc10_) > 0)
                        {
                           _loc9_ = new SummonInfo();
                           _loc9_.roleID = getSummonType(_loc10_);
                           _loc7_.push(_loc9_);
                        }
                     }
                     else
                     {
                        _loc9_ = new SummonInfo();
                        _loc9_.roleID = getSummonType(_loc10_);
                        _loc7_.push(_loc9_);
                     }
                  }
                  else
                  {
                     _loc7_.push(_loc10_);
                  }
               }
            }
         }
         return _loc7_;
      }
      
      public static function getClassID(param1:uint) : uint
      {
         var _loc3_:SummonConfigInfo = null;
         var _loc2_:uint = getSummonType(param1);
         if(_loc2_ > 0)
         {
            _loc3_ = _summonHash.getValue(_loc2_);
            if(_loc3_)
            {
               return _loc3_.classId;
            }
         }
         return 0;
      }
      
      public static function getClassValue(param1:uint) : uint
      {
         var _loc3_:SummonConfigInfo = null;
         var _loc2_:uint = getSummonType(param1);
         if(_loc2_ > 0)
         {
            _loc3_ = _summonHash.getValue(_loc2_);
            if(Boolean(_loc3_) && _loc3_.classValue != 0)
            {
               return _loc3_.classValue;
            }
         }
         return 10;
      }
      
      public static function getRestraintClass(param1:uint) : Array
      {
         switch(param1)
         {
            case 1:
               return [2];
            case 2:
               return [3];
            case 3:
               return [4,6];
            case 4:
               return [1];
            case 5:
               return [3];
            case 6:
               return [5];
            default:
               return null;
         }
      }
      
      public static function getRestraintClassMe(param1:uint) : Array
      {
         switch(param1)
         {
            case 1:
               return [4];
            case 2:
               return [1];
            case 3:
               return [2,5];
            case 4:
               return [3];
            case 5:
               return [6];
            case 6:
               return [3];
            default:
               return null;
         }
      }
      
      public static function getClassNameByClass(param1:uint) : String
      {
         return classArr[param1 - 1];
      }
      
      public static function getClassName(param1:int) : String
      {
         var _loc2_:SummonConfigInfo = _summonHash.getValue(param1);
         var _loc3_:int = _loc2_.classId;
         var _loc4_:int = (_loc3_ - 1) % 6;
         return classArr[_loc4_];
      }
      
      public static function getAttrTypeName(param1:uint) : String
      {
         var _loc2_:Array = ["精明","精明","勇猛","憨厚"];
         return _loc2_[getAttrType(param1)];
      }
      
      public static function getAttrType(param1:uint) : uint
      {
         var _loc2_:SummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.attrType;
         }
         return 0;
      }
      
      public static function isEquipSummon(param1:uint) : Boolean
      {
         return true;
      }
      
      public static function isEquipRecommend(param1:uint) : Boolean
      {
         var _loc2_:SummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            if(_loc2_.summonFuncType == 0)
            {
               return _loc2_.isEquip;
            }
            return _loc2_.summonFuncType == 2;
         }
         return false;
      }
      
      public static function isLegendRecommend(param1:uint) : Boolean
      {
         var _loc2_:SummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            if(_loc2_.summonFuncType == 0)
            {
               return _loc2_.isLegend;
            }
            return _loc2_.summonFuncType == 9;
         }
         return false;
      }
      
      public static function getStageTitle(param1:int) : String
      {
         var _loc2_:Array = ["超灵期","幼年期","成长期","成熟期","最终期"];
         var _loc3_:int = (param1 - 1) % 5;
         return _loc2_[_loc3_];
      }
      
      public static function getStageIndex(param1:int) : int
      {
         var _loc2_:Array = ["超灵期","幼年期","成长期","成熟期","最终期"];
         return int((param1 - 1) % 5);
      }
      
      public static function getHatchItemArr(param1:int) : Array
      {
         return _hatchSummonTypeMap.getValue(param1);
      }
      
      public static function isSummonType(param1:int) : Boolean
      {
         return _hatchSummonTypeMap.containsKey(param1);
      }
      
      public static function getPanelOffY(param1:int) : int
      {
         var _loc2_:SummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.panelOffY;
         }
         return 0;
      }
      
      public static function getPanelOffX(param1:int) : int
      {
         var _loc2_:SummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.panelOffX;
         }
         return 0;
      }
      
      public static function getVipBuff(param1:uint) : uint
      {
         var _loc2_:SummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.vipBuff;
         }
         return 0;
      }
      
      public static function changeRideSpeed(param1:uint) : int
      {
         var _loc2_:SummonConfigInfo = _summonHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.changeRideSpeed;
         }
         return 0;
      }
      
      public static function skillGene(param1:uint) : int
      {
         var _loc3_:SummonConfigInfo = null;
         var _loc2_:uint = getSummonType(param1);
         if(_loc2_ > 0)
         {
            _loc3_ = _summonHash.getValue(_loc2_);
            if(Boolean(_loc3_) && _loc3_.skillGene != 0)
            {
               return _loc3_.skillGene;
            }
         }
         return 100;
      }
      
      public static function getSummonMaxFight(param1:uint) : uint
      {
         var _loc2_:uint = param1 + 5;
         var _loc3_:int = int(getAttrType(_loc2_));
         _loc3_ = _loc3_ > 0 ? _loc3_ : 1;
         var _loc4_:uint = getGradation(_loc2_);
         if(isEnchantedSummon(_loc2_))
         {
            _loc4_ += 5;
         }
         var _loc5_:Number = Number(SummonManager.TURN_BACK_FACTOR[_loc4_ - 1]);
         var _loc6_:Number = getBaseGrow(_loc2_) / 100 * 109 * _loc5_;
         var _loc7_:Number = SummonInfo.BASE_HP + SummonInfo.BASE_QULITY * 10 + (SummonInfo.PER_HP[_loc3_ - 1] + SummonInfo.PER_QULITY[_loc3_ - 1] * 10) * _loc6_;
         var _loc8_:Number = (SummonInfo.BASE_ATK + SummonInfo.BASE_STRENGTH * 10 + (SummonInfo.PER_ATK[_loc3_ - 1] + SummonInfo.PER_STRENGTH[_loc3_ - 1] * 10) * _loc6_) * 2000 / 21413;
         var _loc9_:int = SummonInfo.BASE_CRIT + SummonInfo.BASE_AGILITY * 5 + (SummonInfo.PER_CRIT[_loc3_ - 1] + SummonInfo.PER_AGILITY[_loc3_ - 1] * 5) * _loc6_;
         var _loc10_:int = SummonInfo.BASE_DEF + SummonInfo.PER_DEF[_loc3_ - 1] * _loc6_;
         var _loc11_:int = SummonInfo.BASE_HITRATE + SummonInfo.BASE_ACCURATE * 10 + (SummonInfo.PER_HITRATE[_loc3_ - 1] + SummonInfo.PER_ACCURATE[_loc3_ - 1] * 10) * _loc6_;
         var _loc12_:int = SummonInfo.BASE_DODGE + SummonInfo.BASE_AGILITY * 5 + (SummonInfo.PER_DODGE[_loc3_ - 1] + SummonInfo.PER_AGILITY[_loc3_ - 1] * 5) * _loc6_;
         var _loc13_:int = _loc7_ * (1 + (SummonInfo.MAX_GENES_HP[_loc3_ - 1] - 660) / 1000 * 1.15);
         var _loc14_:int = _loc8_ * (1 + (SummonInfo.MAX_GENES_ATK[_loc3_ - 1] - 660) / 1000 * 1.15);
         var _loc15_:int = (_loc14_ + _loc10_ / 4 + _loc9_ / 2 + _loc12_ / 2 + _loc11_ / 2 + _loc13_ / 14) * skillGene(_loc2_) / 100;
         return int(_loc15_);
      }
   }
}

