package com.gfp.core.info
{
   import com.gfp.core.info.fight.SkillInfo;
   
   public class SummonConfigInfo
   {
      
      private var _summonType:uint;
      
      private var _summonName:String;
      
      private var _evolveLv:uint;
      
      private var _skillList:Array;
      
      private var _isOver:Boolean;
      
      private var _type:uint;
      
      private var _rageSkill:uint;
      
      private var _rageSkill2:uint;
      
      private var _needItem:int;
      
      private var _needItemCount:int;
      
      private var _reviveTime:uint;
      
      private var _rare:int;
      
      private var _getWay:String;
      
      private var _desc:String;
      
      private var _classId:int;
      
      private var _classValue:int;
      
      private var _panelOffY:int;
      
      private var _panelOffX:int;
      
      private var _attrType:int;
      
      private var _gradation:int;
      
      private var _escapeTimes:int;
      
      private var _preID:int;
      
      private var _necessity:String;
      
      private var _lv:uint;
      
      private var _baseAttr:int;
      
      private var _vipBuff:uint;
      
      private var _enchantedType:uint;
      
      private var _addElemItem:Array;
      
      private var _isEquip:Boolean;
      
      private var _changeRideSpeed:int;
      
      private var _skillGene:int;
      
      public var isLegend:Boolean;
      
      public var features:Array;
      
      private var _summonFuncType:int;
      
      private var _outItemsId:int;
      
      private var _outItemsCnt:int;
      
      private var _outItemsCd:int;
      
      public var recommendSkill:int;
      
      public var acquiredSkills:Array;
      
      public var revivieTimes:int;
      
      public function SummonConfigInfo(param1:XML)
      {
         var _loc9_:Array = null;
         var _loc10_:int = 0;
         var _loc11_:XML = null;
         var _loc12_:SkillInfo = null;
         super();
         this._summonType = uint(param1.@ID);
         this._summonName = String(param1.@Name);
         this._evolveLv = uint(param1.@NextLv);
         this._isOver = uint(param1.@IsOver) == 1;
         this._type = uint(param1.@Type);
         var _loc2_:Array = String(param1.@rageSkill).split("+");
         this._rageSkill = _loc2_[0];
         this._rageSkill2 = _loc2_[1];
         var _loc3_:String = String(param1.@needItem);
         if(_loc3_ != "")
         {
            _loc9_ = _loc3_.split(" ");
            this._needItem = _loc9_[0];
            this._needItemCount = _loc9_[1];
         }
         _loc3_ = String(param1.@Feature);
         if(_loc3_ != "")
         {
            this.features = _loc3_.split(" ");
            _loc10_ = 0;
            while(_loc10_ < this.features.length)
            {
               this.features[_loc10_] = int(this.features[_loc10_]);
               _loc10_++;
            }
         }
         this._reviveTime = uint(param1.@Renascence);
         this._baseAttr = uint(param1.@BaseAttr);
         this._rare = uint(param1.@rare);
         this._classId = uint(param1.@classId);
         this._classValue = uint(param1.@classValue);
         this._getWay = String(param1.@getWay);
         this._desc = String(param1.descript);
         this._lv = uint(param1.@Lv);
         this._gradation = uint(param1.@Gradation);
         this._preID = uint(param1.@PreID);
         this._escapeTimes = int(param1.@escapetimes);
         this._necessity = String(param1.@Necessity);
         this._panelOffY = uint(param1.@panelOffY);
         this._panelOffX = uint(param1.@panelOffX);
         this._attrType = uint(param1.@AttrType);
         this._vipBuff = uint(param1.@vipBuff);
         this._isEquip = uint(param1.@isEquip) == 1;
         this._changeRideSpeed = int(param1.@ChangeRideSpeed);
         this._skillGene = int(param1.@Skillgene);
         this.revivieTimes = int(param1.@ReviveTimes);
         this.isLegend = int(param1.@Legend) == 1;
         this._skillList = new Array();
         var _loc4_:XMLList = param1.elements("Skill");
         var _loc5_:int = _loc4_.length();
         var _loc6_:int = 1;
         while(_loc6_ < _loc5_)
         {
            _loc11_ = _loc4_[_loc6_];
            _loc12_ = new SkillInfo();
            _loc12_.id = _loc11_.@ID;
            _loc12_.lv = _loc11_.@TopSkillLv;
            _loc12_.useLv = _loc11_.@NeedLv;
            _loc12_.showLv = _loc11_.@ShowLv;
            _loc12_.needLearn = int(_loc11_.@NeedLearn) == 1;
            _loc12_.replaceSKill = uint(_loc11_.@ReplaceSkill);
            _loc12_.needGene = int(_loc11_.@NeedGene);
            this._skillList.push(_loc12_);
            _loc6_++;
         }
         var _loc7_:String = param1.@Elem;
         if(_loc7_)
         {
            this._enchantedType = uint(_loc7_.split(" ")[0]);
         }
         var _loc8_:String = param1.@AddElemItem;
         if((Boolean(_loc8_)) && _loc8_.length > 0)
         {
            this._addElemItem = _loc8_.split(" ");
         }
         this._summonFuncType = parseInt(param1.@SummonType);
         this._outItemsId = parseInt(param1.@OutItemsId);
         this._outItemsCnt = parseInt(param1.@OutItemsCnt);
         this._outItemsCd = parseInt(param1.@OutItemsCd);
         _loc3_ = String(param1.@SummonSkill);
         if(_loc3_ != "")
         {
            this.acquiredSkills = _loc3_.split(" ");
            _loc10_ = 0;
            while(_loc10_ < this.acquiredSkills.length)
            {
               this.acquiredSkills[_loc10_] = int(this.acquiredSkills[_loc10_]);
               _loc10_++;
            }
         }
         else
         {
            this.acquiredSkills = [];
         }
         this.recommendSkill = int(param1.@RecommendSkill);
      }
      
      public function get reviveTime() : uint
      {
         return this._reviveTime;
      }
      
      public function get needItem() : int
      {
         return this._needItem;
      }
      
      public function get needItemCount() : int
      {
         return this._needItemCount;
      }
      
      public function get type() : uint
      {
         return this._type;
      }
      
      public function get isOver() : Boolean
      {
         return this._isOver;
      }
      
      public function get summonName() : String
      {
         return this._summonName;
      }
      
      public function get summonEvolveLv() : uint
      {
         return this._evolveLv;
      }
      
      public function get skillList() : Array
      {
         return this._skillList;
      }
      
      public function get rageSkill() : uint
      {
         return this._rageSkill;
      }
      
      public function get summonType() : uint
      {
         return this._summonType;
      }
      
      public function get rare() : int
      {
         return this._rare;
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
      
      public function get panelOffX() : int
      {
         return this._panelOffX;
      }
      
      public function get panelOffY() : int
      {
         return this._panelOffY;
      }
      
      public function get attrType() : int
      {
         return this._attrType;
      }
      
      public function set attrType(param1:int) : void
      {
         this._attrType = param1;
      }
      
      public function get baseAttr() : int
      {
         return this._baseAttr;
      }
      
      public function get escapeTimes() : int
      {
         return this._escapeTimes;
      }
      
      public function get gradation() : int
      {
         return this._gradation;
      }
      
      public function get preID() : int
      {
         return this._preID;
      }
      
      public function get necessity() : String
      {
         return this._necessity;
      }
      
      public function get enchantedType() : uint
      {
         return this._enchantedType;
      }
      
      public function get addElemItem() : Array
      {
         return this._addElemItem;
      }
      
      public function get vipBuff() : uint
      {
         return this._vipBuff;
      }
      
      public function get rageSkill2() : uint
      {
         return this._rageSkill2;
      }
      
      public function get isEquip() : Boolean
      {
         return this._isEquip;
      }
      
      public function get changeRideSpeed() : int
      {
         return this._changeRideSpeed;
      }
      
      public function get skillGene() : int
      {
         return this._skillGene;
      }
      
      public function get summonFuncType() : int
      {
         return this._summonFuncType;
      }
      
      public function get outItemsId() : int
      {
         return this._outItemsId;
      }
      
      public function get outItemsCnt() : int
      {
         return this._outItemsCnt;
      }
      
      public function get outItemsCd() : int
      {
         return this._outItemsCd;
      }
   }
}

