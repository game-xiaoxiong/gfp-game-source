package com.gfp.core.config.xml
{
   import com.gfp.core.info.GloryInfo;
   import com.gfp.core.info.TitleXmlInfo;
   import com.gfp.core.manager.MainManager;
   import org.taomee.ds.HashMap;
   
   public class GloryXMLInfo
   {
      
      private static var _honorMap:HashMap;
      
      private static var _titleMap:HashMap;
      
      private static var _honorBadgeTypMap:HashMap;
      
      private static var _honorTypMap:HashMap;
      
      private static var _honnorBadgeTip:HashMap;
      
      private static var _data:XML;
      
      private static var _xmlClass:Class = GloryXMLInfo__xmlClass;
      
      public static const TYPE_ADVENTRUE:uint = 1;
      
      public static const TYPE_FIGHT:uint = 2;
      
      public static const TYPE_SPECIAL:uint = 3;
      
      public static const TYPE_NEW:uint = 4;
      
      setup();
      
      public function GloryXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         _data = XML(new _xmlClass());
         _honorMap = new HashMap();
         _titleMap = new HashMap();
         _honorBadgeTypMap = new HashMap();
         _honorTypMap = new HashMap();
         _honnorBadgeTip = new HashMap();
         parseXML(_data);
         initBadgeTips();
      }
      
      private static function parseXML(param1:XML) : void
      {
         var _loc3_:XML = null;
         var _loc4_:XMLList = null;
         var _loc5_:XML = null;
         var _loc6_:XMLList = null;
         var _loc7_:XML = null;
         var _loc8_:GloryInfo = null;
         var _loc9_:TitleXmlInfo = null;
         var _loc2_:XMLList = param1.elements("Honor");
         for each(_loc3_ in _loc2_)
         {
            _loc6_ = _loc3_.elements("Item");
            for each(_loc7_ in _loc6_)
            {
               _loc8_ = new GloryInfo(_loc7_);
               _honorMap.add(_loc8_.id,_loc8_);
               addHonnorBadgeType(_loc8_);
            }
         }
         _loc4_ = param1.elements("Title");
         for each(_loc5_ in _loc4_)
         {
            _loc9_ = new TitleXmlInfo();
            _loc9_.id = int(_loc5_.@id);
            _loc9_.roleType = int(_loc5_.@roleType);
            _loc9_.type = int(_loc5_.@type);
            _loc9_.name = _loc5_.@name;
            _loc9_.Agility = int(_loc5_.@Agility);
            _loc9_.Atk = int(_loc5_.@Atk);
            _loc9_.BodyQuality = int(_loc5_.@BodyQuality);
            _loc9_.Def = int(_loc5_.@Def);
            _loc9_.desc = _loc5_.@desc;
            _loc9_.Hp = int(_loc5_.@Hp);
            _loc9_.Mp = int(_loc5_.@Mp);
            _loc9_.Stamina = int(_loc5_.@Stamina);
            _loc9_.Strength = int(_loc5_.@Strength);
            _loc9_.AddHp = _loc5_.@AddHp;
            _loc9_.AddMp = _loc5_.@AddMp;
            _loc9_.Crit = _loc5_.@Crit;
            _loc9_.Dodge = _loc5_.@Dodge;
            _loc9_.Hit = _loc5_.@Hit;
            _loc9_.effectId = _loc5_.@effectId;
            _loc9_.leftTime = _loc5_.@leftTime;
            _titleMap.add(_loc9_.id,_loc9_);
         }
      }
      
      private static function addHonnorBadgeType(param1:GloryInfo) : void
      {
         var _loc2_:int = int(param1.badgeID);
         var _loc3_:Array = _honorBadgeTypMap.getValue(_loc2_);
         if(_loc3_ == null)
         {
            _loc3_ = new Array();
            _honorBadgeTypMap.add(_loc2_,_loc3_);
         }
         _loc3_.push(param1);
      }
      
      private static function initBadgeTips() : void
      {
         _honnorBadgeTip.add(4," 金龙符，冒险类声望中的金质徽章，可增加10000声望点。");
         _honnorBadgeTip.add(3," 银龙符，冒险类声望中的银质徽章，可增加1000声望点。");
         _honnorBadgeTip.add(2," 铜龙符，冒险类声望中的铜质徽章，可增加100声望点。");
         _honnorBadgeTip.add(1," 铁龙符，冒险类声望中的铁质徽章，可增加10声望点。");
         _honnorBadgeTip.add(14," 金虎符，竞技类声望中的金质徽章，可增加10000声望点。");
         _honnorBadgeTip.add(13," 银虎符，竞技类声望中的银质徽章，可增加1000声望点。");
         _honnorBadgeTip.add(12," 铜虎符，竞技类声望中的铜质徽章，可增加100声望点。");
         _honnorBadgeTip.add(11," 铁虎符，竞技类声望中的铁质徽章，可增加10声望点。");
         _honnorBadgeTip.add(24," 金凤符，特殊类声望中的金质徽章，可增加10000声望点。");
         _honnorBadgeTip.add(23," 银凤符，特殊类声望中的银质徽章，可增加1000声望点。");
         _honnorBadgeTip.add(22," 铜凤符，特殊类声望中的铜质徽章，可增加100声望点。");
         _honnorBadgeTip.add(21," 铁凤符，特殊类声望中的铁质徽章，可增加10声望点。");
      }
      
      public static function getHonorBadgeTip(param1:int) : String
      {
         return _honnorBadgeTip.getValue(param1);
      }
      
      public static function getHonorTotalNum() : uint
      {
         return _honorMap.getKeys().length;
      }
      
      public static function getAllHonor() : Array
      {
         return _honorMap.getValues().sort(function(param1:GloryInfo, param2:GloryInfo):int
         {
            if(param1.id < param2.id)
            {
               return -1;
            }
            if(param1.id > param2.id)
            {
               return 1;
            }
            return 0;
         });
      }
      
      public static function getHonorInfo(param1:uint) : GloryInfo
      {
         return _honorMap.getValue(param1);
      }
      
      public static function getAllPoints() : uint
      {
         var point:uint = 0;
         point = 0;
         var data:Array = _honorMap.getValues();
         data.forEach(function(param1:GloryInfo, param2:int, param3:Array):void
         {
            point += param1.point;
         });
         return point;
      }
      
      public static function getHonorListByLabel(param1:uint) : Array
      {
         var _loc3_:GloryInfo = null;
         var _loc2_:Array = new Array();
         for each(_loc3_ in getAllHonor())
         {
            if(_loc3_.labelID == param1 && _loc3_.id > 300)
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      public static function getHonorListsByAwardPos(param1:int) : Array
      {
         var _loc3_:GloryInfo = null;
         var _loc2_:Array = new Array();
         for each(_loc3_ in getAllHonor())
         {
            if(_loc3_.awardPos == param1 && _loc3_.id > 300)
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      public static function getHonorListByType(param1:uint) : Array
      {
         var honorList:Array;
         var dataList:XMLList = null;
         var item:XML = null;
         var type:uint = param1;
         if(type == 0)
         {
            return getAllHonor();
         }
         honorList = _honorTypMap.getValue(type);
         if(honorList == null)
         {
            dataList = _data.Honor.(@type == type).children();
            honorList = [];
            for each(item in dataList)
            {
               honorList.push(_honorMap.getValue(uint(item.@id)));
            }
            _honorTypMap.add(type,honorList);
         }
         return honorList;
      }
      
      public static function getHonorTypeID(param1:uint) : uint
      {
         var _loc2_:GloryInfo = _honorMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.type;
         }
         return 0;
      }
      
      public static function getHonorTypeName(param1:uint) : String
      {
         var _loc2_:GloryInfo = _honorMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.typeName;
         }
         return "";
      }
      
      public static function getHonorName(param1:uint) : String
      {
         var _loc2_:GloryInfo = _honorMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.name;
         }
         return "";
      }
      
      public static function getTitleDetail(param1:uint) : TitleXmlInfo
      {
         return _titleMap.getValue(param1);
      }
      
      public static function getTitleName(param1:uint) : String
      {
         var _loc2_:TitleXmlInfo = _titleMap.getValue(param1);
         if(_loc2_)
         {
            return String(_loc2_.name);
         }
         return "";
      }
      
      public static function getTitleIdArray() : Array
      {
         return _titleMap.getKeys().sort(function(param1:uint, param2:uint):int
         {
            if(param1 < param2)
            {
               return -1;
            }
            if(param1 > param2)
            {
               return 1;
            }
            return 0;
         });
      }
      
      public static function getTitleInfoList() : Array
      {
         return _titleMap.getValues().sort(function(param1:TitleXmlInfo, param2:TitleXmlInfo):int
         {
            if(param1.id < param2.id)
            {
               return -1;
            }
            if(param1.id > param2.id)
            {
               return 1;
            }
            return 0;
         });
      }
      
      public static function getTitleTypeList(param1:int) : Array
      {
         var type:int = param1;
         var all:Array = getTitleInfoList();
         return all.filter(function(param1:TitleXmlInfo, param2:uint, param3:Array):Boolean
         {
            if(param1.type == type && (param1.roleType == 0 || param1.roleType == MainManager.actorInfo.roleType))
            {
               return true;
            }
            return false;
         });
      }
      
      public static function getHonnorListByBadgeType(param1:int) : Array
      {
         return _honorBadgeTypMap.getValue(param1);
      }
   }
}

