package com.gfp.core.manager
{
   import com.gfp.core.info.dailyActivity.RewardInfo;
   
   public class ShaoDangXMLInfo
   {
      
      private static var stage:Object;
      
      private static var xmlClass:Class = ShaoDangXMLInfo_xmlClass;
      
      setup();
      
      public function ShaoDangXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc2_:XML = null;
         stage = {};
         var _loc1_:XMLList = new XML(new xmlClass()).Stage;
         for each(_loc2_ in _loc1_)
         {
            stage[int(_loc2_.@StageId)] = stage[int(_loc2_.@StageId)] || [];
            stage[int(_loc2_.@StageId)][_loc2_.@Diff] = new ShaoDangStage().setUp(_loc2_);
         }
      }
      
      public static function isStageCanSD(param1:int) : Boolean
      {
         return param1 in stage;
      }
      
      public static function getSDItems(param1:int, param2:int = 1) : Array
      {
         var _loc6_:ShaoDangRoom = null;
         var _loc7_:RewardInfo = null;
         var _loc3_:Array = stage[param1];
         if(_loc3_ == null)
         {
            return [];
         }
         var _loc4_:ShaoDangStage = _manageToGetValueByKey(_loc3_,param2) as ShaoDangStage;
         var _loc5_:Array = [];
         if(_loc4_ != null)
         {
            for each(_loc6_ in _loc4_.rooms)
            {
               for each(_loc7_ in _loc6_.rewards)
               {
                  if(_loc5_.indexOf(_loc7_.id) == -1)
                  {
                     _loc5_.push(_loc7_.id);
                  }
               }
            }
         }
         return _loc5_;
      }
      
      public static function getLootRewards(param1:int, param2:int = 1) : Array
      {
         var _loc7_:ShaoDangRoom = null;
         var _loc8_:RewardInfo = null;
         var _loc3_:Array = stage[param1];
         if(_loc3_ == null)
         {
            return [];
         }
         var _loc4_:ShaoDangStage = _manageToGetValueByKey(_loc3_,param2) as ShaoDangStage;
         var _loc5_:Array = [];
         var _loc6_:Array = [];
         if(_loc4_ != null)
         {
            for each(_loc7_ in _loc4_.rooms)
            {
               for each(_loc8_ in _loc7_.rewards)
               {
                  if(_loc5_.indexOf(_loc8_.id) == -1)
                  {
                     _loc5_.push(_loc8_.id);
                     _loc6_.push(_loc8_);
                  }
               }
            }
         }
         _loc5_.length = 0;
         return _loc6_;
      }
      
      private static function _manageToGetValueByKey(param1:Array, param2:int) : *
      {
         var _loc3_:* = param1[param2];
         if(_loc3_)
         {
            return _loc3_;
         }
         var _loc4_:int = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = param1[_loc4_];
            if(_loc3_)
            {
               return _loc3_;
            }
            _loc4_++;
         }
         return null;
      }
      
      public static function getSDStage(param1:int, param2:int = 1) : ShaoDangStage
      {
         var _loc3_:Array = stage[param1];
         if(_loc3_ == null)
         {
            return null;
         }
         return _manageToGetValueByKey(_loc3_,param2) as ShaoDangStage;
      }
      
      public static function getRooms(param1:int, param2:int = 1) : Vector.<ShaoDangRoom>
      {
         var _loc5_:Vector.<ShaoDangRoom> = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:Array = stage[param1];
         if(_loc3_ == null)
         {
            return new Vector.<ShaoDangRoom>();
         }
         var _loc4_:ShaoDangStage = _manageToGetValueByKey(_loc3_,param2) as ShaoDangStage;
         if(param1 == 809)
         {
            _loc5_ = new Vector.<ShaoDangRoom>();
            _loc6_ = int(ActivityExchangeTimesManager.getTimes(5454));
            _loc7_ = 0;
            while(_loc7_ < _loc6_)
            {
               _loc5_.push(_loc4_.rooms[_loc7_]);
               _loc7_++;
            }
            return _loc5_;
         }
         if(_loc4_ == null)
         {
            return new Vector.<ShaoDangRoom>();
         }
         return _loc4_.rooms;
      }
      
      public static function getSDMonster(param1:int, param2:int, param3:int = 1) : Array
      {
         var _loc4_:Array = stage[param1];
         if(_loc4_ == null)
         {
            return [];
         }
         var _loc5_:ShaoDangStage = _manageToGetValueByKey(_loc4_,param3) as ShaoDangStage;
         if(_loc5_ == null)
         {
            return [];
         }
         return _loc5_.rooms[param2].monster;
      }
      
      public static function getTLInTollgate(param1:int, param2:int = 1) : int
      {
         var _loc3_:Array = stage[param1];
         if(_loc3_ == null)
         {
            return 0;
         }
         var _loc4_:ShaoDangStage = _manageToGetValueByKey(_loc3_,param2) as ShaoDangStage;
         if(_loc4_ == null)
         {
            return 0;
         }
         return _loc4_.hl;
      }
   }
}

