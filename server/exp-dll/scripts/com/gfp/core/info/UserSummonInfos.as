package com.gfp.core.info
{
   import com.gfp.core.cache.SwfCache;
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.SummonXMLInfo;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.SummonManager;
   import com.gfp.core.manager.UserManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.utils.SummonStateType;
   import com.greensock.TweenLite;
   import flash.display.MovieClip;
   import flash.utils.IDataInput;
   import flash.utils.setTimeout;
   import org.taomee.utils.DisplayUtil;
   
   public class UserSummonInfos
   {
      
      private var _masterID:uint;
      
      private var _summonList:Array;
      
      private var _summonStorageList:Array = [];
      
      private var _summonBagList:Array = [];
      
      private var _selectedSummonInfo:SummonInfo;
      
      private var _currentSummonInfo:SummonInfo;
      
      private var _fightSummonInfo:SummonInfo;
      
      private var _tmpHelpSummonList:Array = [];
      
      public var FightSummonRoleId:int = 0;
      
      public function UserSummonInfos(param1:uint)
      {
         super();
         this._masterID = param1;
         this._summonList = new Array();
         this._currentSummonInfo = null;
      }
      
      public function initSelectedSummon() : void
      {
         var _loc1_:SummonInfo = null;
         for each(_loc1_ in this.summonList)
         {
            if(_loc1_.state == SummonStateType.STATE_BATTLE_UNFOLLOW)
            {
               this._selectedSummonInfo = _loc1_;
            }
            if(_loc1_.state == SummonStateType.STATE_BATTLE_FOLLOW || _loc1_.state == SummonStateType.STATE_BATTLE_FOLLOW_NEED_CALL)
            {
               this._selectedSummonInfo = _loc1_;
               this.setCurrentSummon(_loc1_);
            }
         }
      }
      
      public function readForActorLogin(param1:IDataInput) : void
      {
         var _loc3_:SummonInfo = null;
         var _loc2_:uint = param1.readUnsignedShort();
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = new SummonInfo();
            _loc3_.readForLogin(param1);
            _loc4_++;
         }
         if(_loc2_ == 1)
         {
            this._selectedSummonInfo = _loc3_;
            if(this._selectedSummonInfo.bFollow)
            {
               this._currentSummonInfo = this._selectedSummonInfo;
            }
         }
      }
      
      public function readForActorList(param1:IDataInput) : void
      {
         var _loc4_:SummonInfo = null;
         this._summonList.length = 0;
         var _loc2_:uint = param1.readUnsignedShort();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new SummonInfo();
            _loc4_.readForActorList(param1);
            if(Boolean(this._selectedSummonInfo) && this._selectedSummonInfo.uniqueID == _loc4_.uniqueID)
            {
               this._selectedSummonInfo = _loc4_;
            }
            this._summonList.push(_loc4_);
            _loc3_++;
         }
      }
      
      public function changeSelected(param1:uint) : void
      {
         var _loc4_:SummonInfo = null;
         var _loc2_:uint = this._summonList.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this._summonList[_loc3_];
            if(_loc4_.uniqueID == param1)
            {
               _loc4_.state = SummonStateType.STATE_BATTLE_FOLLOW;
               if(this._selectedSummonInfo)
               {
                  this._selectedSummonInfo.state = SummonStateType.STATE_BAG;
               }
               if(this._currentSummonInfo)
               {
                  this._currentSummonInfo.state = SummonStateType.STATE_BAG;
               }
               this._selectedSummonInfo = _loc4_;
               this.setCurrentSummon(_loc4_,true);
               if(SummonXMLInfo.changeRideSpeed(_loc4_.roleID) != 0 && MainManager.actorInfo.ridedID != 0)
               {
                  SwfCache.getSwfInfo(ClientConfig.getSubUI("change_ride_speed"),this.loadComplete);
               }
               break;
            }
            _loc3_++;
         }
      }
      
      private function loadComplete(param1:SwfInfo) : void
      {
         var _mainUI:MovieClip = null;
         var info:SwfInfo = param1;
         _mainUI = info.content as MovieClip;
         _mainUI.height = 31;
         _mainUI.width = 685;
         _mainUI.x = 250;
         _mainUI.y = 300;
         LayerManager.topLevel.addChild(_mainUI);
         setTimeout(function():void
         {
            TweenLite.to(_mainUI,1,{
               "alpha":0,
               "onComplete":function():void
               {
                  DisplayUtil.removeForParent(_mainUI);
               }
            });
         },3000);
      }
      
      public function changeHomeStage(param1:uint, param2:int) : void
      {
         var _loc5_:SummonInfo = null;
         var _loc3_:uint = this._summonList.length;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = this._summonList[_loc4_];
            if(_loc5_.uniqueID == param1)
            {
               _loc5_.state = param2;
               break;
            }
            _loc4_++;
         }
      }
      
      public function updateMapUserSummon(param1:SummonInfo) : void
      {
         var _loc5_:SummonInfo = null;
         var _loc2_:uint = this._summonList.length;
         var _loc3_:Boolean = false;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = this._summonList[_loc4_];
            if(_loc5_.uniqueID == param1.uniqueID)
            {
               _loc3_ = true;
            }
            _loc4_++;
         }
         if(!_loc3_)
         {
            this._summonList.push(param1);
         }
         this._selectedSummonInfo = param1;
         this.setCurrentSummon(param1,true);
      }
      
      private function setCurrentSummon(param1:SummonInfo, param2:Boolean = false) : void
      {
         var _loc3_:UserModel = null;
         if(param2)
         {
            _loc3_ = UserManager.getModel(this._masterID);
            if(_loc3_ != null && _loc3_.info.monsterID == 10403)
            {
               this._currentSummonInfo = null;
            }
            else
            {
               this._currentSummonInfo = param1;
            }
         }
         else
         {
            this._currentSummonInfo = param1;
         }
      }
      
      public function readForMapIn(param1:IDataInput) : void
      {
         var _loc4_:SummonInfo = null;
         var _loc2_:uint = param1.readUnsignedShort();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new SummonInfo();
            _loc4_.readForSimple(param1);
            if(MapManager.mapInfo.mapType != MapType.TRADE)
            {
               this.updateSummonList(_loc4_);
               if(_loc4_.bFollow)
               {
                  this._selectedSummonInfo = _loc4_;
                  this.setCurrentSummon(_loc4_,true);
                  if(this._masterID == MainManager.actorID)
                  {
                     SummonManager.updateSummonView(this._masterID);
                  }
               }
               if(_loc4_.state == SummonStateType.STATE_BATTLE_UNFOLLOW)
               {
                  this._selectedSummonInfo = _loc4_;
               }
            }
            _loc3_++;
         }
      }
      
      public function readForShow(param1:IDataInput) : void
      {
         var _loc2_:SummonInfo = new SummonInfo();
         _loc2_.readForShow(param1);
         if(_loc2_.roleID != 0)
         {
            this.updateSummonList(_loc2_);
            this._selectedSummonInfo = _loc2_;
            this.setCurrentSummon(_loc2_,true);
         }
      }
      
      private function updateSummonList(param1:SummonInfo) : void
      {
         var _loc5_:SummonInfo = null;
         var _loc2_:int = int(this._summonList.length);
         var _loc3_:Boolean = false;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = this._summonList[_loc4_];
            if(_loc5_.uniqueID == param1.uniqueID)
            {
               _loc5_.lv = param1.lv;
               _loc5_.exp = param1.exp;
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
               this._tmpHelpSummonList.push(param1);
            }
            else
            {
               this._summonList.push(param1);
            }
         }
      }
      
      public function readForHomeInfo(param1:IDataInput) : void
      {
         var _loc4_:SummonInfo = null;
         var _loc2_:int = int(param1.readUnsignedInt());
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new SummonInfo(null);
            _loc4_.readForHome(param1);
            this._summonList.push(_loc4_);
            if(_loc4_.bFollow)
            {
               this._selectedSummonInfo = _loc4_;
               this._currentSummonInfo = _loc4_;
            }
            if(_loc4_.state == SummonStateType.STATE_BATTLE_UNFOLLOW)
            {
               this._selectedSummonInfo = _loc4_;
            }
            _loc3_++;
         }
      }
      
      public function addBornInfo(param1:SummonInfo) : void
      {
         this._summonList.push(param1);
         if(this._selectedSummonInfo == null)
         {
            this._selectedSummonInfo = param1;
            this._currentSummonInfo = param1;
         }
      }
      
      public function updateForFight(param1:SummonInfo) : void
      {
         this.updateSummonList(param1);
         this._fightSummonInfo = param1;
         this.FightSummonRoleId = this._fightSummonInfo.roleID;
      }
      
      public function updateForEvolve(param1:uint, param2:uint, param3:Array) : void
      {
         var _loc4_:SummonInfo = this.getSummonInfoByUniqId(param1);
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
      
      public function removeSummonByUniqueID(param1:uint) : void
      {
         var _loc4_:SummonInfo = null;
         var _loc2_:uint = this._summonList.length;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this._summonList[_loc3_];
            if(_loc4_.uniqueID == param1)
            {
               this._summonList.splice(_loc3_,1);
               break;
            }
            _loc3_++;
         }
      }
      
      public function setFollowInfo(param1:Boolean) : void
      {
         if(param1 && this._summonList.length > 0)
         {
            this.setCurrentSummon(this._selectedSummonInfo,true);
            if(this._currentSummonInfo)
            {
               this._currentSummonInfo.state = SummonStateType.STATE_BATTLE_FOLLOW;
            }
         }
         else
         {
            this._currentSummonInfo = null;
         }
      }
      
      public function contains(param1:uint) : Boolean
      {
         var _loc2_:int = int(this._summonList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(SummonInfo(this._summonList[_loc3_]).roleID == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function setForStageUser(param1:SummonInfo) : void
      {
         this._summonList.push(param1);
         this._selectedSummonInfo = param1;
         this._currentSummonInfo = param1;
         this._fightSummonInfo = param1;
         this.FightSummonRoleId = this._fightSummonInfo.roleID;
      }
      
      public function setInfoForGorw(param1:SummonInfo) : void
      {
         this._selectedSummonInfo = param1;
         this.setCurrentSummon(param1,true);
      }
      
      public function clearFightInfo() : void
      {
         this._fightSummonInfo = null;
      }
      
      public function get masterID() : uint
      {
         return this._masterID;
      }
      
      public function get summonList() : Array
      {
         return this._summonList;
      }
      
      public function get selectedSummonInfo() : SummonInfo
      {
         return this._selectedSummonInfo;
      }
      
      public function get currentSummonInfo() : SummonInfo
      {
         return this._currentSummonInfo;
      }
      
      public function get fightSummonInfo() : SummonInfo
      {
         return this._fightSummonInfo;
      }
      
      public function getSummonInfoByUniqId(param1:int) : SummonInfo
      {
         var _loc4_:SummonInfo = null;
         var _loc2_:int = int(this._summonList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = SummonInfo(this._summonList[_loc3_]);
            if(_loc4_.uniqueID == param1)
            {
               return _loc4_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getFollowSummon() : SummonInfo
      {
         var _loc3_:SummonInfo = null;
         var _loc1_:int = int(this._summonList.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = SummonInfo(this._summonList[_loc2_]);
            if(_loc3_.state == SummonStateType.STATE_BATTLE_FOLLOW || _loc3_.state == SummonStateType.STATE_BATTLE_FOLLOW_NEED_CALL)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function updateNameList(param1:int, param2:String) : void
      {
         var _loc5_:SummonInfo = null;
         var _loc3_:int = int(this._summonList.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = this._summonList[_loc4_] as SummonInfo;
            if(_loc5_.uniqueID == param1)
            {
               _loc5_.nick = param2;
               return;
            }
            _loc4_++;
         }
      }
      
      public function setSummonListFollow(param1:int, param2:Boolean) : void
      {
         var _loc5_:SummonInfo = null;
         var _loc3_:int = int(this._summonList.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = this._summonList[_loc4_] as SummonInfo;
            if(_loc5_.uniqueID == param1)
            {
               _loc5_.bFollow = param2;
               return;
            }
            _loc4_++;
         }
      }
      
      public function isHaveSummonByType(param1:int) : Boolean
      {
         var _loc4_:SummonInfo = null;
         var _loc5_:int = 0;
         var _loc2_:int = int(this._summonList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this._summonList[_loc3_] as SummonInfo;
            _loc5_ = int(SummonXMLInfo.getSummonType(_loc4_.roleID));
            if(param1 == _loc5_)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function getSummonInfos(param1:int) : Array
      {
         var _loc5_:SummonInfo = null;
         var _loc6_:int = 0;
         var _loc2_:int = int(this._summonList.length);
         var _loc3_:Array = new Array();
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = this._summonList[_loc4_] as SummonInfo;
            _loc6_ = int(SummonXMLInfo.getSummonType(_loc5_.roleID));
            if(param1 == _loc6_)
            {
               _loc3_.push(_loc5_);
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function getSummonInfoBySummonType(param1:int) : SummonInfo
      {
         var _loc5_:SummonInfo = null;
         var _loc6_:int = 0;
         var _loc2_:int = int(this._summonList.length);
         var _loc3_:Array = new Array();
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = this._summonList[_loc4_] as SummonInfo;
            _loc6_ = int(SummonXMLInfo.getSummonType(_loc5_.roleID));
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
      
      public function getSummonList() : Array
      {
         return this._summonList;
      }
      
      public function getSummonByGradation(param1:int) : Array
      {
         var _loc5_:SummonInfo = null;
         var _loc6_:int = 0;
         var _loc2_:int = int(this._summonList.length);
         var _loc3_:Array = new Array();
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = this._summonList[_loc4_] as SummonInfo;
            _loc6_ = int(SummonXMLInfo.getGradation(_loc5_.roleID));
            if(param1 == _loc6_)
            {
               _loc3_.push(_loc5_);
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function get summonStorageList() : Array
      {
         var _loc1_:SummonInfo = null;
         this._summonStorageList = [];
         for each(_loc1_ in this._summonList)
         {
            if(_loc1_.state == SummonStateType.STATE_STORAGE)
            {
               this._summonStorageList.push(_loc1_);
            }
         }
         return this._summonStorageList;
      }
      
      public function get summonBagList() : Array
      {
         var _loc1_:SummonInfo = null;
         this._summonBagList = [];
         for each(_loc1_ in this._summonList)
         {
            if(_loc1_.state != SummonStateType.STATE_STORAGE && _loc1_.state != SummonStateType.STATE_HELP)
            {
               this._summonBagList.push(_loc1_);
            }
         }
         return this._summonBagList;
      }
      
      public function get summonHelpList() : Array
      {
         return this._tmpHelpSummonList;
      }
      
      public function clearHelpCache() : void
      {
         this._tmpHelpSummonList.length = 0;
      }
   }
}

