package com.gfp.core.honor
{
   public class HonorXMLInfo
   {
      
      private static var _dataArr:Array;
      
      private static var xmlClass:Class = HonorXMLInfo_xmlClass;
      
      setup();
      
      public function HonorXMLInfo(param1:Blocker)
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc2_:XML = null;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:HonorInfo = null;
         var _loc1_:XMLList = XML(new xmlClass()).elements("node");
         _dataArr = new Array();
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = int(_loc2_.@id);
            _loc4_ = _loc2_.@name;
            _loc5_ = int(_loc2_.@honorRequired);
            _loc6_ = int(_loc2_.@levelRequired);
            _loc7_ = new HonorInfo(_loc3_,_loc4_,_loc5_,_loc6_);
            _dataArr.push(_loc7_);
         }
      }
      
      public static function getTitle(param1:int, param2:int) : String
      {
         var _loc5_:HonorInfo = null;
         var _loc3_:String = "";
         var _loc4_:int = findItem(param1,param2);
         if(_loc4_ < 0)
         {
            _loc3_ = "";
         }
         else
         {
            _loc5_ = _dataArr[_loc4_];
            _loc3_ = _loc5_.name;
         }
         return _loc3_;
      }
      
      public static function getTitleByHonorLv(param1:int) : String
      {
         var _loc4_:HonorInfo = null;
         var _loc2_:int = int(_dataArr.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _dataArr[_loc3_] as HonorInfo;
            if(_loc4_.id == param1)
            {
               return _loc4_.name;
            }
            _loc3_++;
         }
         return "";
      }
      
      private static function findItem(param1:int, param2:int) : int
      {
         var _loc6_:HonorInfo = null;
         var _loc3_:int = -1;
         var _loc4_:int = int(_dataArr.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = _dataArr[_loc5_] as HonorInfo;
            if(param1 < _loc6_.honorRequired || param2 < _loc6_.levelRequired)
            {
               break;
            }
            _loc3_ = _loc5_;
            _loc5_++;
         }
         return _loc3_;
      }
      
      public static function getCurrentLevel(param1:int, param2:int) : int
      {
         return findItem(param1,param2);
      }
      
      public static function getNextLevelProcess(param1:int, param2:int) : Number
      {
         var _loc5_:HonorInfo = null;
         var _loc6_:HonorInfo = null;
         var _loc3_:Number = 0;
         var _loc4_:int = findItem(param1,param2);
         if(_loc4_ < 0)
         {
            _loc5_ = new HonorInfo(-1,"",0,0);
         }
         else
         {
            _loc5_ = _dataArr[_loc4_] as HonorInfo;
         }
         if(_loc4_ < _dataArr.length - 1)
         {
            _loc6_ = _dataArr[_loc4_ + 1] as HonorInfo;
         }
         else
         {
            _loc6_ = _dataArr[_dataArr.length - 1] as HonorInfo;
         }
         _loc3_ = (param1 - _loc5_.honorRequired) / (_loc6_.honorRequired - _loc5_.honorRequired);
         return _loc3_ > 1 ? 1 : _loc3_;
      }
      
      public static function getCurrentHonorValue(param1:int, param2:int) : int
      {
         var _loc4_:HonorInfo = null;
         var _loc3_:int = findItem(param1,param2);
         if(_loc3_ < 0)
         {
            _loc4_ = new HonorInfo(-1,"",0,0);
         }
         else
         {
            _loc4_ = _dataArr[_loc3_] as HonorInfo;
         }
         return _loc4_.honorRequired;
      }
      
      public static function getNextHonorValue(param1:int, param2:int) : int
      {
         var _loc4_:HonorInfo = null;
         var _loc3_:int = findItem(param1,param2);
         if(_loc3_ < _dataArr.length - 1)
         {
            _loc4_ = _dataArr[_loc3_ + 1] as HonorInfo;
         }
         else
         {
            _loc4_ = _dataArr[_dataArr.length - 1] as HonorInfo;
         }
         return _loc4_.honorRequired;
      }
      
      public static function getNextStageRequiredLevel(param1:int, param2:int) : int
      {
         var _loc4_:HonorInfo = null;
         var _loc3_:int = findItem(param1,param2);
         if(_loc3_ < _dataArr.length - 1)
         {
            _loc4_ = _dataArr[_loc3_ + 1] as HonorInfo;
         }
         else
         {
            _loc4_ = _dataArr[_dataArr.length - 1] as HonorInfo;
         }
         return _loc4_.levelRequired;
      }
      
      public static function getNextStageTitle(param1:int, param2:int) : String
      {
         var _loc4_:HonorInfo = null;
         var _loc3_:int = findItem(param1,param2);
         if(_loc3_ < _dataArr.length - 1)
         {
            _loc4_ = _dataArr[_loc3_ + 1] as HonorInfo;
         }
         else
         {
            _loc4_ = _dataArr[_dataArr.length - 1] as HonorInfo;
         }
         return _loc4_.name;
      }
   }
}

class Blocker
{
   
   public function Blocker()
   {
      super();
   }
}
