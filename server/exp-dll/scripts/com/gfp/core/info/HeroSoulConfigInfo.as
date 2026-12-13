package com.gfp.core.info
{
   import com.gfp.core.info.fight.SkillInfo;
   
   public class HeroSoulConfigInfo
   {
      
      private var _soulType:uint;
      
      private var _soulName:String;
      
      private var _evolveLv:uint;
      
      private var _skillList:Array;
      
      private var _type:uint;
      
      private var _getWay:String;
      
      private var _desc:String;
      
      private var _classId:int;
      
      private var _classValue:int;
      
      private var _attrType:int;
      
      private var _gradation:int;
      
      private var _preID:int;
      
      private var _lv:uint;
      
      public var qualityLevel:int;
      
      public var fightPower:int;
      
      public var features:Array;
      
      public function HeroSoulConfigInfo(param1:XML)
      {
         var _loc7_:int = 0;
         var _loc8_:XML = null;
         var _loc9_:SkillInfo = null;
         super();
         this._soulType = uint(param1.@ID);
         this._soulName = String(param1.@Name);
         this._evolveLv = uint(param1.@NextLv);
         this._type = uint(param1.@Type);
         var _loc2_:Array = String(param1.@rageSkill).split("+");
         var _loc3_:String = String(param1.@Feature);
         if(_loc3_ != "")
         {
            this.features = _loc3_.split(" ");
            _loc7_ = 0;
            while(_loc7_ < this.features.length)
            {
               this.features[_loc7_] = int(this.features[_loc7_]);
               _loc7_++;
            }
         }
         this.fightPower = uint(param1.@FightValue);
         this._classId = uint(param1.@classId);
         this._classValue = uint(param1.@classValue);
         this._getWay = String(param1.@getWay);
         this._desc = String(param1.descript);
         this._lv = uint(param1.@Lv);
         this._gradation = uint(param1.@Gradation);
         this._preID = uint(param1.@PreID);
         this._attrType = uint(param1.@AttrType);
         this.qualityLevel = uint(param1.@QualityLevel);
         this._skillList = new Array();
         var _loc4_:XMLList = param1.elements("Skill");
         var _loc5_:int = _loc4_.length();
         var _loc6_:int = 1;
         while(_loc6_ < _loc5_)
         {
            _loc8_ = _loc4_[_loc6_];
            _loc9_ = new SkillInfo();
            _loc9_.id = _loc8_.@ID;
            _loc9_.lv = _loc8_.@TopSkillLv;
            _loc9_.useLv = _loc8_.@NeedLv;
            _loc9_.showLv = _loc8_.@ShowLv;
            _loc9_.needLearn = int(_loc8_.@NeedLearn) == 1;
            _loc9_.replaceSKill = uint(_loc8_.@ReplaceSkill);
            _loc9_.needGene = int(_loc8_.@NeedGene);
            this._skillList.push(_loc9_);
            _loc6_++;
         }
      }
      
      public function get type() : uint
      {
         return this._type;
      }
      
      public function get soulName() : String
      {
         return this._soulName;
      }
      
      public function get soulEvolveLv() : uint
      {
         return this._evolveLv;
      }
      
      public function get skillList() : Array
      {
         return this._skillList;
      }
      
      public function get soulType() : uint
      {
         return this._soulType;
      }
      
      public function get getWay() : String
      {
         return this._getWay;
      }
      
      public function get desc() : String
      {
         return this._desc;
      }
      
      public function get classId() : int
      {
         return this._classId;
      }
      
      public function get classValue() : int
      {
         return this._classValue;
      }
      
      public function get lv() : uint
      {
         return this._lv;
      }
      
      public function get attrType() : int
      {
         return this._attrType;
      }
      
      public function set attrType(param1:int) : void
      {
         this._attrType = param1;
      }
      
      public function get gradation() : int
      {
         return this._gradation;
      }
      
      public function get preID() : int
      {
         return this._preID;
      }
   }
}

