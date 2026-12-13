package com.gfp.core.config.xml
{
   import com.gfp.core.info.HeroSoulConfigInfo;
   import com.gfp.core.info.fight.SkillInfo;
   import org.taomee.ds.HashMap;
   
   public class HeroSoulXMLInfo
   {
      
      private static var _soulHash:HashMap;
      
      private static var _hatchHash:HashMap;
      
      private static var _lvHash:HashMap;
      
      private static var _soulStepMap:HashMap;
      
      private static var _soulClassMap:HashMap;
      
      private static var _hatchSoulTypeMap:HashMap;
      
      private static var xmlClass:Class = HeroSoulXMLInfo_xmlClass;
      
      private static const classArr:Array = ["地系","水系","火系","风系","暗系","光系"];
      
      setup();
      
      public function HeroSoulXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc2_:XML = null;
         var _loc3_:uint = 0;
         var _loc4_:XMLList = null;
         var _loc5_:HeroSoulConfigInfo = null;
         var _loc1_:XMLList = XML(new xmlClass()).elements("Soul");
         _soulHash = new HashMap();
         _lvHash = new HashMap();
         _soulStepMap = new HashMap();
         _soulClassMap = new HashMap();
         _hatchSoulTypeMap = new HashMap();
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = uint(_loc2_.@ID);
            _loc5_ = new HeroSoulConfigInfo(_loc2_);
            _soulHash.add(_loc3_,_loc5_);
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
            addHatchSoulType(_loc3_,_loc2_.@SoulID);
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
      
      private static function addStepHash(param1:HeroSoulConfigInfo) : void
      {
         var _loc2_:Array = _soulStepMap.getValue(param1.type);
         if(_loc2_ == null)
         {
            _loc2_ = new Array();
            _soulStepMap.add(param1.type,_loc2_);
         }
         if(param1.soulType != param1.type)
         {
            _loc2_.push(param1.soulType);
         }
      }
      
      private static function addClassHash(param1:HeroSoulConfigInfo) : void
      {
         if(param1.classId <= 0)
         {
            return;
         }
         var _loc2_:Array = _soulClassMap.getValue(param1.classId);
         if(_loc2_ == null)
         {
            _loc2_ = new Array();
            _soulClassMap.add(param1.classId,_loc2_);
         }
         _loc2_.push(param1.soulType);
      }
      
      private static function addHatchSoulType(param1:int, param2:int) : void
      {
         var _loc3_:Array = _hatchSoulTypeMap.getValue(param2);
         if(_loc3_ == null)
         {
            _loc3_ = new Array();
            _hatchSoulTypeMap.add(param2,_loc3_);
         }
         _loc3_.push(param1);
      }
      
      public static function getName(param1:uint) : String
      {
         var _loc2_:HeroSoulConfigInfo = _soulHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.soulName;
         }
         return "";
      }
      
      public static function getEvolveLv(param1:uint) : uint
      {
         var _loc2_:HeroSoulConfigInfo = _soulHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.soulEvolveLv;
         }
         return 100;
      }
      
      public static function getQualityLevel(param1:uint) : uint
      {
         var _loc2_:HeroSoulConfigInfo = _soulHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.qualityLevel;
         }
         return 0;
      }
      
      public static function getGradation(param1:uint) : uint
      {
         var _loc2_:int = int(getSoulType(param1));
         if(_loc2_ == 0)
         {
            return 0;
         }
         var _loc3_:HeroSoulConfigInfo = _soulHash.getValue(_loc2_);
         if(_loc3_)
         {
            return _loc3_.gradation;
         }
         return 0;
      }
      
      public static function getSoulByGradation(param1:int, param2:int) : Array
      {
         var result:Array = null;
         var gradation:int = param1;
         var level:int = param2;
         result = [];
         _soulHash.eachValue(function(param1:HeroSoulConfigInfo):void
         {
            if(param1.gradation == gradation && param1.lv == level && param1.type == param1.soulType)
            {
               result.push(param1);
            }
         });
         return result;
      }
      
      public static function getPreID(param1:uint) : int
      {
         var _loc2_:int = int(getSoulType(param1));
         if(_loc2_ == 0)
         {
            return 0;
         }
         var _loc3_:HeroSoulConfigInfo = _soulHash.getValue(_loc2_);
         if(_loc3_)
         {
            return _loc3_.preID;
         }
         return 0;
      }
      
      public static function getHatchItems() : Array
      {
         return _hatchHash.getKeys();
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
      
      public static function getHatchSoul(param1:uint) : uint
      {
         var _loc2_:XML = _hatchHash.getValue(param1);
         if(_loc2_)
         {
            return uint(_loc2_.@SoulID);
         }
         return 0;
      }
      
      public static function getSoulType(param1:uint) : uint
      {
         var _loc2_:HeroSoulConfigInfo = _soulHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.type;
         }
         return 0;
      }
      
      public static function getLvHashById(param1:uint) : HashMap
      {
         return getLvHashByType(getSoulType(param1));
      }
      
      public static function getLvHashByType(param1:uint) : HashMap
      {
         return _lvHash.getValue(param1);
      }
      
      public static function getSkillListByType(param1:uint) : Array
      {
         var _loc2_:HeroSoulConfigInfo = _soulHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.skillList;
         }
         return [];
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
      
      public static function getSoulStepMap() : HashMap
      {
         return _soulStepMap;
      }
      
      public static function getSoulStepArrByType(param1:int) : Array
      {
         return _soulStepMap.getValue(param1);
      }
      
      public static function getAllSoulTypeArr() : Array
      {
         return _soulStepMap.getKeys();
      }
      
      public static function getSoulMainInfo(param1:int) : HeroSoulConfigInfo
      {
         var _loc2_:int = int(getSoulType(param1));
         return getSoulConfigInfoBySoulType(_loc2_);
      }
      
      public static function getSoulConfigInfoBySoulType(param1:int) : HeroSoulConfigInfo
      {
         return _soulHash.getValue(param1);
      }
      
      public static function getSoulClassArr(param1:int) : Array
      {
         return _soulClassMap.getValue(param1);
      }
      
      public static function getClassID(param1:uint) : uint
      {
         var _loc3_:HeroSoulConfigInfo = null;
         var _loc2_:uint = getSoulType(param1);
         if(_loc2_ > 0)
         {
            _loc3_ = _soulHash.getValue(_loc2_);
            if(_loc3_)
            {
               return _loc3_.classId;
            }
         }
         return 0;
      }
      
      public static function getClassValue(param1:uint) : uint
      {
         var _loc3_:HeroSoulConfigInfo = null;
         var _loc2_:uint = getSoulType(param1);
         if(_loc2_ > 0)
         {
            _loc3_ = _soulHash.getValue(_loc2_);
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
         var _loc2_:HeroSoulConfigInfo = _soulHash.getValue(param1);
         var _loc3_:int = _loc2_.classId;
         var _loc4_:int = (_loc3_ - 1) % 6;
         return classArr[_loc4_];
      }
      
      public static function getAttrTypeName(param1:uint) : String
      {
         var _loc2_:Array = ["嘲讽","分担"];
         return _loc2_[getAttrType(param1) - 4];
      }
      
      public static function getAttrType(param1:uint) : uint
      {
         var _loc2_:HeroSoulConfigInfo = _soulHash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.attrType;
         }
         return 0;
      }
      
      public static function getStageTitle(param1:int) : String
      {
         var _loc2_:Array = ["最终期","超灵期"];
         return _loc2_[getStageIndex(param1)];
      }
      
      public static function getStageIndex(param1:int) : int
      {
         return param1 % 2;
      }
      
      public static function getHatchItemArr(param1:int) : Array
      {
         return _hatchSoulTypeMap.getValue(param1);
      }
      
      public static function isSoulType(param1:int) : Boolean
      {
         return _hatchSoulTypeMap.containsKey(param1);
      }
   }
}

