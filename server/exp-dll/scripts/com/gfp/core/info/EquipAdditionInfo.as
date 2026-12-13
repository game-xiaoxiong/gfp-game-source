package com.gfp.core.info
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.config.xml.JewelrySystemXMLInfo;
   import com.gfp.core.config.xml.SuitXMLInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.manager.WeaponGildManager;
   import com.gfp.core.utils.StrengthenNumUtil;
   import org.taomee.ds.HashMap;
   
   public class EquipAdditionInfo
   {
      
      private var _attack:uint = 0;
      
      private var _defense:uint = 0;
      
      private var _strength:uint = 0;
      
      private var _agility:uint = 0;
      
      private var _bodyQuality:uint = 0;
      
      private var _stamina:uint = 0;
      
      private var _hp:uint = 0;
      
      private var _mp:uint = 0;
      
      private var _hitRate:uint = 0;
      
      private var _dodge:uint = 0;
      
      private var _crit:uint = 0;
      
      private var _equips:Vector.<SingleEquipInfo>;
      
      public function EquipAdditionInfo()
      {
         super();
      }
      
      private static function calculateWearedNumOfSuit(param1:int, param2:UserInfo = null) : int
      {
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Vector.<int> = SuitXMLInfo.getCloths(param1);
         var _loc5_:int = int(_loc4_.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = int(_loc4_[_loc6_]);
            if(checkWearedKindOfEquip(_loc7_,param2))
            {
               _loc3_++;
            }
            _loc6_++;
         }
         return _loc3_;
      }
      
      private static function checkWearedKindOfEquip(param1:int, param2:UserInfo = null) : Boolean
      {
         var _loc5_:SingleEquipInfo = null;
         if(param2 == null)
         {
            return false;
         }
         var _loc3_:Boolean = false;
         var _loc4_:Vector.<SingleEquipInfo> = param2.clothes;
         for each(_loc5_ in _loc4_)
         {
            if(param1 == _loc5_.itemID)
            {
               return true;
            }
         }
         return _loc3_;
      }
      
      public function updateInfo(param1:Vector.<SingleEquipInfo>) : void
      {
         this.clear();
         this._equips = param1;
         this.updateEachEquipAddition(param1);
         this.calcGildAddition(param1);
         this.calcJewelleryAddition(param1);
         this.updateSuitAddition(param1);
         this.updateStrengthenAddition(param1);
      }
      
      public function updateSuitFromUserInfo(param1:UserInfo) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         while(_loc2_ < this._equips.length)
         {
            _loc3_ = int(SuitXMLInfo.getIDForItem(this._equips[_loc2_].itemID));
            if(_loc3_)
            {
               _loc4_ = calculateWearedNumOfSuit(_loc3_,param1);
               if(_loc4_)
               {
                  this.calculateEachSuitAddition(_loc3_,_loc4_);
               }
            }
            _loc2_++;
         }
      }
      
      private function updateEachEquipAddition(param1:Vector.<SingleEquipInfo>) : void
      {
         var _loc2_:SingleEquipInfo = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc10_:String = null;
         var _loc11_:String = null;
         var _loc12_:String = null;
         var _loc13_:String = null;
         var _loc14_:Array = null;
         for each(_loc2_ in param1)
         {
            _loc3_ = ItemXMLInfo.getAttack(_loc2_.itemID);
            if(_loc3_ != "" && _loc3_ != "0 0")
            {
               _loc14_ = _loc3_.split(" ");
               this._attack += uint(_loc14_[1]);
            }
            _loc4_ = ItemXMLInfo.getDefense(_loc2_.itemID);
            if(_loc4_ != "" && _loc4_ != "0")
            {
               this._defense += uint(_loc4_);
            }
            _loc5_ = ItemXMLInfo.getStrength(_loc2_.itemID);
            if(_loc5_ != "" && _loc5_ != "0")
            {
               this._strength += uint(_loc5_);
            }
            _loc6_ = ItemXMLInfo.getAgility(_loc2_.itemID);
            if(_loc6_ != "" && _loc6_ != "0")
            {
               this._agility += uint(_loc6_);
            }
            _loc7_ = ItemXMLInfo.getBodyQuality(_loc2_.itemID);
            if(_loc7_ != "" && _loc7_ != "0")
            {
               this._bodyQuality += uint(_loc7_);
            }
            _loc8_ = ItemXMLInfo.getStamina(_loc2_.itemID);
            if(_loc8_ != "" && _loc8_ != "0")
            {
               this._stamina += uint(_loc8_);
            }
            _loc9_ = ItemXMLInfo.getHPAddition(_loc2_.itemID);
            if(_loc9_ != "" && _loc9_ != "0")
            {
               this._hp += uint(_loc9_);
            }
            _loc10_ = ItemXMLInfo.getMPAddition(_loc2_.itemID);
            if(_loc10_ != "" && _loc10_ != "0")
            {
               this._mp += uint(_loc10_);
            }
            _loc11_ = ItemXMLInfo.getHitRate(_loc2_.itemID);
            if(_loc11_ != "" && _loc11_ != "0")
            {
               this._hitRate += uint(_loc11_);
            }
            _loc12_ = ItemXMLInfo.getDodge(_loc2_.itemID);
            if(_loc12_ != "" && _loc12_ != "0")
            {
               this._dodge += uint(_loc12_);
            }
            _loc13_ = ItemXMLInfo.getCrit(_loc2_.itemID);
            if(_loc13_ != "" && _loc13_ != "0")
            {
               this._crit += uint(_loc13_);
            }
         }
      }
      
      private function updateSuitAddition(param1:Vector.<SingleEquipInfo>) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:Vector.<uint> = this.getSuitIdArr(param1);
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = int(_loc2_[_loc4_]);
            _loc6_ = 1;
            if(_loc5_ != 0)
            {
               _loc7_ = _loc4_ + 1;
               while(_loc7_ < _loc3_)
               {
                  if(_loc2_[_loc7_] == _loc5_)
                  {
                     _loc6_++;
                     _loc2_[_loc7_] = 0;
                  }
                  _loc7_++;
               }
               this.calculateEachSuitAddition(_loc5_,_loc6_);
            }
            _loc4_++;
         }
      }
      
      private function getSuitIdArr(param1:Vector.<SingleEquipInfo>) : Vector.<uint>
      {
         var _loc5_:SingleEquipInfo = null;
         var _loc2_:int = int(param1.length);
         var _loc3_:Vector.<uint> = new Vector.<uint>(_loc2_,true);
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = param1[_loc4_];
            _loc3_[_loc4_] = SuitXMLInfo.getIDForItem(_loc5_.itemID);
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function calculateEachSuitAddition(param1:int, param2:int) : void
      {
         var _loc3_:Vector.<SubSuitInfo> = SuitXMLInfo.getSubSuitInfoVector(param1);
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            if(param2 >= _loc3_[_loc5_].count)
            {
               this.addSubSuitAddition(_loc3_[_loc5_]);
            }
            _loc5_++;
         }
      }
      
      private function addSubSuitAddition(param1:SubSuitInfo) : void
      {
         this._attack += param1.atk;
         this._defense += param1.def;
         this._strength += param1.strength;
         this._agility += param1.agility;
         this._bodyQuality += param1.bodyQuality;
         this._stamina += param1.stamina;
         this._hp += param1.hp;
         this._mp += param1.mp;
         this._hitRate += param1.hit;
         this._dodge += param1.dodge;
         this._crit += param1.crit;
      }
      
      private function calcGildAddition(param1:Vector.<SingleEquipInfo>) : void
      {
         var _loc5_:SingleEquipInfo = null;
         var _loc2_:Vector.<SingleEquipInfo> = this.getStrengthenArr(param1);
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _loc2_[_loc4_];
            if(_loc5_.gildSkillID > 0)
            {
               this._attack += WeaponGildManager.instance.getAddAtk(_loc5_.itemID);
            }
            _loc4_++;
         }
      }
      
      private function calcJewelleryAddition(param1:Vector.<SingleEquipInfo>) : void
      {
         var _loc5_:SingleEquipInfo = null;
         var _loc6_:int = 0;
         var _loc7_:JewelryInfo = null;
         var _loc2_:Vector.<SingleEquipInfo> = this.getStrengthenArr(param1);
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _loc2_[_loc4_];
            _loc6_ = 0;
            while(_loc6_ < _loc5_.jewelrys.length)
            {
               if(_loc5_.jewelrys[_loc6_] > 0)
               {
                  _loc7_ = JewelrySystemXMLInfo.getValue(_loc5_.jewelrys[_loc6_]);
                  if(_loc7_)
                  {
                     if(_loc7_.propertyType == 1)
                     {
                        this._attack += _loc7_.propertyValue;
                     }
                     else if(_loc7_.propertyType == 2)
                     {
                        this._defense += _loc7_.propertyValue;
                     }
                     else if(_loc7_.propertyType == 3)
                     {
                        this._dodge += _loc7_.propertyValue;
                     }
                     else if(_loc7_.propertyType == 4)
                     {
                        this._crit += _loc7_.propertyValue;
                     }
                     else if(_loc7_.propertyType == 5)
                     {
                        this._hp += _loc7_.propertyValue;
                     }
                     else if(_loc7_.propertyType == 6)
                     {
                        this._mp += _loc7_.propertyValue;
                     }
                     else if(_loc7_.propertyType == 7)
                     {
                        this._hitRate += _loc7_.propertyValue;
                     }
                  }
               }
               _loc6_++;
            }
            _loc4_++;
         }
      }
      
      private function updateStrengthenAddition(param1:Vector.<SingleEquipInfo>) : void
      {
         var _loc5_:SingleEquipInfo = null;
         var _loc6_:uint = 0;
         var _loc2_:Vector.<SingleEquipInfo> = this.getStrengthenArr(param1);
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _loc2_[_loc4_];
            _loc6_ = ItemXMLInfo.getQualityLevel(_loc5_.itemID);
            if(ItemXMLInfo.getEquipPart(_loc5_.itemID) == ItemXMLInfo.EQUIPT_PART_WEAPON)
            {
               this._attack += StrengthenNumUtil.getEquiptStrengthenAtkAdd(_loc5_);
               if(_loc6_ >= ItemXMLInfo.QUALITY_BLUE)
               {
                  this.addWeaponSubjoinAdd(_loc5_);
               }
            }
            else
            {
               this._defense += StrengthenNumUtil.getClothDefAdd(_loc5_);
               if(_loc6_ >= ItemXMLInfo.QUALITY_BLUE)
               {
                  this.addClothSubjoinAdd(_loc5_);
               }
            }
            _loc4_++;
         }
      }
      
      private function addWeaponSubjoinAdd(param1:SingleEquipInfo) : void
      {
         var _loc2_:HashMap = StrengthenNumUtil.getWeaponSubjoinAdd(param1.itemID,param1.strengthenLV);
         this._agility += _loc2_.getValue("agility");
         this._strength += _loc2_.getValue("strength");
         this._hitRate += _loc2_.getValue("hit");
      }
      
      private function addClothSubjoinAdd(param1:SingleEquipInfo) : void
      {
         var _loc2_:HashMap = StrengthenNumUtil.getClothoesSubjoinAdd(param1.itemID,param1.strengthenLV);
         this._bodyQuality += _loc2_.getValue("bodyQuality");
         this._hp += _loc2_.getValue("hp");
         this._dodge += _loc2_.getValue("dodge");
      }
      
      private function getStrengthenArr(param1:Vector.<SingleEquipInfo>) : Vector.<SingleEquipInfo>
      {
         var _loc5_:SingleEquipInfo = null;
         var _loc2_:int = int(param1.length);
         var _loc3_:Vector.<SingleEquipInfo> = new Vector.<SingleEquipInfo>();
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = param1[_loc4_];
            if(_loc5_.strengthenLV > 0)
            {
               _loc3_.push(_loc5_);
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function clear() : void
      {
         this._attack = 0;
         this._defense = 0;
         this._strength = 0;
         this._agility = 0;
         this._bodyQuality = 0;
         this._stamina = 0;
         this._hp = 0;
         this._mp = 0;
         this._hitRate = 0;
         this._dodge = 0;
         this._crit = 0;
      }
      
      public function get attack() : uint
      {
         return this._attack;
      }
      
      public function get defense() : uint
      {
         return this._defense;
      }
      
      public function get strength() : uint
      {
         return this._strength;
      }
      
      public function get agility() : uint
      {
         return this._agility;
      }
      
      public function get bodyQuality() : uint
      {
         return this._bodyQuality;
      }
      
      public function get stamina() : uint
      {
         return this._stamina;
      }
      
      public function get hp() : uint
      {
         return this._hp;
      }
      
      public function get mp() : uint
      {
         return this._mp;
      }
      
      public function get hitRate() : uint
      {
         return this._hitRate;
      }
      
      public function get dodge() : uint
      {
         return this._dodge;
      }
      
      public function get crit() : uint
      {
         return this._crit;
      }
   }
}

