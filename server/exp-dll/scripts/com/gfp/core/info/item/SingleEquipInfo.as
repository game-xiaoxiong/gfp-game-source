package com.gfp.core.info.item
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   
   public class SingleEquipInfo
   {
      
      public var itemID:uint;
      
      public var leftTime:uint;
      
      public var type:uint = 1;
      
      public var gotTimeInSecond:uint;
      
      public var endTimeInSecond:uint;
      
      public var isEquiped:Boolean = false;
      
      public var duration:uint;
      
      private var _strengthenLV:uint;
      
      private var _level:uint;
      
      protected var _qualityLevel:uint;
      
      private var _part:int = -1;
      
      public var jewelrys:Array = [];
      
      public var gildSkillID:int;
      
      public var isOnWear:Boolean = false;
      
      public var tradeMode:int = 0;
      
      public var ronglianMode:int = 0;
      
      public var skillID:uint;
      
      public var skillRate:uint;
      
      private var _resID:uint;
      
      public var legendValue1:int;
      
      public var legendValue2:int;
      
      public var legendValue3:int;
      
      public var classType:int;
      
      public var classValue:int;
      
      private var _enchantedType:int;
      
      public var enabledMagicWeaponID:int;
      
      public var enchantedValue:int;
      
      public var enchantedValue2:int;
      
      public function SingleEquipInfo()
      {
         super();
      }
      
      public function get level() : int
      {
         return this._level = this._level || ItemXMLInfo.getUserLevel(this.itemID);
      }
      
      public function set level(param1:int) : void
      {
         this._level = param1;
      }
      
      public function isTradeable(param1:Boolean = false) : Boolean
      {
         if(this._strengthenLV >= 8)
         {
            return false;
         }
         if(this.tradeMode == 0)
         {
            return ItemXMLInfo.getTradeAble(this.itemID,param1);
         }
         return false;
      }
      
      public function isRonglianable() : Boolean
      {
         if(this.ronglianMode == 1)
         {
            return false;
         }
         return ItemXMLInfo.isRonglianable(this.itemID);
      }
      
      public function isNewForgeable() : int
      {
         if(this.ronglianMode == 1)
         {
            return 0;
         }
         return ItemXMLInfo.isNewForgeable(this.itemID);
      }
      
      public function get maxStrengthenLV() : uint
      {
         return ItemXMLInfo.isTurnBack(this.itemID) ? 15 : 12;
      }
      
      public function get strengthenLV() : uint
      {
         return this._strengthenLV;
      }
      
      public function set strengthenLV(param1:uint) : void
      {
         this._strengthenLV = param1;
      }
      
      public function set qualityLevel(param1:int) : void
      {
         this._qualityLevel = param1;
      }
      
      public function get qualityLevel() : int
      {
         if(this._qualityLevel != 0)
         {
            return this._qualityLevel;
         }
         return ItemXMLInfo.getQualityLevel(this.itemID);
      }
      
      public function set part(param1:int) : void
      {
         this._part = param1;
      }
      
      public function get part() : int
      {
         if(this._part < 1)
         {
            this._part = ItemXMLInfo.getEquipPart(this.itemID);
         }
         return this._part;
      }
      
      public function get enchantedType() : int
      {
         return this._enchantedType;
      }
      
      public function set enchantedType(param1:int) : void
      {
         if(param1 > 0 && param1 < 6)
         {
            this._enchantedType = param1;
         }
      }
      
      public function get resID() : uint
      {
         if(this._resID == 0)
         {
            this._resID = ItemXMLInfo.getResID(this.itemID);
         }
         return this._resID;
      }
      
      public function get hasInlayJewelry() : Boolean
      {
         var _loc1_:int = 0;
         while(_loc1_ < this.jewelrys.length)
         {
            if(this.jewelrys[_loc1_] > 0)
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
      
      public function clone() : SingleEquipInfo
      {
         var _loc1_:SingleEquipInfo = new SingleEquipInfo();
         _loc1_.itemID = this.itemID;
         _loc1_.leftTime = this.leftTime;
         _loc1_.type = this.type;
         _loc1_.gotTimeInSecond = this.gotTimeInSecond;
         _loc1_.endTimeInSecond = this.endTimeInSecond;
         _loc1_.isEquiped = this.isEquiped;
         _loc1_.duration = this.duration;
         _loc1_.strengthenLV = this.strengthenLV;
         _loc1_.level = this.level;
         _loc1_.qualityLevel = this.qualityLevel;
         _loc1_.jewelrys = this.jewelrys.concat();
         _loc1_.legendValue1 = this.legendValue1;
         _loc1_.legendValue2 = this.legendValue2;
         _loc1_.legendValue3 = this.legendValue3;
         _loc1_.gildSkillID = this.gildSkillID;
         _loc1_.classType = this.classType;
         _loc1_.classValue = this.classValue;
         _loc1_.ronglianMode = this.ronglianMode;
         _loc1_.tradeMode = this.tradeMode;
         return _loc1_;
      }
   }
}

