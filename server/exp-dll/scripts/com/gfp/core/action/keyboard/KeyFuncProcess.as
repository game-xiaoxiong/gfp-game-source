package com.gfp.core.action.keyboard
{
   import com.gfp.core.CommandID;
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.action.constants.ActionType;
   import com.gfp.core.action.constants.SubType;
   import com.gfp.core.action.normal.PickupAction;
   import com.gfp.core.action.normal.SkillAction;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.ActionXMLInfo;
   import com.gfp.core.config.xml.RoleXMLInfo;
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.config.xml.SummonXMLInfo;
   import com.gfp.core.config.xml.TreasureMapXMLInfo;
   import com.gfp.core.events.CommEvent;
   import com.gfp.core.info.ItemFallInfo;
   import com.gfp.core.info.KeyInfo;
   import com.gfp.core.info.RoleInfo;
   import com.gfp.core.info.SummonConfigInfo;
   import com.gfp.core.info.SummonInfo;
   import com.gfp.core.info.SummonSkillInfo;
   import com.gfp.core.info.fight.SkillLevelInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.ActivityExchangeTimesManager;
   import com.gfp.core.manager.AlertManager;
   import com.gfp.core.manager.CustomEventMananger;
   import com.gfp.core.manager.HeroSoulManager;
   import com.gfp.core.manager.HiddenManager;
   import com.gfp.core.manager.ItemManager;
   import com.gfp.core.manager.MagicChangeManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.ModuleManager;
   import com.gfp.core.manager.RideManager;
   import com.gfp.core.manager.SOManager;
   import com.gfp.core.manager.SummonManager;
   import com.gfp.core.manager.SummonShenTongManager;
   import com.gfp.core.manager.TeamFight3v3CityManager;
   import com.gfp.core.manager.WeaponGildManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.model.ActorModel;
   import com.gfp.core.model.HiddenModel;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.model.SummonModel;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.ui.alert.TextAlert;
   import com.gfp.core.utils.HiddenState;
   import com.gfp.core.utils.Logger;
   import com.gfp.core.utils.SpriteType;
   import flash.net.SharedObject;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   
   public class KeyFuncProcess
   {
      
      public static var normalAttackForbidden:Boolean;
      
      public static var shentongSkillForbidden:Boolean;
      
      public static var magicChangeWhenPressKey:Boolean;
      
      private static var _timer:uint;
      
      public static var _zySkillIndex:int = 0;
      
      private static var _skillList:Array = [4020722,4020728,4020730];
      
      private static var _skillList1:Array = [4020723,4020729,4020731];
      
      init();
      
      public function KeyFuncProcess()
      {
         super();
      }
      
      private static function init() : void
      {
         var _loc1_:SharedObject = SOManager.getCommonSO(SOManager.MAGIC_CHANGE_PRESS_KEY);
         var _loc2_:Boolean = Boolean(_loc1_.data.notCall);
         magicChangeWhenPressKey = !_loc2_;
      }
      
      public static function exec(param1:IActionSprite, param2:KeyInfo, param3:Boolean = true, param4:Boolean = true) : void
      {
         switch(param2.funcID)
         {
            case 11:
            case 22:
               if(processShentong(param1,param3,param2.funcID))
               {
               }
               break;
            case 12:
               exec_12(param1,param3,param4);
               break;
            case 33:
               exec_33(param1,param3);
               break;
            case 31:
               exec_31(param1,param3);
               break;
            case 35:
               exec_35(param1,param3);
               break;
            case 14:
               exec_14(param1,param3);
               break;
            case 16:
               exec_16(param1,param3);
               break;
            case 29:
               exec_29(param1,param3);
               break;
            case 45:
               callSummonHandle(param1,param3);
               break;
            case 46:
               callSoulHandle(param1,param3);
         }
      }
      
      private static function exec_35(param1:IActionSprite, param2:Boolean = true) : void
      {
         var hiddenOpens:Array = null;
         var hidden:HiddenModel = null;
         var treasureOpens:Array = null;
         var treasure:HiddenModel = null;
         var items:Array = null;
         var confirm:Function = null;
         var model:IActionSprite = param1;
         var isNet:Boolean = param2;
         if(!MapManager.isFightMap)
         {
            hiddenOpens = HiddenManager.getKeyBoardOpenList();
            for each(hidden in hiddenOpens)
            {
               HiddenManager.executeStateChange(hidden.info.userID,HiddenState.STATE_OPEN);
            }
         }
         else
         {
            hiddenOpens = HiddenManager.getOperateOpendList(model);
            treasureOpens = HiddenManager.getTreasureList(model);
            if(hiddenOpens.length > 0)
            {
               for each(hidden in hiddenOpens)
               {
                  if(checkCanOpenHidden(hidden))
                  {
                     execOpenHidden(hidden);
                  }
               }
            }
            for each(treasure in treasureOpens)
            {
               if(treasure.ableFlag)
               {
                  items = TreasureMapXMLInfo.getCostItemIdByBoxId(treasure.info.roleType);
                  confirm = function():void
                  {
                     ModuleManager.turnModule(ClientConfig.getGameModule("OpenSecretMap"),"...",treasure);
                  };
                  if(!checkTreasureBoxItem(items))
                  {
                     AlertManager.showSimpleAlarm(CoreLanguageDefine.TREASURE_MSG_ARR[0]);
                  }
                  else if(TreasureMapXMLInfo.isSummonTreasure(treasure.info.roleType))
                  {
                     AlertManager.showSimpleAlert("恭喜小侠士遇到仙兽小窝，确定要开启它吗？",confirm);
                  }
                  else
                  {
                     AlertManager.showSimpleAlert(CoreLanguageDefine.TREASURE_MSG_ARR[1],confirm);
                  }
               }
            }
         }
      }
      
      private static function checkCanOpenHidden(param1:HiddenModel) : Boolean
      {
         if(MapManager.currentMap.info.id == 1056501 && ItemManager.getItemCount(1500725) == 0)
         {
            AlertManager.showSimpleAlarm("小侠士，您的背包中没有宝藏密钥，无法打开宝箱。");
            return false;
         }
         if(MapManager.currentMap.info.id == 1010204 && ItemManager.getItemCount(1410210) < 10)
         {
            AlertManager.showSimpleAlarm("小侠士，需要10瓶神仙酒才能召唤出酒神千斤鼎哦！");
            return false;
         }
         return HiddenManager.checkModelDisplay(param1);
      }
      
      private static function checkTreasureBoxItem(param1:Array) : Boolean
      {
         var _loc2_:uint = 0;
         while(_loc2_ < param1.length)
         {
            if(ItemManager.getItemCount(param1[_loc2_]) < param1[_loc2_ + 1])
            {
               return false;
            }
            _loc2_ += 2;
         }
         return true;
      }
      
      private static function execOpenHidden(param1:HiddenModel) : void
      {
         var duration:uint;
         var info:RoleInfo;
         var model:HiddenModel = param1;
         if(model.spriteType == SpriteType.CARRIER)
         {
            SocketConnection.send(CommandID.CHANGE_TO_CARRIER,model.info.roleType,0);
            return;
         }
         duration = ActionXMLInfo.getActionDuration(40011);
         SocketConnection.send(CommandID.STAGE_HIDDEN_STATE_CHANGE,model.info.userID,HiddenState.STATE_OPEN);
         info = RoleXMLInfo.getInfo(model.info.roleType);
         if(Boolean(info) && Boolean(info.duration))
         {
            duration = uint(info.duration);
         }
         if(model.info.roleType == 30053)
         {
            duration = 0;
         }
         clearTimeout(_timer);
         _timer = setTimeout(function():void
         {
            if(model.info != null)
            {
               if(model.info.roleType != 30045 || model.info.roleType == 30045 && MainManager.actorInfo.hp > 0)
               {
                  SocketConnection.send(CommandID.STAGE_HIDDEN_OPENED,model.info.userID,model.info.roleType,2);
               }
               if(model.info.roleType == 30045)
               {
                  model.execOpen();
               }
            }
            clearTimeout(_timer);
         },duration);
         checkSepecial(model,duration,_timer);
      }
      
      private static function checkSepecial(param1:HiddenModel, param2:int, param3:int) : void
      {
         if(param1.info.roleType == 30049)
         {
            CustomEventMananger.dispatchEvent(new CommEvent(CustomEventMananger.SAN_GUO_CHI_BI_START_TAKE,{
               "model":param1,
               "duration":param2,
               "timer":param3
            }));
         }
         else if(TeamFight3v3CityManager.isRoleType(param1.info.roleType))
         {
            TeamFight3v3CityManager.getInstance().showProcess(param1,param2,param3);
         }
         else if(param2 > 1000)
         {
            TeamFight3v3CityManager.getInstance().showProcess(param1,param2,param3);
         }
      }
      
      private static function exec_33(param1:IActionSprite, param2:Boolean = true) : void
      {
      }
      
      private static function exec_31(param1:IActionSprite, param2:Boolean = true) : void
      {
         var _loc3_:SummonModel = null;
         var _loc4_:SummonConfigInfo = null;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc7_:SummonSkillInfo = null;
         if(MapManager.isFightMap)
         {
            _loc3_ = MainManager.actorModel.fightSummonModel;
            if(Boolean(_loc3_) && SummonXMLInfo.getSummonType(_loc3_.summonInfo.roleID) == 3321)
            {
               if(_loc3_.summonInfo.roleID == 3325)
               {
                  _loc5_ = int(_skillList[_zySkillIndex]);
               }
               if(_loc3_.summonInfo.roleID == 3326)
               {
                  _loc5_ = int(_skillList1[_zySkillIndex]);
               }
               ++_zySkillIndex;
               if(_zySkillIndex > 2)
               {
                  _zySkillIndex = 0;
               }
               SocketConnection.send(CommandID.SUMMON_RAGE_SKILL,_loc3_.info.roleType,_loc5_);
            }
            else if(Boolean(_loc3_) && _loc3_.summonInfo.rage == SummonInfo.MAX_RAGE)
            {
               _loc4_ = SummonXMLInfo.getSummonConfigInfoBySummonType(_loc3_.summonInfo.roleID);
               _loc6_ = SummonManager.getSummonSkills(_loc3_.summonInfo.uniqueID);
               for each(_loc7_ in _loc6_)
               {
                  if(_loc7_.skillID == _loc4_.rageSkill2 || _loc7_.skillID == _loc4_.rageSkill)
                  {
                     _loc5_ = int(_loc7_.skillID);
                     break;
                  }
               }
               if(_loc5_ == 0)
               {
                  _loc6_ = SummonManager.getSummonSkillLearn(_loc3_.summonInfo.uniqueID);
               }
               for each(_loc7_ in _loc6_)
               {
                  if(_loc7_.skillID == _loc4_.rageSkill2)
                  {
                     _loc5_ = int(_loc4_.rageSkill2);
                     break;
                  }
               }
               if(_loc5_ == 0)
               {
                  _loc5_ = int(_loc4_.rageSkill);
               }
               if(_loc5_ != _loc4_.rageSkill && _loc5_ != _loc4_.rageSkill2)
               {
                  _loc5_ = int(_loc4_.rageSkill);
               }
               if(_loc5_ != 0)
               {
                  SocketConnection.send(CommandID.SUMMON_RAGE_SKILL,_loc3_.info.roleType,_loc5_);
               }
            }
         }
      }
      
      private static function exec_12(param1:IActionSprite, param2:Boolean = true, param3:Boolean = true) : void
      {
         var _loc8_:BaseAction = null;
         var _loc10_:ItemFallInfo = null;
         var _loc11_:BaseAction = null;
         var _loc12_:ItemFallInfo = null;
         if(normalAttackForbidden)
         {
            _loc10_ = ItemManager.getNearDrop(param1);
            if(_loc10_ != null)
            {
               param1.execAction(new PickupAction(ActionXMLInfo.getInfo(10006),_loc10_.onlyID,param2));
            }
            return;
         }
         var _loc4_:uint = uint(RoleXMLInfo.getSkillID(param1.spriteID));
         if(param1 is ActorModel)
         {
            if(MainManager.actorInfo.skillMonsterID > 0)
            {
               _loc4_ = uint(RoleXMLInfo.getSkillID(MainManager.actorInfo.skillMonsterID));
            }
            else if((param1 as ActorModel).info.isTurnBack)
            {
               _loc4_ = uint(RoleXMLInfo.getTurnBackSkillID(param1.spriteID));
            }
         }
         if(_loc4_ == 0)
         {
            return;
         }
         var _loc5_:SkillLevelInfo = SkillXMLInfo.getLevelInfo(_loc4_,1);
         if(_loc5_ == null)
         {
            return;
         }
         if(_loc5_.actionID == 0)
         {
            return;
         }
         var _loc6_:uint = _loc5_.actionID;
         var _loc7_:ActionInfo = ActionXMLInfo.getInfo(_loc6_);
         var _loc9_:Array = param1.actionManager.getTypes(ActionType.SKILL,ActionType.NORMAL_ATTACK);
         if(_loc9_.length > 0)
         {
            if(param3)
            {
               _loc11_ = _loc9_[0];
               _loc4_ = _loc11_.info.skillID;
               if(_loc4_ > 0)
               {
                  if(MainManager.actorInfo.isTurnBack)
                  {
                     _loc4_ = SkillXMLInfo.getTurnBackCarom(_loc4_);
                  }
                  else
                  {
                     _loc4_ = SkillXMLInfo.getCaromID(_loc4_);
                  }
                  if(_loc4_ > 0)
                  {
                     _loc5_ = SkillXMLInfo.getLevelInfo(_loc4_,1);
                     _loc6_ = SkillXMLInfo.getActionID(_loc4_,1);
                     if(_loc6_)
                     {
                        _loc7_ = ActionXMLInfo.getInfo(_loc6_);
                        if(_loc7_)
                        {
                           _loc7_.skillID = _loc4_;
                           param1.execAction(new SkillAction(_loc7_,_loc5_,param1.getTroop(),MainManager.roleType,param2));
                        }
                     }
                  }
               }
            }
            else
            {
               _loc7_.skillID = _loc4_;
               _loc8_ = new SkillAction(_loc7_,_loc5_,param1.getTroop(),MainManager.roleType,param2);
            }
         }
         else if(param1.h > 10)
         {
            _loc4_ = SkillXMLInfo.getAirID(_loc4_);
            if(_loc4_ > 0)
            {
               _loc6_ = SkillXMLInfo.getActionID(_loc4_,1);
               if(_loc6_)
               {
                  _loc7_ = ActionXMLInfo.getInfo(_loc6_);
                  _loc5_ = SkillXMLInfo.getLevelInfo(_loc4_,1);
                  if(_loc7_)
                  {
                     _loc7_.skillID = _loc4_;
                     _loc8_ = new SkillAction(_loc7_,_loc5_,param1.getTroop(),MainManager.roleType,param2);
                     param1.execAction(_loc8_);
                  }
               }
            }
         }
         else if(param1.h == 0)
         {
            if(param1.actionManager.hasSubTypes(SubType.RUN))
            {
               _loc4_ = SkillXMLInfo.getRunID(_loc4_);
               if(_loc4_ > 0)
               {
                  _loc6_ = SkillXMLInfo.getActionID(_loc4_,1);
                  if(_loc6_)
                  {
                     _loc7_ = ActionXMLInfo.getInfo(_loc6_);
                     _loc5_ = SkillXMLInfo.getLevelInfo(_loc4_,1);
                     if(_loc7_)
                     {
                        _loc7_.skillID = _loc4_;
                        _loc8_ = new SkillAction(_loc7_,_loc5_,param1.getTroop(),MainManager.roleType,param2);
                        param1.execAction(_loc8_);
                     }
                  }
               }
            }
            else
            {
               _loc12_ = ItemManager.getNearDrop(param1);
               if(_loc12_ != null)
               {
                  Logger.info(null,"正在拾取：" + _loc12_.onlyID);
                  _loc8_ = new PickupAction(ActionXMLInfo.getInfo(10006),_loc12_.onlyID,param2);
               }
               else
               {
                  _loc7_.skillID = _loc4_;
                  _loc8_ = new SkillAction(_loc7_,_loc5_,param1.getTroop(),MainManager.roleType,param2);
               }
               param1.execAction(_loc8_);
            }
         }
      }
      
      private static function exec_14(param1:IActionSprite, param2:Boolean = true) : void
      {
         var _loc3_:int = 0;
         if(MapManager.mapInfo.id == 1092001)
         {
            return;
         }
         if(MapManager.isFightMap == false)
         {
            _loc3_ = int(ActivityExchangeTimesManager.getTimes(11265));
            if(_loc3_ == 0)
            {
               RideManager.changeRide(0);
            }
            else if(RideManager.callRideID > 0)
            {
               RideManager.changeRide(0);
            }
            else
            {
               RideManager.doChangeRide(_loc3_);
            }
         }
         if(MapManager.isFightMap && RideManager.rideSkill > 0)
         {
            SocketConnection.send(CommandID.SUMMON_RAGE_SKILL,RideManager.callRideID,RideManager.rideSkill);
            RideManager.rideSkill = 0;
         }
      }
      
      private static function processShentong(param1:IActionSprite, param2:Boolean, param3:int) : Boolean
      {
         if(shentongSkillForbidden)
         {
            return false;
         }
         var _loc4_:KeyInfo = SummonShenTongManager.getSkillInfoByFuncID(param3);
         if(_loc4_)
         {
            KeySkillProcess.exec(MainManager.actorModel,_loc4_);
            return true;
         }
         return false;
      }
      
      private static function exec_16(param1:IActionSprite, param2:Boolean = true) : void
      {
         var _loc3_:int = 0;
         var _loc4_:KeyInfo = null;
         if(MapManager.isFightMap)
         {
            _loc3_ = WeaponGildManager.getActorGildSkillID();
            if(_loc3_ > 0)
            {
               _loc4_ = new KeyInfo();
               _loc4_.dataID = _loc3_;
               _loc4_.lv = 1;
               KeySkillProcess.exec(MainManager.actorModel,_loc4_);
            }
         }
      }
      
      private static function exec_29(param1:IActionSprite, param2:Boolean = true) : void
      {
         if(magicChangeWhenPressKey == false)
         {
            return;
         }
         if(MapManager.mapInfo.id == 1092001)
         {
            return;
         }
         if(MagicChangeManager.instance.getCurrentInfo())
         {
            TextAlert.show("正在变身中，不能进行该操作！",16711680);
         }
         else if(MagicChangeManager.instance.getReadyInfo() == null)
         {
            TextAlert.show("小侠士，请先设置要出战的英雄战魂！",16711680);
         }
         else
         {
            MagicChangeManager.instance.callFight();
         }
      }
      
      private static function callSummonHandle(param1:IActionSprite, param2:Boolean = true) : void
      {
         if(MapManager.mapInfo.mapType == MapType.PVE || MapManager.mapInfo.mapType == MapType.PVP)
         {
            SummonManager.callSummonFight();
         }
      }
      
      private static function callSoulHandle(param1:IActionSprite, param2:Boolean = true) : void
      {
         if(MapManager.mapInfo.mapType == MapType.PVE)
         {
            HeroSoulManager.callSoulForPVE();
         }
      }
   }
}

