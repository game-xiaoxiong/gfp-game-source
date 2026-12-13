package com.gfp.core.info
{
   public class SummonGroupInfo
   {
      
      public var id:int;
      
      public var name:String;
      
      public var nick:String;
      
      private var _summonIds:Vector.<int>;
      
      private var _effectInfos:Vector.<SummonGroupEffectInfo>;
      
      public function SummonGroupInfo()
      {
         super();
         this._effectInfos = new Vector.<SummonGroupEffectInfo>();
         this._summonIds = new Vector.<int>();
      }
      
      public function addSummon(param1:int) : void
      {
         this._summonIds.push(param1);
      }
      
      public function getSummonIds() : Vector.<int>
      {
         return this._summonIds;
      }
      
      public function addEffectInfo(param1:SummonGroupEffectInfo) : void
      {
         this._effectInfos.push(param1);
      }
      
      public function getMinEffectCount() : int
      {
         var _loc2_:SummonGroupEffectInfo = null;
         var _loc1_:int = int.MAX_VALUE;
         for each(_loc2_ in this._effectInfos)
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
         var _loc2_:SummonGroupEffectInfo = null;
         var _loc1_:int = int.MIN_VALUE;
         for each(_loc2_ in this._effectInfos)
         {
            if(_loc2_.count > _loc1_)
            {
               _loc1_ = _loc2_.count;
            }
         }
         return _loc1_;
      }
      
      public function getMatchEffect(param1:Array) : SummonGroupEffectInfo
      {
         var _loc3_:int = 0;
         var _loc4_:SummonGroupEffectInfo = null;
         var _loc5_:SummonGroupEffectInfo = null;
         var _loc2_:int = 0;
         for each(_loc3_ in param1)
         {
            if(this._summonIds.indexOf(int(_loc3_ / 10) * 10 + 1) != -1)
            {
               _loc2_++;
            }
         }
         for each(_loc5_ in this._effectInfos)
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

