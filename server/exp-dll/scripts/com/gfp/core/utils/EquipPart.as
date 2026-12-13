package com.gfp.core.utils
{
   import com.gfp.core.info.item.SingleEquipInfo;
   import flash.utils.Dictionary;
   import org.taomee.ds.HashMap;
   
   public class EquipPart
   {
      
      public static const HEAD:int = 1;
      
      public static const NECKLACK:int = 2;
      
      public static const HAND:int = 3;
      
      public static const WEAPON:int = 4;
      
      public static const RING:int = 5;
      
      public static const CLOTH:int = 6;
      
      public static const BELT:int = 7;
      
      public static const PANTS:int = 8;
      
      public static const SHOE:int = 9;
      
      public static const DECORA:int = 10;
      
      public static const RIDE:int = 11;
      
      public static const MAGIC_WEAPON:int = 12;
      
      public static const FASHION_HEAD:int = 21;
      
      public static const FASHION_HAND:int = 22;
      
      public static const FASHION_WEAPON:int = 23;
      
      public static const FASHION_WING:int = 24;
      
      public static const FASHION_CLOTH:int = 25;
      
      public static const FASHION_BELT:int = 26;
      
      public static const FASHION_PANTS:int = 27;
      
      public static const FASHION_SHOES:int = 28;
      
      public static const FASHION_BACKGROUND:int = 29;
      
      private static var _viewDic:Dictionary = new Dictionary();
      
      private static var _defMap:HashMap = new HashMap();
      
      setup();
      
      public function EquipPart()
      {
         super();
      }
      
      private static function setup() : void
      {
         _viewDic[FASHION_HEAD] = true;
         _viewDic[FASHION_HAND] = true;
         _viewDic[FASHION_WEAPON] = true;
         _viewDic[FASHION_WING] = true;
         _viewDic[FASHION_CLOTH] = true;
         _viewDic[FASHION_BELT] = true;
         _viewDic[FASHION_PANTS] = true;
         _viewDic[FASHION_SHOES] = true;
         var _loc1_:HashMap = new HashMap();
         _loc1_.add(FASHION_HEAD,[170121,170131,170090,170001,0]);
         _loc1_.add(FASHION_HAND,[170124,170134,170091,170002,0]);
         _loc1_.add(FASHION_WEAPON,[170126,170136,170092,170003,170111,170292,170294]);
         _loc1_.add(FASHION_CLOTH,[170123,170133,170093,170004,170112,170293,170295]);
         _loc1_.add(FASHION_BELT,[170127,170137,170094,170005,0]);
         _loc1_.add(FASHION_PANTS,[170122,170132,170095,170006,0]);
         _loc1_.add(FASHION_SHOES,[170125,170135,170096,170007,0]);
         _defMap.add(1,_loc1_);
         _loc1_ = new HashMap();
         _loc1_.add(FASHION_HEAD,[270121,270131,270090,270001,0]);
         _loc1_.add(FASHION_HAND,[270124,270134,270091,270002,0]);
         _loc1_.add(FASHION_WEAPON,[270126,270136,270092,270003,270111,270292,270294]);
         _loc1_.add(FASHION_CLOTH,[270123,270133,270093,270004,270112,270293,270295]);
         _loc1_.add(FASHION_BELT,[270127,270137,270094,270005,0]);
         _loc1_.add(FASHION_PANTS,[270122,270132,270095,270006,0]);
         _loc1_.add(FASHION_SHOES,[270125,270135,270096,270007,0]);
         _defMap.add(2,_loc1_);
         _loc1_ = new HashMap();
         _loc1_.add(FASHION_HEAD,[370121,370131,370090,370001,0]);
         _loc1_.add(FASHION_HAND,[370124,370134,370091,370002,0]);
         _loc1_.add(FASHION_WEAPON,[370126,370136,370092,370003,370111,370292,370294]);
         _loc1_.add(FASHION_CLOTH,[370123,370133,370093,370004,370112,370293,370295]);
         _loc1_.add(FASHION_BELT,[370127,370137,370094,370005,0]);
         _loc1_.add(FASHION_PANTS,[370122,370132,370095,370006,0]);
         _loc1_.add(FASHION_SHOES,[370125,370135,370096,370007,0]);
         _defMap.add(3,_loc1_);
         _loc1_ = new HashMap();
         _loc1_.add(FASHION_HEAD,[470121,470131,470090,470001,0]);
         _loc1_.add(FASHION_HAND,[470124,470134,470091,470002,0]);
         _loc1_.add(FASHION_WEAPON,[470126,470136,470092,470003,470111,470292,470294]);
         _loc1_.add(FASHION_CLOTH,[470123,470133,470093,470004,470112,470293,470295]);
         _loc1_.add(FASHION_BELT,[470127,470137,470094,470005,0]);
         _loc1_.add(FASHION_PANTS,[470122,470132,470095,470006,0]);
         _loc1_.add(FASHION_SHOES,[470125,470135,470096,470007,0]);
         _defMap.add(4,_loc1_);
         _loc1_ = new HashMap();
         _loc1_.add(FASHION_HEAD,[570001,570011,570021,570031,0]);
         _loc1_.add(FASHION_HAND,[570002,570012,570022,570032,0]);
         _loc1_.add(FASHION_WEAPON,[570003,570013,570023,570033,570111,570292,570294]);
         _loc1_.add(FASHION_CLOTH,[570004,570014,570024,570034,570112,570293,570295]);
         _loc1_.add(FASHION_BELT,[570005,570015,570025,570035,0]);
         _loc1_.add(FASHION_PANTS,[570006,570016,570026,570036,0]);
         _loc1_.add(FASHION_SHOES,[570007,570017,570027,570037,0]);
         _defMap.add(5,_loc1_);
         _loc1_ = new HashMap();
         _loc1_.add(FASHION_HEAD,[670001,670011,670021,670031,0]);
         _loc1_.add(FASHION_HAND,[670002,670012,670022,670032,0]);
         _loc1_.add(FASHION_WEAPON,[670003,670013,670023,670033,670111,670292,670294]);
         _loc1_.add(FASHION_CLOTH,[670004,670014,670024,670034,670112,670293,670295]);
         _loc1_.add(FASHION_BELT,[670005,670015,670025,670035,0]);
         _loc1_.add(FASHION_PANTS,[670006,670016,670026,670036,0]);
         _loc1_.add(FASHION_SHOES,[670007,670017,670027,670037,0]);
         _defMap.add(6,_loc1_);
         _loc1_ = new HashMap();
         _loc1_.add(FASHION_WEAPON,[770001,770006,770292,770294]);
         _loc1_.add(FASHION_CLOTH,[770002,770007,770293,770295]);
         _defMap.add(7,_loc1_);
         _loc1_ = new HashMap();
         _loc1_.add(FASHION_WEAPON,[870001,870001,870292,870294]);
         _loc1_.add(FASHION_CLOTH,[870002,870002,870293,870295]);
         _defMap.add(8,_loc1_);
      }
      
      public static function getUserDeffEquiptInfo(param1:int, param2:uint = 0) : Vector.<SingleEquipInfo>
      {
         var _loc7_:SingleEquipInfo = null;
         var _loc8_:int = 0;
         var _loc3_:Array = getDefItems(param1,param2).getValues();
         var _loc4_:uint = _loc3_.length;
         var _loc5_:Vector.<SingleEquipInfo> = new Vector.<SingleEquipInfo>();
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            _loc7_ = new SingleEquipInfo();
            _loc8_ = int(_loc3_[_loc6_]);
            _loc7_.itemID = _loc8_;
            _loc5_.push(_loc7_);
            _loc6_++;
         }
         return _loc5_;
      }
      
      private static function addPlayerOrge(param1:Array, param2:HashMap) : void
      {
         var _loc3_:uint = 0;
         while(_loc3_ < param1.length)
         {
            _defMap.add(param1[_loc3_],param2);
            _loc3_++;
         }
      }
      
      public static function isView(param1:int) : Boolean
      {
         return param1 in _viewDic;
      }
      
      public static function isDefItemID(param1:uint, param2:uint) : Boolean
      {
         var _loc3_:HashMap = _defMap.getValue(param1);
         if(_loc3_)
         {
            return _loc3_.containsValue(param2);
         }
         return false;
      }
      
      public static function getDefItemID(param1:uint, param2:int, param3:uint = 0) : uint
      {
         var _loc5_:* = undefined;
         var _loc4_:HashMap = _defMap.getValue(param1);
         if(_loc4_)
         {
            _loc5_ = _loc4_.getValue(param2);
            if(_loc5_ is uint)
            {
               return _loc5_;
            }
            if(_loc5_ is Array)
            {
               return _loc5_[param3];
            }
         }
         return 0;
      }
      
      public static function getDefItems(param1:uint, param2:uint = 0) : HashMap
      {
         var defMap:HashMap = null;
         var roleType:uint = param1;
         var defType:uint = param2;
         var map:HashMap = _defMap.getValue(roleType);
         if(map)
         {
            defMap = new HashMap();
            map.forEach(function(param1:uint, param2:*):void
            {
               if(param2 is Array)
               {
                  defMap.add(param1,param2[defType]);
               }
               else
               {
                  defMap.add(param1,param2);
               }
            });
            return defMap;
         }
         return null;
      }
      
      public static function getDefFashionItems(param1:uint, param2:uint = 0) : HashMap
      {
         var _loc6_:* = undefined;
         var _loc3_:HashMap = _defMap.getValue(param1);
         if(_loc3_ == null)
         {
            return null;
         }
         var _loc4_:HashMap = new HashMap();
         var _loc5_:int = FASHION_HEAD;
         while(_loc5_ <= FASHION_SHOES)
         {
            _loc6_ = _loc3_.getValue(_loc5_);
            if(_loc6_ is Array)
            {
               _loc4_.add(_loc5_,_loc6_[param2]);
            }
            else if(_loc6_ is uint && _loc6_ != 0)
            {
               _loc4_.add(_loc5_,_loc6_);
            }
            _loc5_++;
         }
         return _loc4_;
      }
      
      public static function getDefProItems(param1:uint) : HashMap
      {
         var defMap:HashMap = null;
         var roleType:uint = param1;
         var map:HashMap = _defMap.getValue(roleType);
         if(map == null)
         {
            return null;
         }
         defMap = new HashMap();
         map.forEach(function(param1:int, param2:*):void
         {
            if(param1 < FASHION_HEAD)
            {
               defMap.add(param1,param2);
            }
         });
         return defMap;
      }
      
      public static function getAllDefItems(param1:uint) : HashMap
      {
         return _defMap.getValue(param1);
      }
   }
}

