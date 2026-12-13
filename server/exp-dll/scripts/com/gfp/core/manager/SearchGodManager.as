package com.gfp.core.manager
{
   import com.gfp.core.config.xml.SearchGodXMLInfo;
   import com.gfp.core.info.SearchGodInfo;
   import com.gfp.core.info.SummonInfo;
   import flash.events.EventDispatcher;
   
   public class SearchGodManager
   {
      
      private static var _instance:SearchGodManager;
      
      public static var ed:EventDispatcher = new EventDispatcher();
      
      public static const CHANGE_EVENT:String = "SEARCH_CHANGE";
      
      public function SearchGodManager()
      {
         super();
      }
      
      public static function addEventListener(param1:String, param2:Function) : void
      {
         ed.addEventListener(param1,param2);
      }
      
      public static function removeEventListener(param1:String, param2:Function) : void
      {
         ed.removeEventListener(param1,param2);
      }
      
      public static function get instance() : SearchGodManager
      {
         if(!_instance)
         {
            _instance = new SearchGodManager();
         }
         return _instance;
      }
      
      public function getTotleLiang() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         while(_loc2_ < SearchGodXMLInfo.getGropNum())
         {
            if(ActivityExchangeTimesManager.getTimes(SearchGodXMLInfo.getSGInfoById(_loc2_ + 1).tSwapId) != 0)
            {
               _loc1_++;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function getTotleBiaoJi() : int
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         while(_loc2_ < SearchGodXMLInfo.getGropNum())
         {
            if(ActivityExchangeTimesManager.getTimes(SearchGodXMLInfo.getSGInfoById(_loc2_ + 1).tSwapId) != 0)
            {
               _loc1_++;
            }
            _loc3_ = 0;
            while(_loc3_ < SearchGodXMLInfo.getSGInfoById(_loc2_ + 1).childStepNum)
            {
               if(ActivityExchangeTimesManager.getTimes(SearchGodXMLInfo.getSGInfoById(_loc2_ + 1).cSummonSwapIds[_loc3_]) != 0)
               {
                  _loc1_++;
               }
               _loc3_++;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function getLiangInfos() : Vector.<SearchGodInfo>
      {
         var _loc1_:Vector.<SearchGodInfo> = new Vector.<SearchGodInfo>();
         var _loc2_:int = 0;
         while(_loc2_ < SearchGodXMLInfo.getGropNum())
         {
            if(ActivityExchangeTimesManager.getTimes(SearchGodXMLInfo.getSGInfoById(_loc2_ + 1).tSwapId) != 0)
            {
               _loc1_.push(SearchGodXMLInfo.getSGInfoById(_loc2_ + 1));
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function getAtkTotle() : int
      {
         var _loc2_:SearchGodInfo = null;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         for each(_loc2_ in SearchGodXMLInfo.getAllGroup())
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_.childStepNum)
            {
               if(ActivityExchangeTimesManager.getTimes(_loc2_.cSummonSwapIds[_loc3_]) != 0)
               {
                  _loc1_ += _loc2_.cAtkAdds[_loc3_];
               }
               _loc3_++;
            }
            if(ActivityExchangeTimesManager.getTimes(_loc2_.tSwapId) != 0)
            {
               _loc1_ += _loc2_.tAtkAdd;
            }
         }
         return _loc1_;
      }
      
      public function getHitTotle() : int
      {
         var _loc2_:SearchGodInfo = null;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         for each(_loc2_ in SearchGodXMLInfo.getAllGroup())
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_.childStepNum)
            {
               if(ActivityExchangeTimesManager.getTimes(_loc2_.cSummonSwapIds[_loc3_]) != 0)
               {
                  _loc1_ += _loc2_.cHitAdds[_loc3_];
               }
               _loc3_++;
            }
            if(ActivityExchangeTimesManager.getTimes(_loc2_.tSwapId) != 0)
            {
               _loc1_ += _loc2_.tHitAdd;
            }
         }
         return _loc1_;
      }
      
      public function getFightTotle() : int
      {
         var _loc2_:SearchGodInfo = null;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         for each(_loc2_ in SearchGodXMLInfo.getAllGroup())
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_.childStepNum)
            {
               if(ActivityExchangeTimesManager.getTimes(_loc2_.cSummonSwapIds[_loc3_]) != 0)
               {
                  _loc1_ += _loc2_.cFightValue[_loc3_];
               }
               _loc3_++;
            }
            if(ActivityExchangeTimesManager.getTimes(_loc2_.tSwapId) != 0)
            {
               _loc1_ += _loc2_.tFightValue;
            }
         }
         return _loc1_;
      }
      
      public function canGetStepAward(param1:int = -1, param2:int = -1) : Boolean
      {
         var _loc4_:SearchGodInfo = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc3_:Boolean = false;
         if(param1 < 1 || param2 < 1)
         {
            _loc3_ = false;
         }
         else
         {
            _loc4_ = SearchGodXMLInfo.getSGInfoById(param1);
            _loc5_ = SummonManager.getSummonListByType(_loc4_.cSummonTypes[param2 - 1]);
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               if((_loc5_[_loc6_] as SummonInfo).lv >= _loc4_.cSummonlvs[param2 - 1] && (_loc5_[_loc6_] as SummonInfo).curBorn >= _loc4_.cSummonBorns[param2 - 1])
               {
                  _loc3_ = true;
               }
               _loc6_++;
            }
         }
         return _loc3_;
      }
      
      public function canGetGroupAward(param1:int = -1) : Boolean
      {
         var _loc4_:int = 0;
         var _loc2_:Boolean = true;
         var _loc3_:SearchGodInfo = SearchGodXMLInfo.getSGInfoById(param1);
         if(param1 > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc3_.childStepNum)
            {
               if(!this.canGetStepAward(param1,_loc4_ + 1))
               {
                  _loc2_ = false;
                  break;
               }
               _loc4_++;
            }
         }
         else
         {
            _loc2_ = false;
         }
         return _loc2_;
      }
      
      public function needMaoPao() : Boolean
      {
         var _loc3_:int = 0;
         var _loc1_:Boolean = false;
         var _loc2_:int = 0;
         while(_loc2_ < SearchGodXMLInfo.getGropNum())
         {
            if(this.canGetGroupAward(_loc2_ + 1) && SearchGodXMLInfo.getSGInfoById(_loc2_ + 1).tSwapId > 0 && ActivityExchangeTimesManager.getTimes(SearchGodXMLInfo.getSGInfoById(_loc2_ + 1).tSwapId) == 0)
            {
               _loc1_ = true;
               break;
            }
            _loc3_ = 0;
            while(_loc3_ < SearchGodXMLInfo.getSGInfoById(_loc2_ + 1).childStepNum)
            {
               if(this.canGetStepAward(_loc2_ + 1,_loc3_ + 1) && ActivityExchangeTimesManager.getTimes(SearchGodXMLInfo.getSGInfoById(_loc2_ + 1).cSummonSwapIds[_loc3_]) == 0)
               {
                  _loc1_ = true;
                  break;
               }
               _loc3_++;
            }
            _loc2_++;
         }
         return _loc1_;
      }
   }
}

