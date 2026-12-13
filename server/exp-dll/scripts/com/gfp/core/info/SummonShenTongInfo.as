package com.gfp.core.info
{
   import com.gfp.core.manager.SummonManager;
   
   public class SummonShenTongInfo
   {
      
      public var id:int;
      
      public var name:String;
      
      public var des:String;
      
      private var _summonIds:Vector.<int>;
      
      private var _steps:Vector.<SummonShenTongStepInfo>;
      
      public var skillValue:int;
      
      public function SummonShenTongInfo()
      {
         super();
         this._summonIds = new Vector.<int>();
         this._steps = new Vector.<SummonShenTongStepInfo>();
      }
      
      public function addSummon(param1:int) : void
      {
         this._summonIds.push(param1);
      }
      
      public function getSummonIds() : Vector.<int>
      {
         return this._summonIds;
      }
      
      public function getSteps() : Vector.<SummonShenTongStepInfo>
      {
         return this._steps;
      }
      
      public function addEffectInfo(param1:SummonShenTongStepInfo) : void
      {
         this._steps.push(param1);
      }
      
      public function getMinEffectCount() : int
      {
         var _loc2_:SummonShenTongStepInfo = null;
         var _loc1_:int = int.MAX_VALUE;
         for each(_loc2_ in this._steps)
         {
            if(_loc2_.count < _loc1_)
            {
               _loc1_ = _loc2_.count;
            }
         }
         return _loc1_;
      }
      
      public function getMaxEffectCount() : int
      {
         var _loc2_:SummonShenTongStepInfo = null;
         var _loc1_:int = int.MIN_VALUE;
         for each(_loc2_ in this._steps)
         {
            if(_loc2_.count > _loc1_)
            {
               _loc1_ = _loc2_.count;
            }
         }
         return _loc1_;
      }
      
      public function getMatchShenTong() : SummonShenTongStepInfo
      {
         var _loc3_:SummonInfo = null;
         var _loc4_:SummonShenTongStepInfo = null;
         var _loc5_:SummonShenTongStepInfo = null;
         var _loc1_:Array = SummonManager.getActorSummonInfo().summonList;
         var _loc2_:int = 0;
         for each(_loc3_ in _loc1_)
         {
            if(this._summonIds.indexOf(int(_loc3_.roleID / 10) * 10 + 1) != -1)
            {
               _loc2_++;
            }
         }
         for each(_loc5_ in this._steps)
         {
            if(_loc5_.count <= _loc2_)
            {
               if(_loc4_)
               {
                  if(_loc5_.count > _loc4_.count)
                  {
                     _loc4_ = _loc5_;
                  }
               }
               else
               {
                  _loc4_ = _loc5_;
               }
            }
         }
         return _loc4_;
      }
   }
}

