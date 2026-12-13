package com.gfp.core.config.xml
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.info.item.ItemNorInfo;
   import com.gfp.core.info.item.LegendEquipVO;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.utils.*;
   import flash.net.registerClassAlias;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   import org.taomee.ds.HashMap;
   
   public class ItemXMLInfo
   {
      
      private static var xmllist:XMLList;
      
      private static var _fashionFightMap:Dictionary;
      
      private static var _legendEquipMap:Dictionary;
      
      private static var _cacheItemInfoArr:Array;
      
      public static const JEWELRY_CAT:uint = 11;
      
      public static const SKILLBOOK_CAT:uint = 12;
      
      public static const MEDICINE_CAT:uint = 13;
      
      public static const TASK_CAT:uint = 14;
      
      public static const SUNDRIES_CAT:uint = 15;
      
      public static const SUMMON_FOOD:uint = 16;
      
      public static const DOUBLE_EXP_BUFF:uint = 17;
      
      public static const PLANTS_SEED_CAT:uint = 18;
      
      public static const PLANTS_MANURE_CAT:uint = 19;
      
      public static const PLANTS_TOOL_CAT:uint = 20;
      
      public static const CARD_CAT:uint = 21;
      
      public static const SUMMON_GROW_CAT:uint = 22;
      
      public static const SUMMON_SKILL_CAT:uint = 23;
      
      public static const CAREER_ADD_ITEM:uint = 24;
      
      public static const SWAPACTION_ITEM:uint = 25;
      
      public static const CAT_GOD_SKILL:uint = 26;
      
      public static const CAT_USER_SKILL_SCROLL:uint = 27;
      
      public static const CAT_MAGIC_WEAPON:uint = 41;
      
      public static const MONKEY_SKILL_MIN:uint = 1200001;
      
      public static const MONKEY_SKILL_MAX:uint = 1200200;
      
      public static const RABBIT_SKILL_MIN:uint = 1200201;
      
      public static const RABBIT_SKILL_MAX:uint = 1200400;
      
      public static const PANDA_SKILL_MIN:uint = 1200401;
      
      public static const PANDA_SKILL_MAX:uint = 1200600;
      
      public static const DRAGON_SKILL_MIN:uint = 1200601;
      
      public static const DRAGON_SKILL_MAX:uint = 1200800;
      
      public static const TIGER_SKILL_MIN:uint = 1200801;
      
      public static const TIGER_SKILL_MAX:uint = 1201000;
      
      public static const CAT_SKILL_MIN:uint = 1201001;
      
      public static const CAT_SKILL_MAX:uint = 1201200;
      
      public static const HORSE_SKILL_MIN:uint = 1201201;
      
      public static const HORSE_SKILL_MAX:uint = 1201400;
      
      public static const PRODUCTION_BOOK_MIN:uint = 1550000;
      
      public static const PRODUCTION_BOOK_MAX:uint = 1559999;
      
      public static const FREE_MATERIAL_MIN:uint = 1540000;
      
      public static const FREE_MATERIAL_MAX:uint = 1549999;
      
      public static const PAY_MATERIAL_MIN:uint = 1740000;
      
      public static const PAY_MATERIAL_MAX:uint = 1749999;
      
      public static const PRODUCTION_MIN:int = 1550000;
      
      public static const PRODUCTION_MAX:int = 1559999;
      
      public static const HAOJIAO_SHOP:uint = 1303015;
      
      public static const HAOJIAO_NOR:uint = 1560004;
      
      public static const QUALITY_WHITE:int = 1;
      
      public static const QUALITY_GREEN:int = 2;
      
      public static const QUALITY_BLUE:int = 3;
      
      public static const QUALITY_PURPLE:int = 4;
      
      public static const QUALITY_SILVERY:int = 5;
      
      public static const QUALITY_GLOD:int = 6;
      
      public static const QUALITY_GOD:int = 7;
      
      public static const EQUIPT_PART_WEAPON:uint = 4;
      
      public static const REVIVE_ITEMID:int = 1302000;
      
      public static const REVIVE_FREE_ITEMID:int = 1302001;
      
      public static const FLOWER_ITEMID:int = 1700082;
      
      public static const FLOWER_FREE_ITEMID:int = 1500363;
      
      public static const SUMMON_FEED_ITEM_ARRAY:Array = [1701005,1701003,1701004,2200001,2200002,2200003,1701000,1701001,2740180,1701006];
      
      public static const SUMMON_BREAK_ITEM_ARRAY:Array = [2740228,2740229,2740230];
      
      public static const ITEM_TURN_BACKS:Array = [1700317,2740284,2741281];
      
      private static var legendEquipXMLClass:Class = ItemXMLInfo_legendEquipXMLClass;
      
      private static var _dataMap:HashMap = new HashMap();
      
      private static var resIDMap:HashMap = new HashMap();
      
      private static var secretLetterArr:Array = [1500366,1500369,1500370,1500371,1500391];
      
      private static var _subTypeMap:HashMap = new HashMap();
      
      private static var colorName:Array = ["#00CC00","#0099FF","#FF00FF","#FF6600","#FFCC00","#FF0000"];
      
      private static var itemsClass:Class = ItemXMLInfo_itemsClass;
      
      private static var fashionsFightClass:Class = ItemXMLInfo_fashionsFightClass;
      
      public function ItemXMLInfo()
      {
         super();
      }
      
      public static function setup(param1:ByteArray) : void
      {
         var _loc3_:ByteArray = null;
         var _loc5_:int = 0;
         var _loc6_:ItemNorInfo = null;
         var _loc7_:int = 0;
         var _loc2_:uint = uint(getTimer());
         registerClassAlias("com.gfp.core.info.item.ItemNorInfo",ItemNorInfo);
         var _loc4_:int = getTimer();
         if(param1 == null)
         {
            return;
         }
         param1.position = 0;
         _cacheItemInfoArr = param1.readObject();
         _loc3_ = new itemsClass();
         _loc3_.uncompress();
         _cacheItemInfoArr = _cacheItemInfoArr.concat(_loc3_.readObject() as Array);
         _loc3_.clear();
         _loc5_ = int(_cacheItemInfoArr.length);
         _loc7_ = 0;
         while(_loc7_ < _loc5_)
         {
            _loc6_ = _cacheItemInfoArr[_loc7_];
            _dataMap.add(_loc6_.id,_loc6_);
            parseSubTypeXml(_loc6_);
            _loc7_++;
         }
         _loc3_ = new fashionsFightClass();
         _loc3_.uncompress();
         _fashionFightMap = _loc3_.readObject() as Dictionary;
         parseLegendEquip(XML(new legendEquipXMLClass()));
         WebTraceLog.log("[ItemInfo]解析时间" + (getTimer() - _loc2_));
      }
      
      public static function exportByteArray(... rest) : ByteArray
      {
         var _loc2_:XML = null;
         var _loc3_:ByteArray = null;
         registerClassAlias("com.gfp.core.info.item.ItemNorInfo",ItemNorInfo);
         _cacheItemInfoArr = [];
         for each(_loc2_ in rest)
         {
            parseItemXMLList(_loc2_);
         }
         _loc3_ = new ByteArray();
         _loc3_.writeObject(_cacheItemInfoArr);
         _loc3_.compress();
         return _loc3_;
      }
      
      private static function parseLegendEquip(param1:XML) : void
      {
         var _loc3_:XML = null;
         var _loc4_:XMLList = null;
         var _loc5_:int = 0;
         var _loc6_:XML = null;
         var _loc7_:LegendEquipVO = null;
         _legendEquipMap = new Dictionary();
         var _loc2_:XMLList = param1.descendants("Attr");
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = _loc3_.descendants("Method");
            _loc5_ = int(_loc3_.@ID);
            for each(_loc6_ in _loc4_)
            {
               _loc7_ = new LegendEquipVO();
               _loc7_.id = _loc5_ + int(_loc6_.@Idx);
               _loc7_.name = _loc6_.@Name;
               _loc7_.desc = _loc6_.descript;
               _legendEquipMap[_loc7_.id] = _loc7_;
            }
         }
      }
      
      private static function parseFashionFight(param1:XML) : void
      {
         var _loc3_:XML = null;
         _fashionFightMap = new Dictionary();
         var _loc2_:XMLList = param1.descendants("Item");
         for each(_loc3_ in _loc2_)
         {
            _fashionFightMap[int(_loc3_.@ID)] = int(_loc3_.@fightValue);
         }
      }
      
      private static function parseItemXMLList(param1:XML) : void
      {
         var _loc3_:XML = null;
         var _loc4_:ItemNorInfo = null;
         var _loc2_:XMLList = param1.descendants("Item");
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = parseXmlToNorInfo(_loc3_);
            _dataMap.add(_loc4_.id,_loc4_);
            _cacheItemInfoArr.push(_loc4_);
            parseSubTypeXml(_loc4_);
         }
      }
      
      private static function parseXmlToNorInfo(param1:XML) : ItemNorInfo
      {
         var _loc2_:ItemNorInfo = new ItemNorInfo();
         _loc2_.id = parseInt(param1.@ID);
         _loc2_.name = param1.@Name;
         _loc2_.subType = parseInt(param1.@subType);
         _loc2_.legendValue1 = parseInt(param1.@EffectValue);
         _loc2_.legendValue2 = parseInt(param1.@EffectValue1);
         _loc2_.legendValue3 = parseInt(param1.@EffectValue2);
         _loc2_.summonLv = parseInt(param1.@SummonLV);
         _loc2_.summonID = parseInt(param1.@SummonID);
         _loc2_.godId = parseInt(param1.@GodId);
         _loc2_.qualityLevel = parseInt(param1.@QualityLevel);
         _loc2_.equipPart = parseInt(param1.@EquipPart);
         _loc2_.gfdTradeTax = Number(param1.@GfdTradeTax);
         _loc2_.ypTradeTax = Number(param1.@YpTradeTax);
         _loc2_.Gradation = parseInt(param1.@Gradation);
         _loc2_.ComposeNextId = parseInt(param1.@ComposeNextId);
         _loc2_.MaxLv = parseInt(param1.@MaxLv);
         _loc2_.viewLevel = param1.@viewLevel;
         _loc2_.useLv = parseInt(param1.@UseLv);
         _loc2_.price = int(param1.@Price);
         _loc2_.repairPrice = int(param1.@RepairPrice);
         _loc2_.exploitValue = int(param1.@ExploitValue);
         _loc2_.honorLevel = int(param1.@honorLevel);
         _loc2_.suitGroup = int(param1.@SuitGroup);
         _loc2_.gainMethod = int(param1.@GainMethod);
         _loc2_.sellPrice = int(param1.@SellPrice);
         _loc2_.descript = param1.descript[0];
         _loc2_.rule = param1.@Rule;
         _loc2_.atk = param1.@Atk;
         _loc2_.def = param1.@Def;
         _loc2_.duration = int(param1.@Duration);
         _loc2_.strength = param1.@Strength;
         _loc2_.agility = param1.@Agility;
         _loc2_.bodyQuality = int(param1.@BodyQuality);
         _loc2_.stamina = param1.@Stamina;
         _loc2_.hpAdtion = param1.@Hp;
         _loc2_.mpAdtion = param1.@Mp;
         _loc2_.addHp = int(param1.@AddHp);
         _loc2_.addPerHp = int(param1.@AddPerHp);
         _loc2_.addMp = int(param1.@AddMp);
         _loc2_.addPerMp = int(param1.@AddPerMp);
         _loc2_.hit = param1.@Hit;
         _loc2_.dodge = param1.@Dodge;
         _loc2_.crit = param1.@Crit;
         _loc2_.useEffect = int(param1.@UseEffect);
         _loc2_.url = param1.@url;
         _loc2_.lifeTime = int(param1.@LifeTime);
         _loc2_.hp = int(param1.@HP);
         _loc2_.pp = int(param1.@PP);
         _loc2_.fun = int(param1.@Fun);
         _loc2_.isCom = int(param1.@isCom);
         _loc2_.disabledDir = int(param1.@disabledDir);
         _loc2_.disabledStatus = int(param1.@disabledStatus);
         _loc2_.skillID = int(param1.@SkillID);
         _loc2_.publicCD = int(param1.@publicCD);
         _loc2_.cd = int(param1.@cd);
         _loc2_.play = int(param1.@Play);
         _loc2_.addPower = int(param1.@AddPower);
         _loc2_.addIQ = int(param1.@AddIQ);
         _loc2_.useAI = int(param1.@UseAI);
         _loc2_.vipOnly = int(param1.@VipOnly);
         _loc2_.vipName = param1.@VipName;
         _loc2_.isConsume = int(param1.@IsConsume);
         _loc2_.useEnergy = int(param1.@UseEnergy);
         _loc2_.sound = param1.@sound;
         _loc2_.pkFireRange = int(param1.@PkFireRange);
         _loc2_.tradable = int(param1.@Tradable);
         _loc2_.tradability = int(param1.@Tradability);
         _loc2_.isFumoable = int(param1.@FumoUnAval) != 1;
         _loc2_.isRonglianable = [1,2].indexOf(int(param1.@IsNewForgeable)) != -1;
         _loc2_.isNewForgeable = int(param1.@IsNewForgeable);
         _loc2_.classId = int(param1.@classId);
         _loc2_.classPoint = int(param1.@classValue);
         _loc2_.orangeType = int(param1.@orangeType);
         _loc2_.vipTradability = int(param1.@VipTradability);
         _loc2_.shortcut = int(param1.@Shortcut);
         _loc2_.availableMap = param1.@AvailableMap;
         _loc2_.decompose = int(param1.@decompose);
         _loc2_.dailyId = int(param1.@DailyId);
         _loc2_.swapId = int(param1.@swapId);
         _loc2_.unDrop = int(param1.@UnDrop);
         _loc2_.role = int(param1.@Role);
         _loc2_.shop = int(param1.@Shop);
         _loc2_.resID = int(param1.@resID);
         _loc2_.isCanDestory = int(param1.@isCanDestory);
         _loc2_.isCanUse = int(param1.@isCanUse);
         _loc2_.scoreExchange = param1.@ScoreExchange;
         _loc2_.batchUse = int(param1.@BatchUse);
         _loc2_.rideID = int(param1.@RideID);
         _loc2_.unStorage = int(param1.@UnStorage);
         _loc2_.equipRole = int(XML(param1.parent()).@ID);
         _loc2_.catID = uint(param1.parent().@ID);
         _loc2_.itemMax = uint(param1.parent().@Max);
         _loc2_.batSwapID = int(param1.@BatSwapID);
         _loc2_.isTurnBack = uint(param1.@Reincarnated) == 1;
         _loc2_.itemSwapID = int(param1.@ItemSwapID);
         _loc2_.itemSwapPrice = String(param1.@ItemSwapPrice);
         _loc2_.expiredTime = String(param1.@ExpiredTime);
         _loc2_.cotID = int(param1.@CotId);
         _loc2_.replace = int(param1.@Replace) == 1;
         _loc2_.SetID = int(param1.@SetID);
         _loc2_.Open = int(param1.@Open);
         return _loc2_;
      }
      
      private static function parseSubTypeXml(param1:ItemNorInfo) : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = int(param1.subType);
         if(_loc2_ > 0)
         {
            _loc3_ = _subTypeMap.getValue(_loc2_);
            if(_loc3_ == null)
            {
               _loc3_ = new Array();
               _subTypeMap.add(_loc2_,_loc3_);
            }
            _loc3_.push(int(param1.id));
         }
      }
      
      public static function getSummonHatchLv(param1:uint) : int
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.summonLv;
         }
         return -1;
      }
      
      public static function getItemInfo(param1:uint) : ItemNorInfo
      {
         return _dataMap.getValue(param1);
      }
      
      public static function getSummonID(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return uint(_loc2_.summonID);
         }
         return 0;
      }
      
      public static function getGodId(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return uint(_loc2_.godId);
         }
         return 0;
      }
      
      public static function getName(param1:uint) : String
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return String(_loc2_.name);
         }
         return "";
      }
      
      public static function getItemSwapID(param1:int) : int
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.itemSwapID;
         }
         return 0;
      }
      
      public static function getItemSwapPrice(param1:int) : String
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.itemSwapPrice;
         }
         return "";
      }
      
      public static function getEquipPart(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.equipPart;
         }
         return 0;
      }
      
      public static function getEquipRole(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.equipRole;
         }
         return 0;
      }
      
      public static function getEquipCot(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.cotID;
         }
         return 0;
      }
      
      public static function getViewLevel(param1:uint) : String
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.viewLevel;
         }
         return "";
      }
      
      public static function getExpiredTime(param1:uint) : String
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.expiredTime;
         }
         return "";
      }
      
      public static function getUserLevel(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.useLv;
         }
         return 0;
      }
      
      public static function getPrice(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.price;
         }
         return 0;
      }
      
      public static function getRepairPrice(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.repairPrice;
         }
         return 0;
      }
      
      public static function getExploitValue(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.exploitValue;
         }
         return 0;
      }
      
      public static function getHonorLevel(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.honorLevel;
         }
         return 0;
      }
      
      public static function getSuitGroup(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.suitGroup;
         }
         return 0;
      }
      
      public static function getGainMethod(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.gainMethod;
         }
         return 0;
      }
      
      public static function getSellPrice(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.sellPrice;
         }
         return 0;
      }
      
      public static function getDescription(param1:uint) : String
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.descript;
         }
         return "";
      }
      
      public static function getRule(param1:uint) : String
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.rule;
         }
         return "";
      }
      
      public static function getQualityLevel(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.qualityLevel;
         }
         return 0;
      }
      
      public static function getColorName(param1:uint) : String
      {
         var _loc2_:String = getName(param1);
         var _loc3_:int = int(getQualityLevel(param1));
         if(colorName[_loc3_])
         {
            return "<font color=\"" + colorName[_loc3_] + "\">" + _loc2_ + "</font>";
         }
         return _loc2_;
      }
      
      public static function getAttack(param1:uint) : String
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.atk;
         }
         return "";
      }
      
      public static function getDefense(param1:uint, param2:uint = 0) : String
      {
         var _loc3_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc3_)
         {
            return _loc3_.def;
         }
         return "";
      }
      
      public static function getDuration(param1:uint, param2:uint = 0) : int
      {
         var _loc3_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc3_)
         {
            return _loc3_.duration;
         }
         return 0;
      }
      
      public static function getStrength(param1:uint, param2:uint = 0) : String
      {
         var _loc3_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc3_)
         {
            return _loc3_.strength;
         }
         return "";
      }
      
      public static function getAgility(param1:uint, param2:uint = 0) : String
      {
         var _loc3_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc3_)
         {
            return _loc3_.agility;
         }
         return "";
      }
      
      public static function getBodyQuality(param1:uint, param2:uint = 0) : String
      {
         var _loc3_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc3_)
         {
            return String(_loc3_.bodyQuality);
         }
         return "";
      }
      
      public static function getGFDTradeTax(param1:uint) : Number
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.gfdTradeTax;
         }
         return 0;
      }
      
      public static function getYPTradeTax(param1:uint) : Number
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.gfdTradeTax;
         }
         return 0;
      }
      
      public static function getStamina(param1:uint, param2:uint = 0) : String
      {
         var _loc3_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc3_)
         {
            return _loc3_.stamina;
         }
         return "";
      }
      
      public static function getHPAddition(param1:uint) : String
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.hpAdtion;
         }
         return "";
      }
      
      public static function getMPAddition(param1:uint) : String
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.mpAdtion;
         }
         return "";
      }
      
      public static function getHPRecover(param1:uint) : int
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.addHp;
         }
         return 0;
      }
      
      public static function getHPPerentRecover(param1:uint) : int
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.addPerHp;
         }
         return 0;
      }
      
      public static function getMPRecover(param1:uint) : int
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.addMp;
         }
         return 0;
      }
      
      public static function getMPPerentRecover(param1:uint) : int
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.addPerMp;
         }
         return 0;
      }
      
      public static function getHitRate(param1:uint) : String
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.hit;
         }
         return "";
      }
      
      public static function getDodge(param1:uint) : String
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.dodge;
         }
         return "";
      }
      
      public static function getCrit(param1:uint) : String
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.crit;
         }
         return "";
      }
      
      public static function getUsedEffect(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.useEffect;
         }
         return 0;
      }
      
      public static function getSwfURL(param1:uint) : String
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.url + param1.toString() + ".swf";
         }
         return "";
      }
      
      public static function getPrevURL(param1:uint) : String
      {
         return getSwfURL(param1).replace(/swf\//,"prev/");
      }
      
      public static function getIconURL(param1:uint) : String
      {
         return getSwfURL(param1).replace(/swf\//,"icon/");
      }
      
      public static function getLifeTime(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.lifeTime;
         }
         return 0;
      }
      
      public static function getSetID(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.SetID;
         }
         return 0;
      }
      
      public static function getHP(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.hp;
         }
         return 0;
      }
      
      public static function getPP(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.pp;
         }
         return 0;
      }
      
      public static function getSpeed(param1:Array) : Number
      {
         return MainManager.DefSpeed;
      }
      
      public static function getFunID(param1:uint) : int
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.fun;
         }
         return 0;
      }
      
      public static function getFunIsCom(param1:uint) : Boolean
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return Boolean(_loc2_.isCom);
         }
         return false;
      }
      
      public static function isRonglianable(param1:uint) : Boolean
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.isRonglianable;
         }
         return false;
      }
      
      public static function isNewForgeable(param1:uint) : int
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.isNewForgeable;
         }
         return 0;
      }
      
      public static function isFumoable(param1:uint) : Boolean
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.isFumoable;
         }
         return false;
      }
      
      public static function getClassPointById(param1:int, param2:int) : int
      {
         var _loc3_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc3_)
         {
            if(_loc3_.classId == param2)
            {
               return _loc3_.classPoint;
            }
         }
         return 0;
      }
      
      public static function getClassId(param1:uint) : int
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.classId;
         }
         return 0;
      }
      
      public static function getOrangeType(param1:uint) : int
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.orangeType;
         }
         return 0;
      }
      
      public static function getClassPoint(param1:uint) : int
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.classPoint;
         }
         return 0;
      }
      
      public static function getDisabledDir(param1:uint) : Boolean
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return Boolean(_loc2_.disabledDir);
         }
         return false;
      }
      
      public static function getDisabledStatus(param1:uint) : Boolean
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return Boolean(_loc2_.disabledStatus);
         }
         return false;
      }
      
      public static function getCatID(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.catID;
         }
         return 0;
      }
      
      public static function getMetier(param1:uint) : String
      {
         var _loc2_:uint = getCatID(param1);
         switch(_loc2_)
         {
            case 1:
               return "职业：猴";
            case 2:
               return "职业：兔";
            case 3:
               return "职业：熊猫";
            default:
               return "";
         }
      }
      
      public static function getSkillID(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.skillID;
         }
         return 0;
      }
      
      public static function getSkillRole(param1:uint) : uint
      {
         if(param1 >= MONKEY_SKILL_MIN && param1 <= MONKEY_SKILL_MAX)
         {
            return 1;
         }
         if(param1 >= RABBIT_SKILL_MIN && param1 <= RABBIT_SKILL_MAX)
         {
            return 2;
         }
         if(param1 >= PANDA_SKILL_MIN && param1 <= PANDA_SKILL_MAX)
         {
            return 3;
         }
         if(param1 >= DRAGON_SKILL_MIN && param1 <= DRAGON_SKILL_MAX)
         {
            return 4;
         }
         if(param1 >= TIGER_SKILL_MIN && param1 <= TIGER_SKILL_MAX)
         {
            return 5;
         }
         if(param1 >= CAT_SKILL_MIN && param1 <= CAT_SKILL_MAX)
         {
            return 6;
         }
         if(param1 >= HORSE_SKILL_MIN && param1 <= HORSE_SKILL_MAX)
         {
            return 7;
         }
         return 0;
      }
      
      public static function getPublicCD(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.publicCD;
         }
         return 0;
      }
      
      public static function getCD(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.cd;
         }
         return 0;
      }
      
      public static function getPlayID(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.play;
         }
         return 0;
      }
      
      public static function getPower(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.addPower;
         }
         return 0;
      }
      
      public static function getIQ(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.addIQ;
         }
         return 0;
      }
      
      public static function getAiLevel(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.useAI;
         }
         return 0;
      }
      
      public static function getVipOnly(param1:uint) : Boolean
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return Boolean(_loc2_.vipOnly);
         }
         return false;
      }
      
      public static function getItemVipName(param1:uint) : String
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.vipName;
         }
         return "";
      }
      
      public static function getIsConsume(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.isConsume;
         }
         return 0;
      }
      
      public static function getIsSuper(param1:uint) : Boolean
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return Boolean(_loc2_.vipOnly);
         }
         return false;
      }
      
      public static function getUseEnergy(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.useEnergy;
         }
         return 0;
      }
      
      public static function getSound(param1:uint) : String
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.sound;
         }
         return "";
      }
      
      public static function getShotDis(param1:uint) : uint
      {
         var _loc3_:uint = 0;
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            if(_loc2_.pkFireRange == 0)
            {
               _loc3_ = 100;
            }
            else
            {
               _loc3_ = uint(_loc2_.pkFireRange);
            }
         }
         else
         {
            _loc3_ = 100;
         }
         return _loc3_;
      }
      
      public static function getTradeAble(param1:uint, param2:Boolean = false) : Boolean
      {
         var _loc4_:uint = 0;
         var _loc3_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc3_)
         {
            _loc4_ = uint(_loc3_.tradable);
            if(_loc4_ == 3 && param2)
            {
               return false;
            }
            if(_loc4_ == 3 && !param2)
            {
               return true;
            }
            if(_loc4_ == 0)
            {
               return false;
            }
            if(_loc4_ == 1)
            {
               return true;
            }
            if(_loc4_ == 2)
            {
               if(MainManager.actorInfo.isVip)
               {
                  return true;
               }
               return false;
            }
         }
         return false;
      }
      
      public static function getTradability(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.tradability;
         }
         return 0;
      }
      
      public static function getVipTradability(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.vipTradability;
         }
         return 0;
      }
      
      public static function getShortcutable(param1:uint) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc3_)
         {
            if(_loc3_.shortcut == 1)
            {
               _loc2_ = true;
            }
         }
         return _loc2_;
      }
      
      public static function getCurrentMapAvailable(param1:uint) : Boolean
      {
         var _loc5_:String = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:int = MapManager.mapInfo.mapType;
         var _loc3_:Boolean = false;
         var _loc4_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc4_)
         {
            _loc5_ = _loc4_.availableMap;
            if(_loc5_ == "")
            {
               return false;
            }
            _loc6_ = _loc5_.split(",");
            _loc7_ = int(_loc6_.length);
            _loc8_ = 0;
            while(_loc8_ < _loc7_)
            {
               if(_loc2_ == _loc6_[_loc8_])
               {
                  return true;
               }
               _loc8_++;
            }
         }
         return _loc3_;
      }
      
      public static function getAvailableMapTypeArr(param1:uint) : Array
      {
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:Array = new Array();
         var _loc3_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc3_)
         {
            _loc4_ = _loc3_.availableMap;
            _loc2_ = _loc4_.split(",");
            _loc5_ = int(_loc2_.length);
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               _loc2_[_loc6_] = parseInt(_loc2_[_loc6_]);
               _loc6_++;
            }
         }
         return _loc2_;
      }
      
      public static function getPvpAvailable(param1:uint) : Boolean
      {
         return getAvailableMapTypeArr(param1).indexOf(MapType.PVP) > -1;
      }
      
      public static function getDecompseAble(param1:uint) : Boolean
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.decompose != 1;
         }
         return false;
      }
      
      public static function isEquipt(param1:uint) : Boolean
      {
         var _loc2_:int = int(getCatID(param1));
         return _loc2_ == 41 || _loc2_ == 40 || _loc2_ <= JEWELRY_CAT && _loc2_ > 0;
      }
      
      public static function getDailyId(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.dailyId;
         }
         return 0;
      }
      
      public static function getSwapId(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.swapId;
         }
         return 0;
      }
      
      public static function getUnDrop(param1:uint) : Boolean
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.unDrop == 1;
         }
         return false;
      }
      
      public static function getRoleType(param1:uint) : int
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.role;
         }
         return 0;
      }
      
      public static function getComposeRoleType(param1:uint) : int
      {
         return getRoleType(param1);
      }
      
      public static function isMallItem(param1:uint) : Boolean
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return Boolean(_loc2_.shop == 1);
         }
         return false;
      }
      
      public static function isHatchItem(param1:uint) : Boolean
      {
         var _loc2_:Array = SummonXMLInfo.getHatchItems();
         return _loc2_.indexOf(param1) != -1;
      }
      
      public static function isStrengthenMaterial(param1:int) : Boolean
      {
         if(param1 >= FREE_MATERIAL_MIN && param1 <= FREE_MATERIAL_MAX)
         {
            return true;
         }
         if(param1 >= PAY_MATERIAL_MIN && param1 <= PAY_MATERIAL_MAX)
         {
            return true;
         }
         return false;
      }
      
      public static function isProduction(param1:int) : Boolean
      {
         if(param1 >= PRODUCTION_MIN && param1 <= PRODUCTION_MAX)
         {
            return true;
         }
         return false;
      }
      
      public static function isCanPutStorage(param1:int) : Boolean
      {
         if(getCatID(param1) == SKILLBOOK_CAT || getCatID(param1) == DOUBLE_EXP_BUFF || isMallItem(param1))
         {
            return false;
         }
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return Boolean(_loc2_.unStorage == 0);
         }
         return true;
      }
      
      public static function getResID(param1:int) : uint
      {
         var _loc2_:uint = resIDMap.getValue(param1);
         if(_loc2_ == 0)
         {
            _loc2_ = getResIDFromXML(param1);
         }
         return _loc2_;
      }
      
      private static function getResIDFromXML(param1:int) : uint
      {
         var _loc3_:uint = 0;
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            _loc3_ = uint(_loc2_.resID);
            _loc3_ = _loc3_ == 0 ? uint(param1) : _loc3_;
            resIDMap.add(param1,_loc3_);
            return _loc3_;
         }
         return 0;
      }
      
      public static function isSecretLetter(param1:int) : Boolean
      {
         return secretLetterArr.indexOf(param1) != -1;
      }
      
      public static function isReviveGrass(param1:int) : Boolean
      {
         if(param1 == REVIVE_FREE_ITEMID || param1 == REVIVE_ITEMID)
         {
            return true;
         }
         return false;
      }
      
      public static function parseSpecialName(param1:uint) : String
      {
         switch(param1)
         {
            case 1:
               return "功夫豆";
            case 2:
               return "经验";
            case 3:
               return "琥珀之力";
            case 4:
               return "伏魔点";
            case 5:
               return "武勋";
            case 6:
               return "双倍经验时间";
            case 7:
               return "武斗点";
            case 8:
               return "药师经验";
            case 9:
               return "宠物经验";
            case 10:
               return "侠士值";
            default:
               return "";
         }
      }
      
      public static function isCanDestory(param1:int) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.isCanDestory == 1;
         }
         return false;
      }
      
      public static function isReserve(param1:int) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.isCanDestory == 0;
         }
         return false;
      }
      
      public static function isCanUse(param1:int) : Boolean
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.isCanUse == 1;
         }
         return false;
      }
      
      public static function isCanNotUse(param1:int) : Boolean
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.isCanUse == 2;
         }
         return false;
      }
      
      public static function isScoreExChangeItem(param1:uint) : Boolean
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            if("@ScoreExchange" in _loc2_)
            {
               return true;
            }
         }
         return false;
      }
      
      public static function getScoreExChangeType(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = null;
         var _loc3_:uint = 0;
         if(isScoreExChangeItem(param1))
         {
            _loc2_ = _dataMap.getValue(param1);
            return uint(_loc2_.scoreExchange.split("|")[0]);
         }
         return 0;
      }
      
      public static function getScoreExChangeScore(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = null;
         var _loc3_:uint = 0;
         if(isScoreExChangeItem(param1))
         {
            _loc2_ = _dataMap.getValue(param1);
            return uint(_loc2_.scoreExchange.split("|")[1]);
         }
         return 0;
      }
      
      public static function isCallGodItem(param1:int) : Boolean
      {
         return isSubTypeItem(param1,ItemSubType.ITEM_SUBTYPE_CALL_GOD);
      }
      
      public static function isStrenthenStone(param1:uint) : Boolean
      {
         return isSubTypeItem(param1,ItemSubType.ITEM_EQUIP_INHERIT_STONE);
      }
      
      public static function isEscortItem(param1:uint) : Boolean
      {
         return isSubTypeItem(param1,ItemSubType.ITEM_SUBTYPE_ESCORT);
      }
      
      public static function isFreeCoin(param1:uint) : Boolean
      {
         return isSubTypeItem(param1,ItemSubType.ITEM_SUBTYPE_FREECOIN);
      }
      
      public static function isWeaponRefineItem(param1:uint) : Boolean
      {
         return isSubTypeItem(param1,ItemSubType.ITEM_WEAPON_REFINE);
      }
      
      public static function isWeaponRefineLockItem(param1:uint) : Boolean
      {
         return isSubTypeItem(param1,ItemSubType.ITEM_WEAPON_REFINE_LOCK);
      }
      
      public static function isSubTypeItem(param1:uint, param2:int) : Boolean
      {
         var _loc3_:Array = _subTypeMap.getValue(param2);
         if(_loc3_ != null)
         {
            return _loc3_.indexOf(param1) != -1;
         }
         return false;
      }
      
      public static function canBatchUse(param1:uint) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.batchUse == 1;
         }
         return false;
      }
      
      public static function getItemMax(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.itemMax;
         }
         return 99999999;
      }
      
      public static function isRideEquip(param1:uint) : Boolean
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.equipPart == 11;
         }
         return false;
      }
      
      public static function getRideID(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.rideID;
         }
         return 0;
      }
      
      public static function isAddHPMedic(param1:int) : Boolean
      {
         var _loc2_:int = int(getCatID(param1));
         if(_loc2_ == MEDICINE_CAT)
         {
            return getHPPerentRecover(param1) > 0 || getHPRecover(param1) > 0;
         }
         return false;
      }
      
      public static function isAddMPMedic(param1:int) : Boolean
      {
         var _loc2_:int = int(getCatID(param1));
         if(_loc2_ == MEDICINE_CAT)
         {
            return getMPPerentRecover(param1) > 0 || getMPRecover(param1) > 0;
         }
         return false;
      }
      
      public static function isBatSwapItem(param1:uint) : Boolean
      {
         return getBatSwapID(param1) != 0;
      }
      
      public static function getBatSwapID(param1:uint) : uint
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.batSwapID;
         }
         return 0;
      }
      
      public static function hasItem(param1:uint) : Boolean
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         return _loc2_ != null;
      }
      
      public static function getComposeId(param1:uint) : int
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         return _loc2_.ComposeNextId;
      }
      
      public static function getGradation(param1:uint) : int
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         return _loc2_.Gradation;
      }
      
      public static function getMaxLv(param1:uint) : int
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         return _loc2_.MaxLv != 0 ? _loc2_.MaxLv : 15;
      }
      
      public static function isFashionEquip(param1:uint) : Boolean
      {
         var _loc3_:uint = 0;
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            _loc3_ = uint(_loc2_.equipPart);
            return _loc3_ >= EquipPart.FASHION_HEAD && _loc3_ <= EquipPart.FASHION_BACKGROUND;
         }
         return false;
      }
      
      public static function getEquipQualitColor(param1:uint) : String
      {
         var _loc2_:Array = ["白","绿","蓝","紫","橙","金","神圣"];
         return _loc2_[param1 - 1];
      }
      
      public static function isEnchantedMaterial(param1:int) : Boolean
      {
         return param1 > 1590001 && param1 < 1591000;
      }
      
      public static function getItemActionPath(param1:uint, param2:uint) : String
      {
         var _loc3_:uint = getResID(param2);
         if(param1 == 10002 || param1 == 10003)
         {
            param1 = 10001;
         }
         if(ActionXMLInfo.getInfo(param1) != null)
         {
         }
         return ClientConfig.getItemSwf(param1,_loc3_);
      }
      
      public static function isTurnBack(param1:uint) : Boolean
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.isTurnBack;
         }
         return false;
      }
      
      public static function getLegendEquipVO(param1:int) : LegendEquipVO
      {
         return _legendEquipMap[param1];
      }
      
      public static function getSummonPromoteGrow(param1:uint) : String
      {
         switch(param1)
         {
            case 2200001:
               return "-15,30";
            case 2200002:
               return "-15,36";
            case 2200003:
               return "-6,45";
            case 1701000:
            case 1701001:
            case 1701002:
            case 1701005:
               return "15,60";
            case 1701003:
            case 1701004:
               return "45,105";
            case 1701006:
               return "15,45";
            case 2740180:
               return "9,45";
            default:
               return "0";
         }
      }
      
      public static function getSummonBreakItem(param1:uint) : uint
      {
         if(param1 > SUMMON_BREAK_ITEM_ARRAY.length)
         {
            return 0;
         }
         return SUMMON_BREAK_ITEM_ARRAY[param1 - 1];
      }
      
      public static function getFashionFight(param1:int) : int
      {
         return param1 in _fashionFightMap ? int(_fashionFightMap[param1]) : 0;
      }
      
      public static function getFashionReplace(param1:int) : Boolean
      {
         var _loc2_:ItemNorInfo = _dataMap.getValue(param1) as ItemNorInfo;
         if(_loc2_)
         {
            return _loc2_.replace;
         }
         return false;
      }
      
      public static function getEnchantedPropertyName(param1:SingleEquipInfo) : String
      {
         var _loc2_:int = param1.legendValue1;
         if(param1.part == EquipPart.WEAPON)
         {
            if(_loc2_ == EnchantType.ICE)
            {
               return "冰伤害";
            }
            if(_loc2_ == EnchantType.FIRE)
            {
               return "火伤害";
            }
            if(_loc2_ == EnchantType.POISON)
            {
               return "毒伤害";
            }
            if(_loc2_ == EnchantType.FAINT)
            {
               return "眩晕值";
            }
            if(_loc2_ == EnchantType.CRIT)
            {
               return "暴击上限";
            }
         }
         else
         {
            if(_loc2_ == EnchantType.ICE)
            {
               return "冰抗性";
            }
            if(_loc2_ == EnchantType.FIRE)
            {
               return "火抗性";
            }
            if(_loc2_ == EnchantType.POISON)
            {
               return "毒抗性";
            }
            if(_loc2_ == EnchantType.FAINT)
            {
               return "晕抗性";
            }
            if(_loc2_ == EnchantType.CRIT)
            {
               return "暴击抗性";
            }
         }
         return null;
      }
      
      public static function getEnchantedMinorPropertyName(param1:SingleEquipInfo) : String
      {
         var _loc2_:int = param1.legendValue1;
         if(param1.part == EquipPart.WEAPON)
         {
            if(_loc2_ == EnchantType.ICE)
            {
               return "冰冻值";
            }
            if(_loc2_ == EnchantType.FIRE)
            {
               return "灼烧值";
            }
            if(_loc2_ == EnchantType.POISON)
            {
               return "毒性值";
            }
            if(_loc2_ == EnchantType.FAINT)
            {
               return "减速值";
            }
            if(_loc2_ == EnchantType.CRIT)
            {
               return "脆弱值";
            }
         }
         else
         {
            if(_loc2_ == EnchantType.ICE)
            {
               return "抗冰冻";
            }
            if(_loc2_ == EnchantType.FIRE)
            {
               return "抗击飞";
            }
            if(_loc2_ == EnchantType.POISON)
            {
               return "无硬直";
            }
            if(_loc2_ == EnchantType.FAINT)
            {
               return "格挡值";
            }
            if(_loc2_ == EnchantType.CRIT)
            {
               return "反弹值";
            }
         }
         return null;
      }
      
      public static function isMagicWeapon(param1:int) : Boolean
      {
         return getCatID(param1) == CAT_MAGIC_WEAPON;
      }
   }
}

