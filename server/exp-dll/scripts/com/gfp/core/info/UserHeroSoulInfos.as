package com.gfp.core.info
{
   import com.gfp.core.config.xml.HeroSoulXMLInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.utils.SummonStateType;
   import flash.utils.IDataInput;
   
   public class UserHeroSoulInfos
   {
      
      private var _masterID:uint;
      
      private var _soulList:Array;
      
      private var _soulStorageList:Array = [];
      
      private var _soulBagList:Array = [];
      
      private var _selectedHeroSoulInfo:HeroSoulInfo;
      
      private var _currentHeroSoulInfo:HeroSoulInfo;
      
      private var _fightHeroSoulInfo:HeroSoulInfo;
      
      public function UserHeroSoulInfos(param1:uint)
      {
         super();
         this._masterID = param1;
         this._soulList = [];
         this._currentHeroSoulInfo = null;
      }
      
      public function initSelectedSoul() : void
      {
         var _loc1_:HeroSoulInfo = null;
         for each(_loc1_ in this.soulList)
         {
            if(_loc1_.state == SummonStateType.STATE_BATTLE_FOLLOW || _loc1_.state == 3)
            {
               this._selectedHeroSoulInfo = _loc1_;
               this._currentHeroSoulInfo = _loc1_;
            }
         }
      }
      
      public function readForActorLogin(param1:IDataInput) : void
      {
         var _loc3_:HeroSoulInfo = null;
         var _loc2_:uint = param1.readUnsignedShort();
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = new HeroSoulInfo();
            _loc3_.readForLogin(param1);
            _loc4_++;
         }
         if(_loc2_ == 1)
         {
            this._selectedHeroSoulInfo = _loc3_;
            if(this._selectedHeroSoulInfo.bFollow)
            {
               this._currentHeroSoulInfo = this._selectedHeroSoulInfo;
            }
         }
      }
      
      public function changeSelected(param1:uint, param2:int = 1) : void
      {
         var _loc5_:HeroSoulInfo = null;
         if(param1 == 0)
         {
            if(this._selectedHeroSoulInfo)
            {
               this._selectedHeroSoulInfo.state = SummonStateType.STATE_BAG;
            }
            if(this._currentHeroSoulInfo)
            {
               this._currentHeroSoulInfo.state = SummonStateType.STATE_BAG;
            }
            this._selectedHeroSoulInfo = this._currentHeroSoulInfo = null;
            return;
         }
         var _loc3_:uint = this._soulList.length;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = this._soulList[_loc4_];
            if(_loc5_.uniqueID == param1)
            {
               if(this._selectedHeroSoulInfo)
               {
                  this._selectedHeroSoulInfo.state = SummonStateType.STATE_BAG;
               }
               if(this._currentHeroSoulInfo)
               {
                  this._currentHeroSoulInfo.state = SummonStateType.STATE_BAG;
               }
               _loc5_.state = param2;
               this._selectedHeroSoulInfo = _loc5_;
               this._currentHeroSoulInfo = _loc5_;
               break;
            }
            _loc4_++;
         }
      }
      
      public function changeHomeStage(param1:uint, param2:int) : void
      {
         var _loc5_:HeroSoulInfo = null;
         var _loc3_:uint = this._soulList.length;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = this._soulList[_loc4_];
            if(_loc5_.uniqueID == param1)
            {
               _loc5_.state = param2;
               break;
            }
            _loc4_++;
         }
      }
      
      public function updateMapUserSoul(param1:HeroSoulInfo) : void
      {
         var _loc5_:HeroSoulInfo = null;
         var _loc2_:uint = this._soulList.length;
         var _loc3_:Boolean = false;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = this._soulList[_loc4_];
            if(_loc5_.uniqueID == param1.uniqueID)
            {
               _loc3_ = true;
            }
            _loc4_++;
         }
         if(!_loc3_)
         {
            this._soulList.push(param1);
         }
         this._selectedHeroSoulInfo = param1;
         this._currentHeroSoulInfo = param1;
      }
      
      private function updateSoulList(param1:HeroSoulInfo) : void
      {
         var _loc5_:HeroSoulInfo = null;
         var _loc2_:int = int(this._soulList.length);
         var _loc3_:Boolean = false;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = this._soulList[_loc4_];
            if(_loc5_.uniqueID == param1.uniqueID)
            {
               _loc5_.lv = param1.lv;
               _loc5_.hp = param1.hp;
               _loc5_.hpMax = param1.hpMax;
               _loc5_.mp = param1.mp;
               _loc5_.mpMax = param1.mpMax;
               _loc3_ = true;
               break;
            }
            _loc4_++;
         }
         if(!_loc3_)
         {
            if(param1.masterID == MainManager.actorID)
            {
               param1.state = SummonStateType.STATE_HELP;
            }
            else
            {
               this._soulList.push(param1);
            }
         }
      }
      
      public function addBornInfo(param1:HeroSoulInfo) : void
      {
         this._soulList.push(param1);
         if(this._selectedHeroSoulInfo == null)
         {
            this._selectedHeroSoulInfo = param1;
            this._currentHeroSoulInfo = param1;
         }
      }
      
      public function updateForEvolve(param1:uint, param2:uint, param3:Array) : void
      {
         var _loc4_:HeroSoulInfo = this.getHeroSoulInfoByUniqId(param1);
         if(param2 == 1996)
         {
            _loc4_.roleID = param2;
            return;
         }
         if(_loc4_)
         {
            _loc4_.roleID = param2;
            _loc4_.skillList = param3;
         }
      }
      
      public function removeSoulByUniqueID(param1:uint) : void
      {
         var _loc4_:HeroSoulInfo = null;
         var _loc2_:uint = this._soulList.length;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this._soulList[_loc3_];
            if(_loc4_.uniqueID == param1)
            {
               this._soulList.splice(_loc3_,1);
               break;
            }
            _loc3_++;
         }
      }
      
      public function setFollowInfo(param1:Boolean) : void
      {
         if(param1 && this._soulList.length > 0)
         {
            this._currentHeroSoulInfo = this._selectedHeroSoulInfo;
            this._currentHeroSoulInfo.state = SummonStateType.STATE_BATTLE_FOLLOW;
         }
         else
         {
            this._currentHeroSoulInfo = null;
         }
      }
      
      public function contains(param1:uint) : Boolean
      {
         var _loc2_:int = int(this._soulList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(HeroSoulInfo(this._soulList[_loc3_]).roleID == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function get masterID() : uint
      {
         return this._masterID;
      }
      
      public function get soulList() : Array
      {
         return this._soulList;
      }
      
      public function get selectedHeroSoulInfo() : HeroSoulInfo
      {
         return this._selectedHeroSoulInfo;
      }
      
      public function get currentHeroSoulInfo() : HeroSoulInfo
      {
         return this._currentHeroSoulInfo;
      }
      
      public function get fightHeroSoulInfo() : HeroSoulInfo
      {
         return this._fightHeroSoulInfo;
      }
      
      public function getHeroSoulInfoByUniqId(param1:int) : HeroSoulInfo
      {
         var _loc4_:HeroSoulInfo = null;
         var _loc2_:int = int(this._soulList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = HeroSoulInfo(this._soulList[_loc3_]);
            if(_loc4_.uniqueID == param1)
            {
               return _loc4_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getFollowSoul() : HeroSoulInfo
      {
         var _loc3_:HeroSoulInfo = null;
         var _loc1_:int = int(this._soulList.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = HeroSoulInfo(this._soulList[_loc2_]);
            if(_loc3_.state == SummonStateType.STATE_BATTLE_FOLLOW)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function setSoulListFollow(param1:int, param2:Boolean) : void
      {
         var _loc5_:HeroSoulInfo = null;
         var _loc3_:int = int(this._soulList.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = this._soulList[_loc4_] as HeroSoulInfo;
            if(_loc5_.uniqueID == param1)
            {
               _loc5_.bFollow = param2;
               return;
            }
            _loc4_++;
         }
      }
      
      public function isHaveSoulByType(param1:int) : Boolean
      {
         var _loc4_:HeroSoulInfo = null;
         var _loc5_:int = 0;
         var _loc2_:int = int(this._soulList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this._soulList[_loc3_] as HeroSoulInfo;
            _loc5_ = int(HeroSoulXMLInfo.getSoulType(_loc4_.roleID));
            if(param1 == _loc5_)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function getHeroSoulInfos(param1:int) : Array
      {
         var _loc5_:HeroSoulInfo = null;
         var _loc6_:int = 0;
         var _loc2_:int = int(this._soulList.length);
         var _loc3_:Array = new Array();
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = this._soulList[_loc4_] as HeroSoulInfo;
            _loc6_ = int(HeroSoulXMLInfo.getSoulType(_loc5_.roleID));
            if(param1 == _loc6_)
            {
               _loc3_.push(_loc5_);
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function getHeroSoulInfoBySoulType(param1:int) : HeroSoulInfo
      {
         var _loc5_:HeroSoulInfo = null;
         var _loc6_:int = 0;
         var _loc2_:int = int(this._soulList.length);
         var _loc3_:Array = new Array();
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = this._soulList[_loc4_] as HeroSoulInfo;
            _loc6_ = int(HeroSoulXMLInfo.getSoulType(_loc5_.roleID));
            if(param1 == _loc6_)
            {
               _loc3_.push(_loc5_);
            }
            _loc4_++;
         }
         if(_loc3_.length > 0)
         {
            _loc3_.sortOn("lv",Array.NUMERIC | Array.DESCENDING);
            return _loc3_[0];
         }
         return null;
      }
      
      public function getSoulList() : Array
      {
         return this._soulList;
      }
      
      public function get soulStorageList() : Array
      {
         var _loc1_:HeroSoulInfo = null;
         this._soulStorageList = [];
         for each(_loc1_ in this._soulList)
         {
            if(_loc1_.state == 2)
            {
               this._soulStorageList.push(_loc1_);
            }
         }
         return this._soulStorageList;
      }
      
      public function get soulBagList() : Array
      {
         var _loc1_:HeroSoulInfo = null;
         this._soulBagList = [];
         for each(_loc1_ in this._soulList)
         {
            if(_loc1_.state != 2)
            {
               this._soulBagList.push(_loc1_);
            }
         }
         return this._soulBagList;
      }
   }
}

