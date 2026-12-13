package com.gfp.core.config.xml
{
   import com.gfp.core.Constant;
   import com.gfp.core.info.PlayerOrgeInfo;
   import com.gfp.core.info.UserInfo;
   import org.taomee.ds.HashMap;
   
   public class PlayerOrgeXMLInfo
   {
      
      private static var _dataMap:HashMap;
      
      public static const MONKEY:uint = 1;
      
      public static const RABBIT:uint = 2;
      
      public static const PANDA:uint = 3;
      
      public static const DRAGON:uint = 4;
      
      public static const TIGER:uint = 5;
      
      public static const CAT:uint = 6;
      
      private static var _xmlClass:Class = PlayerOrgeXMLInfo__xmlClass;
      
      setup();
      
      public function PlayerOrgeXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         _dataMap = new HashMap();
         parseXML(XML(new _xmlClass()));
      }
      
      private static function parseXML(param1:XML) : void
      {
         var _loc3_:XML = null;
         var _loc2_:XMLList = param1.elements("Role");
         for each(_loc3_ in _loc2_)
         {
            _dataMap.add(uint(_loc3_.@Type),new PlayerOrgeInfo(_loc3_));
         }
      }
      
      public static function getPlayerOrge(param1:uint) : Array
      {
         var _loc4_:Vector.<UserInfo> = null;
         var _loc5_:UserInfo = null;
         var _loc2_:Array = [];
         var _loc3_:PlayerOrgeInfo = _dataMap.getValue(param1);
         if(_loc3_)
         {
            _loc4_ = _loc3_.orges;
            for each(_loc5_ in _loc4_)
            {
               _loc2_.push(_loc5_.roleType);
            }
         }
         return _loc2_;
      }
      
      public static function getAllPlayerOrge() : Array
      {
         var _loc1_:Array = [];
         var _loc2_:uint = 1;
         while(_loc2_ <= Constant.ROLE_TYPE_WOLF)
         {
            _loc1_ = _loc1_.concat(getPlayerOrge(_loc2_));
            _loc2_++;
         }
         return _loc1_;
      }
      
      public static function getRoleIDByOgreID(param1:int) : int
      {
         var _loc3_:PlayerOrgeInfo = null;
         var _loc4_:Vector.<UserInfo> = null;
         var _loc5_:UserInfo = null;
         var _loc2_:uint = 1;
         while(_loc2_ <= Constant.MAX_ROLE_TYPE)
         {
            _loc3_ = _dataMap.getValue(_loc2_);
            if(_loc3_)
            {
               _loc4_ = _loc3_.orges;
               for each(_loc5_ in _loc4_)
               {
                  if(_loc5_.roleType == param1)
                  {
                     return _loc2_;
                  }
               }
            }
            _loc2_++;
         }
         return 0;
      }
      
      public static function getAllSuperPlayerOrge() : Array
      {
         var _loc3_:PlayerOrgeInfo = null;
         var _loc4_:Vector.<UserInfo> = null;
         var _loc5_:UserInfo = null;
         var _loc6_:uint = 0;
         var _loc1_:Array = [];
         var _loc2_:uint = 1;
         while(_loc2_ <= Constant.MAX_ROLE_TYPE)
         {
            _loc3_ = _dataMap.getValue(_loc2_);
            if(_loc3_)
            {
               _loc4_ = _loc3_.orges;
               for each(_loc5_ in _loc4_)
               {
                  _loc6_ = uint(_loc5_.quality);
                  if(_loc6_ == 2)
                  {
                     _loc1_.push(_loc5_.roleType);
                  }
               }
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public static function getPlayerOrgeInfo(param1:uint) : UserInfo
      {
         var _loc3_:PlayerOrgeInfo = null;
         var _loc4_:Vector.<UserInfo> = null;
         var _loc5_:UserInfo = null;
         var _loc2_:uint = 1;
         while(_loc2_ <= Constant.MAX_ROLE_TYPE)
         {
            _loc3_ = _dataMap.getValue(_loc2_);
            if(_loc3_)
            {
               _loc4_ = _loc3_.orges;
               for each(_loc5_ in _loc4_)
               {
                  if(_loc5_.roleType == param1)
                  {
                     return _loc5_;
                  }
               }
            }
            _loc2_++;
         }
         return null;
      }
      
      public static function getPlayerType(param1:uint) : uint
      {
         var _loc3_:Array = null;
         var _loc2_:int = 1;
         while(_loc2_ <= Constant.MAX_ROLE_TYPE)
         {
            _loc3_ = getPlayerOrge(_loc2_);
            if(_loc3_.indexOf(param1) != -1)
            {
               return _loc2_;
            }
            _loc2_++;
         }
         return 0;
      }
      
      public static function isPlayerOrge(param1:uint) : Boolean
      {
         var _loc2_:Array = getAllPlayerOrge();
         return _loc2_.indexOf(param1) != -1;
      }
      
      public static function isMonkey(param1:uint) : Boolean
      {
         var _loc2_:Array = getPlayerOrge(PlayerOrgeXMLInfo.MONKEY);
         return _loc2_.indexOf(param1) != -1;
      }
      
      public static function isRabbit(param1:uint) : Boolean
      {
         var _loc2_:Array = getPlayerOrge(PlayerOrgeXMLInfo.RABBIT);
         return _loc2_.indexOf(param1) != -1;
      }
      
      public static function isPanda(param1:uint) : Boolean
      {
         var _loc2_:Array = getPlayerOrge(PlayerOrgeXMLInfo.PANDA);
         return _loc2_.indexOf(param1) != -1;
      }
      
      public static function isDragon(param1:uint) : Boolean
      {
         var _loc2_:Array = getPlayerOrge(PlayerOrgeXMLInfo.DRAGON);
         return _loc2_.indexOf(param1) != -1;
      }
      
      public static function isTiger(param1:uint) : Boolean
      {
         var _loc2_:Array = getPlayerOrge(PlayerOrgeXMLInfo.TIGER);
         return _loc2_.indexOf(param1) != -1;
      }
      
      public static function isCat(param1:uint) : Boolean
      {
         var _loc2_:Array = getPlayerOrge(PlayerOrgeXMLInfo.CAT);
         return _loc2_.indexOf(param1) != -1;
      }
      
      public static function isSuperPlayerOrge(param1:uint) : Boolean
      {
         var _loc2_:Array = getAllSuperPlayerOrge();
         return _loc2_.indexOf(param1) != -1 || isTiger(param1) || isCat(param1);
      }
   }
}

