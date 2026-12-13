package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.behavior.ChangeRideBehavior;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.MagicChangeConfig;
   import com.gfp.core.config.xml.MagicChangeXMLInfo;
   import com.gfp.core.config.xml.TollgateXMLInfo;
   import com.gfp.core.events.MagicChangeEvent;
   import com.gfp.core.events.MapEvent;
   import com.gfp.core.events.UILoadEvent;
   import com.gfp.core.info.KeyInfo;
   import com.gfp.core.info.MagicChangeInfo;
   import com.gfp.core.info.fight.SkillInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.info.subCareer.SubCareerInfo;
   import com.gfp.core.info.subCareer.SubCareerType;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.ui.UILoader;
   import com.gfp.core.ui.loading.LoadingType;
   import com.gfp.core.utils.TimeUtil;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import org.taomee.net.SocketEvent;
   import org.taomee.utils.DisplayUtil;
   
   public class MagicChangeManager extends EventDispatcher
   {
      
      private static var _instance:MagicChangeManager;
      
      public var changeID:int;
      
      private var _list:Vector.<MagicChangeInfo>;
      
      private var _readyInfo:MagicChangeInfo;
      
      private var _blockChangeFilters:Vector.<Function>;
      
      public function MagicChangeManager(param1:Helper)
      {
         var helper:Helper = param1;
         this._blockChangeFilters = new Vector.<Function>();
         super();
         if(!helper)
         {
            throw new Error("通过MagicChangeManager.instance调用！");
         }
         SocketConnection.addCmdListener(CommandID.MAGIC_CHANGE_LIST_INFO,this.responseInfo);
         SocketConnection.addCmdListener(CommandID.MAGIC_CHANGE_ACTIVATE,this.responseActivate);
         SocketConnection.addCmdListener(CommandID.MAGIC_CHANGE_CALL_READY,this.responseCallReady);
         SocketConnection.addCmdListener(CommandID.MAGIC_CHANGE_PROPERTY_CHANGE,this.repsonseRolePropertyChange);
         SocketConnection.addCmdListener(CommandID.EXTRA_CAREER_INFO,this.onStarExpChange);
         addEventListener(MagicChangeEvent.CALL_FIGHT,this.responseCallFight);
         MapManager.addEventListener(MapEvent.USER_LEAVE_TRADE_MAP,this.onLeaveTradeMapHandle);
         this._blockChangeFilters.push(function():Boolean
         {
            if(MainManager.actorInfo.lv < 15)
            {
               AlertManager.showSimpleAlarm("小侠士，15级才能变身哦，赶快去提升等级吧！");
               return true;
            }
            return false;
         });
         this._blockChangeFilters.push(function():Boolean
         {
            if(MapManager.mapInfo.mapType == MapType.TRADE)
            {
               AlertManager.showSimpleAlarm("万博会中不能使用变身！");
               return true;
            }
            return false;
         });
         this._blockChangeFilters.push(function():Boolean
         {
            if(MainManager.actorInfo.monsterID != 0)
            {
               AlertManager.showSimpleAlarm("小侠士，当前状态下不能变身哦！");
               return true;
            }
            return false;
         });
         this._blockChangeFilters.push(function():Boolean
         {
            if(getCD() > 0)
            {
               AlertManager.showSimpleAlarm("刚变过身，休息一会儿吧，再过" + getCD() + "秒就可以变身了哦！");
               return true;
            }
            return false;
         });
         this._blockChangeFilters.push(this.isIconDispear);
      }
      
      public static function get instance() : MagicChangeManager
      {
         return _instance = _instance || new MagicChangeManager(new Helper());
      }
      
      public function isIconDispear() : Boolean
      {
         if(MainManager.actorInfo.lv >= 15)
         {
            if(TollgateXMLInfo.isDisableMagic(MapManager.getCurrentStageId()))
            {
               return true;
            }
            return false;
         }
         return true;
      }
      
      public function openMagicPanel() : void
      {
         var _loc1_:UILoader = null;
         if(MapManager.currentMap.info.mapType == MapType.TRADE)
         {
            AlertManager.showSimpleAlarm("小侠士，万博会无法使用七十二变相关功能哦，请退出万博会再试。");
            return;
         }
         if(ActivityExchangeTimesManager.getTimes(5712) == 0)
         {
            _loc1_ = new UILoader(ClientConfig.getSkillEffect("2800012"),LayerManager.stage,LoadingType.TITLE_AND_PERCENT,"正在加载动画");
            _loc1_.closeEnabled = false;
            _loc1_.addEventListener(UILoadEvent.COMPLETE,this.onLoadComplete);
            _loc1_.load();
         }
         else
         {
            ModuleManager.turnAppModule("MagicChangePanel");
         }
      }
      
      private function onLoadComplete(param1:UILoadEvent) : void
      {
         var loader:UILoader = null;
         var animat:MovieClip = null;
         var event:UILoadEvent = param1;
         loader = event.currentTarget as UILoader;
         animat = loader.content as MovieClip;
         loader.removeEventListener(UILoadEvent.COMPLETE,this.onLoadComplete);
         if(animat == null)
         {
            return;
         }
         LayerManager.topLevel.addChild(animat);
         animat.gotoAndPlay(15);
         animat.addFrameScript(animat.totalFrames - 1,function():void
         {
            animat.stop();
            DisplayUtil.removeForParent(animat);
            loader.destroy(true);
            loader = null;
            ModuleManager.turnAppModule("MagicChangeFirstGiftPanel");
         });
      }
      
      public function requestInfo() : void
      {
         SocketConnection.send(CommandID.MAGIC_CHANGE_LIST_INFO);
      }
      
      private function responseInfo(param1:SocketEvent) : void
      {
         var _loc5_:MagicChangeInfo = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:SingleEquipInfo = null;
         var _loc2_:ByteArray = param1.data as ByteArray;
         this._list = new Vector.<MagicChangeInfo>();
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = new MagicChangeInfo();
            _loc5_.readForBytes(_loc2_);
            this._list[_loc4_] = _loc5_;
            if(_loc5_.state != 0)
            {
               this._readyInfo = _loc5_;
            }
            _loc4_++;
         }
         if(Boolean(this._readyInfo) && this._readyInfo.endSenconds > TimeUtil.getServerSecond())
         {
            if(this._readyInfo)
            {
               if(this._readyInfo.clothID)
               {
                  _loc9_ = ItemManager.getEquipByleftTime(this._readyInfo.clothID);
                  if(_loc9_)
                  {
                     _loc6_ = int(_loc9_.itemID);
                  }
               }
               if(this._readyInfo.weaponID)
               {
                  _loc9_ = ItemManager.getEquipByleftTime(this._readyInfo.weaponID);
                  if(_loc9_)
                  {
                     _loc7_ = int(_loc9_.itemID);
                  }
               }
               if(this._readyInfo.jewelryID)
               {
                  _loc9_ = ItemManager.getEquipByleftTime(this._readyInfo.jewelryID);
                  if(_loc9_)
                  {
                     _loc8_ = int(_loc9_.itemID);
                  }
               }
            }
            MainManager.actorModel.magicChange(this._readyInfo.id,_loc6_,_loc7_,_loc8_);
            MagicChangeManager.instance.updateActorSkillController();
         }
         if(_loc3_ == 0)
         {
            this.activate(MagicChangeConfig.MONK);
         }
         else if(_loc3_ == 1)
         {
         }
      }
      
      public function activate(param1:int, param2:int = 0) : void
      {
         SocketConnection.send(CommandID.MAGIC_CHANGE_ACTIVATE,param1,param2);
      }
      
      private function responseActivate(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:MagicChangeInfo = new MagicChangeInfo();
         _loc4_.id = _loc3_;
         _loc4_.level = 1;
         this._list.push(_loc4_);
         dispatchEvent(new MagicChangeEvent(MagicChangeEvent.ACTIVATE,_loc3_));
         if(this._list.length == 1 && this._readyInfo == null)
         {
            this.callReady(MagicChangeConfig.MONK);
         }
      }
      
      public function callReady(param1:int) : Boolean
      {
         if(this.getInfo(param1))
         {
            SocketConnection.send(CommandID.MAGIC_CHANGE_CALL_READY,param1);
            return true;
         }
         return false;
      }
      
      private function responseCallReady(param1:SocketEvent) : void
      {
         var _loc4_:MagicChangeInfo = null;
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         this._readyInfo = this.getInfo(_loc3_);
         for each(_loc4_ in this._list)
         {
            _loc4_.state = _loc4_.id == _loc3_ ? 1 : 0;
         }
         dispatchEvent(new MagicChangeEvent(MagicChangeEvent.CALL_READY,_loc3_));
      }
      
      public function installBlockFilter(param1:Function) : void
      {
         this.uninstallBlockFilter(param1);
         this._blockChangeFilters.push(param1);
      }
      
      public function uninstallBlockFilter(param1:Function) : void
      {
         var _loc2_:int = this._blockChangeFilters.indexOf(param1);
         if(_loc2_ != -1)
         {
            this._blockChangeFilters.splice(_loc2_,1);
         }
      }
      
      public function callFight() : Boolean
      {
         var _loc1_:Function = null;
         for each(_loc1_ in this._blockChangeFilters)
         {
            if(_loc1_())
            {
               return false;
            }
         }
         if(MainManager.actorInfo.ridedID)
         {
            UserManager.execBehavior(MainManager.actorID,new ChangeRideBehavior(0,true),true);
         }
         var _loc2_:MagicChangeInfo = this.getReadyInfo();
         if(_loc2_)
         {
            if(this.getLeftChangeItemCount() < this.calculateNowCostChangeItemCount())
            {
               AlertManager.showSimpleAlarm("小侠士，变身符数量不足！");
               return false;
            }
            SocketConnection.send(CommandID.MAGIC_CHANGE_CALL_FIGHT,_loc2_.id);
            return true;
         }
         return false;
      }
      
      private function responseCallFight(param1:MagicChangeEvent) : void
      {
         ActivityExchangeTimesManager.updataTimesByOnce(4952);
         var _loc2_:int = this.calculateCostChangeItemCountByChangeCount(ActivityExchangeTimesManager.getTimes(4952));
         var _loc3_:int = 5 + Math.min(int(MainManager.olToday / 600),10) - ActivityExchangeTimesManager.getTimes(4950);
         if(_loc3_ > 0)
         {
            if(_loc2_ >= _loc3_)
            {
               ActivityExchangeTimesManager.updataTimes(4950,ActivityExchangeTimesManager.getTimes(4950) + _loc3_);
               ActivityExchangeTimesManager.updataTimes(4951,ActivityExchangeTimesManager.getTimes(4951) - _loc2_ + _loc3_);
            }
            else
            {
               ActivityExchangeTimesManager.updataTimes(4950,ActivityExchangeTimesManager.getTimes(4950) + _loc2_);
            }
         }
         else
         {
            ActivityExchangeTimesManager.updataTimes(4951,ActivityExchangeTimesManager.getTimes(4951) - _loc2_);
         }
         dispatchEvent(new MagicChangeEvent(MagicChangeEvent.CHANGE_ITEM_COUNT_CHANGE,0));
      }
      
      public function addRoleExp(param1:int, param2:int, param3:int, param4:int = 0) : void
      {
         SocketConnection.send(CommandID.MAGIC_CHANGE_ADD_EXP,param1,param2,param3,param4);
      }
      
      private function repsonseRolePropertyChange(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         _loc2_.readUnsignedInt();
         var _loc4_:int = int(_loc2_.readUnsignedInt());
         var _loc5_:int = int(_loc2_.readUnsignedInt());
         var _loc6_:int = int(_loc2_.readUnsignedInt());
         var _loc7_:MagicChangeInfo = this.getInfo(_loc3_);
         if(_loc7_)
         {
            _loc7_.exp = _loc5_;
            _loc7_.level = _loc4_;
            _loc7_.endSenconds = _loc6_;
            dispatchEvent(new MagicChangeEvent(MagicChangeEvent.PROPERTY_CHANGE,_loc3_));
         }
      }
      
      private function onStarExpChange(param1:SocketEvent) : void
      {
         var _loc4_:int = 0;
         var _loc5_:SubCareerInfo = null;
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         if(_loc3_ == SubCareerType.MAGIC_CAHNGE)
         {
            _loc4_ = int(_loc2_.readUnsignedInt());
            _loc5_ = MainManager.actorInfo.getSubCareer(_loc3_);
            (_loc5_) && (_loc5_.exp = _loc4_);
            dispatchEvent(new MagicChangeEvent(MagicChangeEvent.STAR_INFO_CHANGE,0));
         }
         _loc2_.position = 0;
      }
      
      public function getActorStarExp() : int
      {
         var _loc1_:SubCareerInfo = MainManager.actorInfo.getSubCareer(SubCareerType.MAGIC_CAHNGE);
         return _loc1_ ? int(_loc1_.exp) : 0;
      }
      
      public function getActorStarLevel() : int
      {
         return MagicChangeXMLInfo.getStarLevelByExp(this.getActorStarExp());
      }
      
      public function getMagicChangeOnceTime() : int
      {
         return this._readyInfo ? MagicChangeXMLInfo.getChangeTimeByStarLevel(this.getReadyInfo().id,this.getActorStarLevel()) : 0;
      }
      
      public function getInfo(param1:int) : MagicChangeInfo
      {
         var _loc2_:MagicChangeInfo = null;
         if(this._list)
         {
            for each(_loc2_ in this._list)
            {
               if(_loc2_.id == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getCurrentInfo() : MagicChangeInfo
      {
         if(Boolean(this._readyInfo) && this._readyInfo.endSenconds > TimeUtil.getServerSecond())
         {
            return this._readyInfo;
         }
         return null;
      }
      
      public function getReadyInfo() : MagicChangeInfo
      {
         return this._readyInfo;
      }
      
      public function getLeftChangeItemCount() : int
      {
         var _loc3_:int = 0;
         var _loc1_:int = 5 + Math.min(int(MainManager.olToday / 600),10);
         var _loc2_:* = int(ActivityExchangeTimesManager.getTimes(4952));
         while(_loc2_ > 0)
         {
            _loc3_ += this.calculateCostChangeItemCountByChangeCount(_loc2_--);
         }
         return Math.max(0,_loc1_ + ActivityExchangeTimesManager.getTimes(4951) - _loc3_);
      }
      
      public function calculateNowCostChangeItemCount() : int
      {
         return this.calculateCostChangeItemCountByChangeCount(ActivityExchangeTimesManager.getTimes(4952) + 1);
      }
      
      private function calculateCostChangeItemCountByChangeCount(param1:int) : int
      {
         return 1;
      }
      
      public function getLeftSeconds() : int
      {
         if(this._readyInfo)
         {
            return this._readyInfo.endSenconds - TimeUtil.getServerSecond();
         }
         return -1;
      }
      
      public function getCD() : int
      {
         return this.magicChangeEndSeconds + 60 - TimeUtil.getServerSecond();
      }
      
      private function get magicChangeEndSeconds() : int
      {
         if(this._readyInfo)
         {
            return this._readyInfo.endSenconds;
         }
         return 0;
      }
      
      public function getAllEquipIDWearing() : Array
      {
         var _loc2_:MagicChangeInfo = null;
         var _loc1_:Array = [];
         for each(_loc2_ in this._list)
         {
            _loc2_.clothID > 0 && _loc1_.push(_loc2_.clothID);
            _loc2_.weaponID > 0 && _loc1_.push(_loc2_.weaponID);
            _loc2_.jewelryID > 0 && _loc1_.push(_loc2_.jewelryID);
         }
         return _loc1_;
      }
      
      private function onLeaveTradeMapHandle(param1:Event) : void
      {
         if(MainManager.actorInfo.magicID != 0 && this.getCurrentInfo() == null)
         {
            MainManager.actorModel.resetRoleView();
            this.updateActorSkillController();
         }
      }
      
      public function getSkillInfos() : Vector.<SkillInfo>
      {
         var _loc1_:MagicChangeInfo = null;
         var _loc2_:Vector.<SkillInfo> = null;
         if(MainManager.actorInfo.magicID != 0)
         {
            _loc1_ = this.getInfo(MainManager.actorInfo.magicID);
         }
         if(_loc1_)
         {
            return MagicChangeXMLInfo.getSkills(_loc1_.id,_loc1_.level,MainManager.actorInfo.isTurnBack);
         }
         return new Vector.<SkillInfo>();
      }
      
      public function getCurrentSkillInfoById(param1:int) : SkillInfo
      {
         var _loc3_:SkillInfo = null;
         var _loc2_:Vector.<SkillInfo> = this.getSkillInfos();
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      public function updateActorSkillController() : void
      {
         var _loc1_:MagicChangeInfo = null;
         var _loc2_:Vector.<SkillInfo> = null;
         var _loc3_:Vector.<KeyInfo> = null;
         var _loc4_:int = 0;
         var _loc5_:KeyInfo = null;
         if(MainManager.actorInfo.magicID != 0)
         {
            _loc1_ = this.getInfo(MainManager.actorInfo.magicID);
         }
         if(_loc1_)
         {
            _loc2_ = MagicChangeXMLInfo.getSkills(_loc1_.id,_loc1_.level,MainManager.actorInfo.isTurnBack);
            _loc3_ = new Vector.<KeyInfo>();
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               if(_loc2_[_loc4_].lv != 0)
               {
                  _loc5_ = new KeyInfo();
                  _loc5_.funcID = KeyManager.skillQuickKeys[_loc4_];
                  _loc5_.dataID = _loc2_[_loc4_].id;
                  _loc5_.lv = _loc2_[_loc4_].lv;
                  _loc3_.push(_loc5_);
               }
               _loc4_++;
            }
            KeyManager.reset();
            KeyManager.upDateSkillQuickKeys(_loc3_);
            KeyManager.upDateItemQuickKeys(MainManager.actorInfo.items);
         }
         else
         {
            KeyManager.reset();
            KeyManager.upDateSkillQuickKeys(MainManager.actorModel.info.skills);
            KeyManager.upDateItemQuickKeys(MainManager.actorInfo.items);
         }
      }
   }
}

class Helper
{
   
   public function Helper()
   {
      super();
   }
}
