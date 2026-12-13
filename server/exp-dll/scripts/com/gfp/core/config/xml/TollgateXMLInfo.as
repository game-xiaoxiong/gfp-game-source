package com.gfp.core.config.xml
{
   import com.gfp.core.info.TollgateInfo;
   import com.gfp.core.info.TollgateLimitInfo;
   import com.gfp.core.manager.MainManager;
   import flash.geom.Point;
   import org.taomee.ds.HashMap;
   
   public class TollgateXMLInfo
   {
      
      private static var _dataMap:HashMap;
      
      private static var _limitMap:HashMap;
      
      private static var _userLvLimitData:Array;
      
      private static var _mapTollgateIdMap:HashMap;
      
      private static var _normalTollgateIdMap:HashMap;
      
      private static var _hashTollgatesInMap:HashMap;
      
      public static const SPECIAL_TOLLGATE:Array = [914,910,916,921,918,927,928,929,930,932,801,908,909,926,954,977,806,809];
      
      public static const TURN_BACK_SPECIAL:Array = [117,118,119,120,121];
      
      public static const LEGEND_SPECIAL:Array = [1174,1175,1178,1181];
      
      public static const UPSIDE_GARDEN:Array = [1457,1132,1413,1442];
      
      public static const TURN_BACK_MIN:uint = 101;
      
      public static const TURN_BACK_MAX:uint = 199;
      
      private static var xmlClass:Class = TollgateXMLInfo_xmlClass;
      
      setup();
      
      public function TollgateXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc2_:XML = null;
         var _loc3_:TollgateInfo = null;
         var _loc4_:TollgateLimitInfo = null;
         _dataMap = new HashMap();
         _userLvLimitData = new Array();
         _mapTollgateIdMap = new HashMap();
         _normalTollgateIdMap = new HashMap();
         _hashTollgatesInMap = new HashMap(true);
         var _loc1_:XMLList = XML(new xmlClass()).elements("stage");
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = new TollgateInfo();
            _loc3_.initForXml(_loc2_);
            _dataMap.add(_loc3_.id,_loc3_);
            initMapTollgateIdMap(_loc3_);
            _userLvLimitData.push(_loc3_.userLv);
         }
         _limitMap = new HashMap();
         _loc1_ = XML(new xmlClass()).elements("stageLimit");
         for each(_loc2_ in _loc1_)
         {
            _loc4_ = new TollgateLimitInfo();
            _loc4_.initForXml(_loc2_);
            _limitMap.add(_loc4_.id + "_" + _loc4_.diff + "_" + _loc4_.mustUseItem,_loc4_);
         }
      }
      
      public static function getTollgateLimtInfo(param1:uint, param2:uint, param3:uint) : TollgateLimitInfo
      {
         var _loc4_:TollgateLimitInfo = _limitMap.getValue(param1 + "_" + param2 + "_" + param3);
         if(_loc4_)
         {
            return _loc4_;
         }
         _loc4_ = _limitMap.getValue(param1 + "_0_" + param3);
         if(_loc4_)
         {
            return _loc4_;
         }
         return _limitMap.getValue(param1 + "_" + 0 + "_" + 1);
      }
      
      private static function initMapTollgateIdMap(param1:TollgateInfo) : void
      {
         var _loc2_:Array = _mapTollgateIdMap.getValue(param1.rootId);
         if(_loc2_ == null)
         {
            _loc2_ = new Array();
            _mapTollgateIdMap.add(param1.rootId,_loc2_);
         }
         _loc2_.push(param1.id);
      }
      
      public static function getName(param1:uint) : String
      {
         var _loc2_:TollgateInfo = getTollgateInfoById(param1);
         if(_loc2_)
         {
            return _loc2_.name;
         }
         return "";
      }
      
      public static function getType(param1:uint) : int
      {
         var _loc2_:TollgateInfo = getTollgateInfoById(param1);
         if(_loc2_)
         {
            return _loc2_.type;
         }
         return 0;
      }
      
      public static function getMaxReviveCount(param1:int) : int
      {
         var _loc2_:TollgateInfo = getTollgateInfoById(param1);
         if(_loc2_)
         {
            return _loc2_.maxReviveCount;
         }
         return 0;
      }
      
      public static function getMinLv(param1:uint) : String
      {
         var _loc2_:TollgateInfo = getTollgateInfoById(param1);
         if(_loc2_)
         {
            return _loc2_.minLv;
         }
         return "?";
      }
      
      public static function getMaxLv(param1:uint) : String
      {
         var _loc2_:TollgateInfo = getTollgateInfoById(param1);
         if(_loc2_)
         {
            return _loc2_.maxLv;
         }
         return "?";
      }
      
      public static function getDesc(param1:uint) : String
      {
         var _loc2_:TollgateInfo = getTollgateInfoById(param1);
         if(_loc2_)
         {
            return _loc2_.desc;
         }
         return "";
      }
      
      public static function getMonsters(param1:uint) : String
      {
         var _loc2_:TollgateInfo = getTollgateInfoById(param1);
         if(_loc2_)
         {
            return _loc2_.monster;
         }
         return "";
      }
      
      public static function getTollgateByMonster(param1:String) : uint
      {
         var monster:String = param1;
         var tollgateID:uint = 0;
         _dataMap.some(function(param1:int, param2:TollgateInfo):Boolean
         {
            if(param2.monster == monster)
            {
               tollgateID = param1;
               return true;
            }
            return false;
         });
         return tollgateID;
      }
      
      public static function getStar(param1:uint) : uint
      {
         var _loc2_:TollgateInfo = getTollgateInfoById(param1);
         if(_loc2_)
         {
            return _loc2_.star;
         }
         return 0;
      }
      
      public static function getUserLv(param1:uint) : uint
      {
         var _loc2_:TollgateInfo = getTollgateInfoById(param1);
         if(_loc2_)
         {
            return _loc2_.userLv;
         }
         return 0;
      }
      
      public static function getMinDifficultStep(param1:uint) : uint
      {
         var _loc2_:TollgateInfo = getTollgateInfoById(param1);
         if(_loc2_)
         {
            return _loc2_.minDifficultStep;
         }
         return 1;
      }
      
      public static function getMaxDifficultStep(param1:uint) : uint
      {
         var _loc2_:TollgateInfo = getTollgateInfoById(param1);
         if(_loc2_)
         {
            return _loc2_.maxDifficultStep;
         }
         return 4;
      }
      
      public static function isTeamOnly(param1:uint) : Boolean
      {
         var _loc2_:TollgateInfo = getTollgateInfoById(param1);
         if(_loc2_)
         {
            return _loc2_.isTeamOnly;
         }
         return false;
      }
      
      public static function isSingleOnly(param1:uint) : Boolean
      {
         var _loc2_:TollgateInfo = getTollgateInfoById(param1);
         if(_loc2_)
         {
            return _loc2_.isSingleOnly;
         }
         return false;
      }
      
      public static function isIgnoreOtherDifficult(param1:uint) : Boolean
      {
         var _loc2_:TollgateInfo = getTollgateInfoById(param1);
         if(_loc2_)
         {
            return _loc2_.ignoreOtherDifficult;
         }
         return false;
      }
      
      public static function getMainMapAllTollgate(param1:int) : Array
      {
         var _loc2_:Array = _mapTollgateIdMap.getValue(param1);
         if(_loc2_ == null)
         {
            _loc2_ = new Array();
         }
         return _loc2_;
      }
      
      public static function getAllNomalTollgateByMapID(param1:int) : Array
      {
         var _loc3_:Array = null;
         var _loc2_:Array = _normalTollgateIdMap.getValue(param1);
         if(_loc2_ == null)
         {
            _loc3_ = _mapTollgateIdMap.getValue(param1);
            if(_loc3_ == null)
            {
               _loc2_ = new Array();
            }
            else
            {
               _loc2_ = getNormalTollgateInArr(_loc3_);
            }
            _normalTollgateIdMap.add(param1,_loc2_);
         }
         return _loc2_;
      }
      
      private static function getNormalTollgateInArr(param1:Array) : Array
      {
         var _loc3_:int = 0;
         var _loc2_:Array = new Array();
         for each(_loc3_ in param1)
         {
            if(_loc3_ < 800)
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      public static function getAllMainMapIds() : Array
      {
         return _mapTollgateIdMap.getKeys();
      }
      
      public static function getTollgateInfoById(param1:int) : TollgateInfo
      {
         return _dataMap.getValue(param1);
      }
      
      public static function getTollgateConsume(param1:int, param2:int) : int
      {
         var _loc3_:TollgateInfo = _dataMap.getValue(param1);
         return _loc3_.getConsume(param2);
      }
      
      public static function checkUnlockLimit(param1:uint) : Boolean
      {
         var lv:uint = param1;
         return _userLvLimitData.some(function(param1:uint, param2:uint, param3:Array):Boolean
         {
            if(param1 == lv)
            {
               return true;
            }
            return false;
         });
      }
      
      public static function isCanEnterSingle(param1:int) : Boolean
      {
         var _loc2_:TollgateInfo = _dataMap.getValue(param1);
         if(_loc2_.isSingleOnly && _loc2_.minDifficultStep == _loc2_.maxDifficultStep)
         {
            return true;
         }
         return false;
      }
      
      public static function isShowFightGo(param1:int) : Boolean
      {
         var _loc2_:TollgateInfo = _dataMap.getValue(param1);
         if(_loc2_.unDisplayGo)
         {
            return false;
         }
         return true;
      }
      
      public static function isDisableMagic(param1:int) : Boolean
      {
         var _loc2_:TollgateInfo = _dataMap.getValue(param1);
         if(Boolean(_loc2_) && _loc2_.disableMagic)
         {
            return true;
         }
         return false;
      }
      
      public static function isUserLvEnough(param1:int) : Boolean
      {
         if(param1 == 1132)
         {
            return getUserLv(param1) <= MainManager.actorInfo.lv;
         }
         if(MainManager.actorInfo.isTurnBack)
         {
            if(isTurnBackTollgate(param1))
            {
               return getUserLv(param1) <= MainManager.actorInfo.lv;
            }
            return true;
         }
         return getUserLv(param1) <= MainManager.actorInfo.lv;
      }
      
      public static function isCanRevie(param1:int) : Boolean
      {
         var _loc2_:TollgateInfo = getTollgateInfoById(param1);
         if(_loc2_)
         {
            return _loc2_.revive;
         }
         return false;
      }
      
      public static function getTollagtePointByTollgateID(param1:uint) : Point
      {
         var _loc2_:TollgateInfo = _dataMap.getValue(param1);
         return _loc2_.tollgatePosInMap;
      }
      
      public static function getTollagteTransPointByTollgateID(param1:uint) : Point
      {
         var _loc2_:TollgateInfo = _dataMap.getValue(param1);
         return _loc2_.tollgateTransPosInMap;
      }
      
      public static function getTollgatesInMap(param1:uint) : Array
      {
         var _loc6_:TollgateInfo = null;
         var _loc7_:uint = 0;
         var _loc8_:int = 0;
         var _loc2_:Array = _hashTollgatesInMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_;
         }
         _loc2_ = [];
         var _loc3_:Array = _dataMap.getKeys();
         var _loc4_:uint = _loc3_.length;
         var _loc5_:Array = [];
         var _loc9_:uint = 0;
         while(_loc9_ < _loc4_)
         {
            _loc6_ = _dataMap.getValue(_loc3_[_loc9_]);
            _loc7_ = _loc6_.tollgateMapID;
            if(_loc7_ == param1)
            {
               _loc2_.push(_loc6_.id);
            }
            _loc9_++;
         }
         _hashTollgatesInMap.add(param1,_loc2_);
         return _loc2_;
      }
      
      public static function getMapIDByTollgateID(param1:uint) : uint
      {
         var _loc2_:TollgateInfo = _dataMap.getValue(param1);
         return _loc2_.tollgateMapID;
      }
      
      public static function getMapInstanceId(param1:uint) : uint
      {
         var _loc2_:TollgateInfo = _dataMap.getValue(param1);
         return _loc2_.mapInstant;
      }
      
      public static function isCanUserAddHp(param1:uint) : Boolean
      {
         var _loc2_:TollgateInfo = getTollgateInfoById(param1);
         if(_loc2_)
         {
            return _loc2_.canUseAddHP;
         }
         return true;
      }
      
      public static function isCanUserAddMp(param1:uint) : Boolean
      {
         var _loc2_:TollgateInfo = getTollgateInfoById(param1);
         if(_loc2_)
         {
            return _loc2_.canUseAddMP;
         }
         return true;
      }
      
      public static function isDisabledAward(param1:uint) : Boolean
      {
         var _loc2_:TollgateInfo = getTollgateInfoById(param1);
         if(_loc2_)
         {
            return _loc2_.disabledAward;
         }
         return true;
      }
      
      public static function isTurnBackTollgate(param1:uint) : Boolean
      {
         var _loc2_:TollgateInfo = getTollgateInfoById(param1);
         if(Boolean(_loc2_) && _loc2_.onlyTurnback)
         {
            return true;
         }
         if(param1 >= 117 && param1 <= 121)
         {
            return false;
         }
         return param1 >= TURN_BACK_MIN && param1 <= TURN_BACK_MAX;
      }
      
      public static function isDiffVisible(param1:uint, param2:uint) : Boolean
      {
         return param2 <= getMaxDifficultStep(param1) + 1 && param2 > getMinDifficultStep(param1);
      }
      
      public static function isDiffAvailable(param1:uint, param2:uint) : Boolean
      {
         if(param2 == 5)
         {
            return true;
         }
         if(isStepDiff(param1))
         {
            return param2 <= MainManager.stageRecordInfo.getTollgateDifficulty(param1);
         }
         return true;
      }
      
      public static function isStepDiff(param1:uint) : Boolean
      {
         return TollgateXMLInfo.isTurnBackTollgate(param1) || !MainManager.actorInfo.isTurnBack || isSpecialTollgate(param1);
      }
      
      public static function isSpecialTollgate(param1:uint) : Boolean
      {
         return SPECIAL_TOLLGATE.indexOf(param1) != -1;
      }
      
      public static function getLandIdByTollgateID(param1:int) : int
      {
         if(SPECIAL_TOLLGATE.indexOf(param1) != -1)
         {
            return 7;
         }
         if(UPSIDE_GARDEN.indexOf(param1) != -1)
         {
            return 8;
         }
         if(TURN_BACK_SPECIAL.indexOf(param1) != -1)
         {
            return 9;
         }
         if(LEGEND_SPECIAL.indexOf(param1) != -1)
         {
            return 10;
         }
         var _loc2_:TollgateInfo = TollgateXMLInfo.getTollgateInfoById(param1);
         return MapXMLInfo.getLandIdByMapId(_loc2_.tollgateMapID);
      }
   }
}

