package com.gfp.core.info
{
   public class SearchGodInfo
   {
      
      public var id:int;
      
      public var name:String;
      
      public var tSwapId:int;
      
      public var tAtkAdd:int;
      
      public var tHitAdd:int;
      
      public var tFightValue:int;
      
      private var _totleAtk:int;
      
      private var _totleHit:int;
      
      public var childStepNum:int;
      
      public var cSummonTypes:Vector.<int> = new Vector.<int>();
      
      public var cSummonBorns:Vector.<int> = new Vector.<int>();
      
      public var cSummonlvs:Vector.<int> = new Vector.<int>();
      
      public var cFightValue:Vector.<int> = new Vector.<int>();
      
      public var cSummonSwapIds:Vector.<int> = new Vector.<int>();
      
      public var cAtkAdds:Vector.<int> = new Vector.<int>();
      
      public var cHitAdds:Vector.<int> = new Vector.<int>();
      
      public function SearchGodInfo()
      {
         super();
      }
      
      public function get totleAtk() : int
      {
         var _loc1_:int = 0;
         this._totleAtk = this.tAtkAdd;
         for each(_loc1_ in this.cAtkAdds)
         {
            this._totleAtk += _loc1_;
         }
         return this._totleAtk;
      }
      
      public function get totleHit() : int
      {
         var _loc1_:int = 0;
         this._totleHit = this.tHitAdd;
         for each(_loc1_ in this.cHitAdds)
         {
            this._totleHit += _loc1_;
         }
         return this._totleHit;
      }
      
      public function initInfo(param1:XML) : void
      {
         this.id = int(param1.@id);
         this.name = param1.@name;
         this.tSwapId = int(param1.@swapId);
         this.tAtkAdd = int(param1.@tAtkAdd);
         this.tHitAdd = int(param1.@tHitAdd);
         this.tFightValue = int(param1.@tFightValue);
         this.childStepNum = param1.summon.length();
         var _loc2_:int = 0;
         while(_loc2_ < this.childStepNum)
         {
            this.cSummonTypes.push(int(param1.summon.@summonType[_loc2_]));
            this.cSummonSwapIds.push(int(param1.summon.@swapId[_loc2_]));
            this.cAtkAdds.push(int(param1.summon.@atkAdd[_loc2_]));
            this.cHitAdds.push(int(param1.summon.@hitAdd[_loc2_]));
            this.cSummonBorns.push(int(param1.summon.@born[_loc2_]));
            this.cSummonlvs.push(int(param1.summon.@lv[_loc2_]));
            this.cFightValue.push(int(param1.summon.@FightValue[_loc2_]));
            _loc2_++;
         }
      }
   }
}

