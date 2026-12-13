package com.gfp.core.info
{
   public class StrengthenMaterialInfo
   {
      
      private var _id:int;
      
      private var _name:String;
      
      private var _quality:String;
      
      private var _strengthenLevel:String;
      
      private var _lucky:int;
      
      private var _type:int;
      
      private var _probability:String;
      
      private var _qualityMin:uint;
      
      private var _qualityMax:uint;
      
      private var _strengthenLevelMin:uint;
      
      private var _strengthenLevelMax:uint;
      
      private var _probabilityArr:Array;
      
      private var _Reincarnated:int;
      
      public function StrengthenMaterialInfo(param1:XML)
      {
         super();
         this._id = param1.@ID;
         this._name = param1.@Name;
         this._quality = param1.@Quality;
         this._strengthenLevel = param1.@StrengthenLevel;
         this._lucky = param1.@Lucky;
         this._type = param1.@Type;
         this._probability = param1.@Probability;
         this._Reincarnated = int(param1.@Reincarnated);
         this._probabilityArr = this._probability.split(" ");
         this.initQuality();
         this.initStrengthenLevel();
      }
      
      public function get Reincarnated() : int
      {
         return this._Reincarnated;
      }
      
      public function get probabilityArr() : Array
      {
         return this._probabilityArr;
      }
      
      private function initQuality() : void
      {
         var _loc1_:Array = this._quality.split(" ");
         this._qualityMin = _loc1_[0];
         this._qualityMax = _loc1_[1];
      }
      
      private function initStrengthenLevel() : void
      {
         var _loc1_:Array = this._strengthenLevel.split(" ");
         this._strengthenLevelMin = _loc1_[0];
         this._strengthenLevelMax = _loc1_[1];
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function get type() : int
      {
         return this._type;
      }
      
      public function get qualityMin() : uint
      {
         return this._qualityMin;
      }
      
      public function get qualityMax() : uint
      {
         return this._qualityMax;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function get strengthenLevelMin() : uint
      {
         return this._strengthenLevelMin;
      }
      
      public function set strengthenLevelMin(param1:uint) : void
      {
         this._strengthenLevelMin = param1;
      }
      
      public function get strengthenLevelMax() : uint
      {
         return this._strengthenLevelMax;
      }
      
      public function set strengthenLevelMax(param1:uint) : void
      {
         this._strengthenLevelMax = param1;
      }
   }
}

