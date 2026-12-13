package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.config.xml.GodXMLInfo;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.config.xml.RoleXMLInfo;
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.events.DataEvent;
   import com.gfp.core.info.GodInstanceInfo;
   import com.gfp.core.info.RoleInfo;
   import com.gfp.core.info.fight.SkillInfo;
   import com.gfp.core.info.item.SingleItemInfo;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.utils.GodStatType;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import org.taomee.net.SocketEvent;
   import org.taomee.utils.StringUtil;
   
   public class GodManager extends EventDispatcher
   {
      
      private static var _instacne:GodManager;
      
      public static var fightGodStageID:int;
      
      public static const GOD_SKILL_INFO_CHANGE:String = "god_skill_info_change";
      
      public static const GOD_INFO_CHANGE:String = "god_info_change";
      
      public static const GOD_LIST_CHANGE:String = "god_list_change";
      
      public static const GOD_EXP_CHANGE:String = "god_exp_change";
      
      public static const GOD_PROPERTY_CHANGE:String = "god_property_change";
      
      public static const GOD_AWAKEN:String = "god_awaken";
      
      private var _godArr:Vector.<GodInstanceInfo>;
      
      private var _newSkillId:int;
      
      private var _newSkillLv:int;
      
      private var _godId:int;
      
      public function GodManager()
      {
         super();
         this._godArr = new Vector.<GodInstanceInfo>();
      }
      
      public static function get instance() : GodManager
      {
         if(_instacne == null)
         {
            _instacne = new GodManager();
         }
         return _instacne;
      }
      
      public function setup() : void
      {
         SocketConnection.addCmdListener(CommandID.GOD_GETINFO,this.onGetGodInfo);
         SocketConnection.addCmdListener(CommandID.GOD_AWAKEN,this.responseAwaken);
         SocketConnection.addCmdListener(CommandID.GOD_EXP_CHANGE,this.responseExpChange);
         SocketConnection.addCmdListener(CommandID.GOD_PROPERTY_CHANGE,this.responsePropertyChange);
         SocketConnection.send(CommandID.GOD_GETINFO);
      }
      
      private function onGetGodInfo(param1:SocketEvent) : void
      {
         var _loc5_:GodInstanceInfo = null;
         SocketConnection.removeCmdListener(CommandID.GOD_GETINFO,this.onGetGodInfo);
         this._godArr = new Vector.<GodInstanceInfo>();
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = new GodInstanceInfo();
            _loc5_.roleType = _loc2_.readUnsignedInt();
            this.addGodInsance(_loc5_,_loc2_);
            _loc4_++;
         }
      }
      
      private function responsePropertyChange(param1:SocketEvent) : void
      {
         var _loc5_:Number = NaN;
         var _loc6_:uint = 0;
         var _loc7_:uint = 0;
         var _loc8_:UserModel = null;
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:GodInstanceInfo = this.getGodInfoByGodId(_loc3_);
         if(_loc4_)
         {
            _loc4_.sate = _loc2_.readUnsignedInt();
            _loc4_.level = _loc2_.readShort();
            _loc5_ = _loc4_.exp;
            _loc6_ = _loc2_.readUnsignedInt();
            _loc7_ = _loc2_.readUnsignedInt();
            _loc4_.exp = _loc7_ + (_loc6_ << 32);
            if(MapManager.mapInfo.mapType != MapType.STAND && _loc4_.exp - _loc5_ > 0 && fightGodStageID > 0)
            {
               _loc8_ = UserManager.getModel(fightGodStageID);
               if(_loc8_)
               {
                  NumberManager.showExp(_loc8_,_loc4_.exp - _loc5_);
               }
            }
            _loc4_.currentAtk = _loc2_.readUnsignedInt();
            _loc4_.currentCrit = _loc2_.readUnsignedInt();
            _loc4_.currentHit = _loc2_.readUnsignedInt();
            _loc4_.power = _loc2_.readUnsignedInt();
            dispatchEvent(new DataEvent(GOD_PROPERTY_CHANGE,_loc4_));
         }
      }
      
      public function awaken(param1:int) : void
      {
         if(Boolean(this.getFightingGod()) && this.getFightingGod().roleType == param1)
         {
            AlertManager.showSimpleAlarm("小侠士，出战中的守护神不能觉醒哦！");
            return;
         }
         SocketConnection.send(CommandID.GOD_AWAKEN,param1);
      }
      
      private function responseAwaken(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:GodInstanceInfo = new GodInstanceInfo();
         _loc3_.roleType = _loc2_.readUnsignedInt();
         this.addGodInsance(_loc3_,_loc2_);
         var _loc4_:int = GodXMLInfo.getConfigInfo(_loc3_.roleType).needGodID;
         this.removeGodByType(_loc4_);
         dispatchEvent(new DataEvent(GOD_AWAKEN,_loc3_));
         dispatchEvent(new DataEvent(GOD_PROPERTY_CHANGE,_loc3_));
      }
      
      public function addExp(param1:GodInstanceInfo, param2:int) : void
      {
         SocketConnection.send(CommandID.GOD_EXP_CHANGE,param1.roleType,param2);
      }
      
      private function responseExpChange(param1:SocketEvent) : void
      {
         var _loc6_:int = 0;
         var _loc7_:uint = 0;
         var _loc8_:uint = 0;
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:int = int(_loc2_.readUnsignedInt());
         var _loc5_:GodInstanceInfo = this.getGodInfoByGodId(_loc4_);
         if(_loc5_)
         {
            _loc6_ = _loc5_.level;
            _loc5_.sate = _loc2_.readUnsignedInt();
            _loc5_.level = _loc2_.readShort();
            if(ActivityExchangeTimesManager.getTimes(12725) == 3)
            {
               if(_loc6_ < 100 && _loc5_.level >= 100)
               {
                  if(ActivityExchangeTimesManager.getTimes(12706) <= 0)
                  {
                     ActivityExchangeCommander.exchange(12706);
                  }
               }
            }
            _loc7_ = _loc2_.readUnsignedInt();
            _loc8_ = _loc2_.readUnsignedInt();
            _loc5_.exp = _loc8_ + (_loc7_ << 32);
            _loc5_.currentAtk = _loc2_.readUnsignedInt();
            _loc5_.currentCrit = _loc2_.readUnsignedInt();
            _loc5_.currentHit = _loc2_.readUnsignedInt();
            _loc5_.power = _loc2_.readUnsignedInt();
            dispatchEvent(new DataEvent(GOD_PROPERTY_CHANGE,_loc5_));
            dispatchEvent(new DataEvent(GOD_EXP_CHANGE,{
               "god":_loc5_,
               "totalExp":_loc3_
            }));
         }
      }
      
      public function callGod(param1:int, param2:int = 0) : void
      {
         SocketConnection.addCmdListener(CommandID.GOD_CALL,this.socketCallGod);
         if(param1 == 1503054)
         {
            param2 = 7;
         }
         SocketConnection.send(CommandID.GOD_CALL,param1,param2);
      }
      
      private function socketCallGod(param1:SocketEvent) : void
      {
         var _loc5_:GodInstanceInfo = null;
         SocketConnection.removeCmdListener(CommandID.GOD_CALL,this.socketCallGod);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:int = int(_loc2_.readUnsignedInt());
         if(_loc4_ > 0)
         {
            ItemManager.removeItem(_loc3_,1);
            _loc5_ = new GodInstanceInfo();
            _loc5_.roleType = _loc4_;
            this.addGodInsance(_loc5_,_loc2_);
            dispatchEvent(new Event(GOD_LIST_CHANGE));
            AlertManager.showSimpleAlarm("小侠士，你成功召唤了 " + RoleXMLInfo.getName(_loc4_) + " 快带上他进入关卡会有意想不到的效果哦");
         }
         else
         {
            AlertManager.showSimpleAlarm("小侠士你已经拥有了此守护神，不能重复召唤");
         }
      }
      
      private function addGodInsance(param1:GodInstanceInfo, param2:ByteArray) : void
      {
         var _loc10_:SkillInfo = null;
         param1.sate = param2.readUnsignedInt();
         param1.level = param2.readShort();
         var _loc3_:uint = param2.readUnsignedInt();
         var _loc4_:uint = param2.readUnsignedInt();
         param1.exp = _loc4_ + (_loc3_ << 32);
         param1.currentAtk = param2.readUnsignedInt();
         param1.currentCrit = param2.readUnsignedInt();
         param1.currentHit = param2.readUnsignedInt();
         param1.power = param2.readUnsignedInt();
         param1.nick = param2.readUTFBytes(16);
         var _loc5_:int = int(param2.readUnsignedInt());
         var _loc6_:Vector.<SkillInfo> = new Vector.<SkillInfo>();
         var _loc7_:Vector.<int> = this.getGodFixSkills(param1.roleType);
         var _loc8_:int = 0;
         while(_loc8_ < _loc5_)
         {
            _loc10_ = new SkillInfo();
            _loc10_.id = param2.readUnsignedInt();
            _loc10_.lv = param2.readUnsignedInt();
            if(_loc7_.indexOf(_loc10_.id) == -1)
            {
               _loc6_.push(_loc10_);
            }
            else
            {
               _loc6_.unshift(_loc10_);
            }
            _loc8_++;
         }
         param1.skillArr = _loc6_;
         this._godArr.push(param1);
         var _loc9_:RoleInfo = RoleXMLInfo.getInfo(param1.roleType);
         if(_loc9_)
         {
            param1.atk = _loc9_.atk;
            param1.duration = _loc9_.atkDuration;
            param1.hp = _loc9_.hp;
            param1.quality = _loc9_.gradation;
         }
      }
      
      public function udpateGodStat(param1:int, param2:int) : void
      {
         SocketConnection.addCmdListener(CommandID.GOD_UPDATE_STAT,this.onUpdateGodStat);
         SocketConnection.send(CommandID.GOD_UPDATE_STAT,param1,param2);
      }
      
      private function onUpdateGodStat(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.GOD_UPDATE_STAT,this.onUpdateGodStat);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:int = int(_loc2_.readUnsignedInt());
         if(_loc4_ == GodStatType.GOD_FIGHT)
         {
            this.setAllGodToRest();
         }
         this.getGodInfoByGodId(_loc3_).sate = _loc4_;
         dispatchEvent(new DataEvent(GOD_INFO_CHANGE,_loc3_));
         dispatchEvent(new Event(GOD_LIST_CHANGE));
      }
      
      private function setAllGodToRest() : void
      {
         var _loc1_:GodInstanceInfo = null;
         for each(_loc1_ in this.godArr)
         {
            _loc1_.sate = GodStatType.GOD_REST;
         }
      }
      
      public function godUseSkill(param1:int, param2:int) : void
      {
         SocketConnection.addCmdListener(CommandID.GOD_USE_SKILL,this.onUseSkill);
         SocketConnection.send(CommandID.GOD_USE_SKILL,param1,param2);
      }
      
      private function onUseSkill(param1:SocketEvent) : void
      {
         var _loc9_:int = 0;
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         ItemManager.removeItem(_loc3_,1);
         this._godId = _loc2_.readUnsignedInt();
         var _loc4_:int = int(_loc2_.readUnsignedInt());
         this._newSkillId = _loc2_.readUnsignedInt();
         this._newSkillLv = _loc2_.readUnsignedInt();
         var _loc5_:int = int(_loc2_.readUnsignedInt());
         var _loc6_:int = this.hasSkill(this._godId,this._newSkillId,this._newSkillLv);
         var _loc7_:GodInstanceInfo = this.getGodInfoByGodId(this._godId);
         var _loc8_:SkillInfo = new SkillInfo();
         _loc8_.id = this._newSkillId;
         _loc8_.lv = this._newSkillLv;
         if(_loc6_ == 2)
         {
            AlertManager.showSimpleAlarm("恭喜你，消耗了一个技能卷轴，随机获得等级为 " + this._newSkillLv + " 级的高等级" + SkillXMLInfo.getName(this._newSkillId) + " 技能");
            this.replaceGodSkill(_loc7_,_loc8_.id,_loc8_);
         }
         else if(_loc6_ == 1)
         {
            AlertManager.showSimpleAlarm("很遗憾，消耗了一个技能卷轴，随机到了已经拥有的 " + this._newSkillLv + " 级 " + SkillXMLInfo.getName(this._newSkillId) + " 技能，无法重复获得。");
         }
         else
         {
            if(this.getGodSkill(this._godId).length < 4)
            {
               AlertManager.showSimpleAlarm("恭喜你,消耗了一个技能卷轴,随机获得了 " + this._newSkillLv + " 级 " + SkillXMLInfo.getName(this._newSkillId) + " 技能");
            }
            else if(_loc5_ != 0)
            {
               _loc9_ = 0;
               while(_loc9_ < _loc7_.skillArr.length)
               {
                  if(_loc7_.skillArr[_loc9_].id == _loc5_)
                  {
                     _loc7_.skillArr.splice(_loc9_,1);
                     AlertManager.showSimpleAlarm("消耗了一个技能卷轴，随机获得了 " + this._newSkillLv + " 级 " + SkillXMLInfo.getName(this._newSkillId) + " 技能，已替换掉已有技能" + SkillXMLInfo.getName(_loc5_));
                     break;
                  }
                  _loc9_++;
               }
            }
            _loc7_.skillArr.push(_loc8_);
            dispatchEvent(new DataEvent(GOD_SKILL_INFO_CHANGE,_loc7_.roleType));
         }
      }
      
      private function confirm() : void
      {
         ModuleManager.turnAppModule("SkillReplacePanel","正在打开技能替换面板",{
            "itemList":this.getGodReplaceAbledSkill(this._godId),
            "callbackFun":this.onReplaceSelect
         });
      }
      
      private function onReplaceSelect(param1:int) : void
      {
         SocketConnection.addCmdListener(CommandID.GOD_REPLACE_SKILL,this.socketSkillreplace);
         SocketConnection.send(CommandID.GOD_REPLACE_SKILL,this._godId,param1,this._newSkillId,this._newSkillLv);
      }
      
      private function socketSkillreplace(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:int = int(_loc2_.readUnsignedInt());
         var _loc5_:int = int(_loc2_.readUnsignedInt());
         var _loc6_:int = int(_loc2_.readUnsignedInt());
         var _loc7_:GodInstanceInfo = this.getGodInfoByGodId(_loc3_);
         var _loc8_:SkillInfo = new SkillInfo();
         _loc8_.id = _loc5_;
         _loc8_.lv = _loc6_;
         this.replaceGodSkill(_loc7_,_loc4_,_loc8_);
      }
      
      private function replaceGodSkill(param1:GodInstanceInfo, param2:int, param3:SkillInfo) : void
      {
         var _loc7_:SkillInfo = null;
         var _loc4_:Vector.<SkillInfo> = param1.skillArr;
         var _loc5_:int = int(_loc4_.length);
         var _loc6_:uint = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = _loc4_[_loc6_];
            if(_loc7_.id == param2)
            {
               _loc4_.splice(_loc6_,1);
               break;
            }
            _loc6_++;
         }
         _loc4_.push(param3);
         dispatchEvent(new DataEvent(GOD_SKILL_INFO_CHANGE,param1.roleType));
      }
      
      public function hasSkill(param1:int, param2:int, param3:int) : int
      {
         var _loc5_:SkillInfo = null;
         var _loc4_:Vector.<SkillInfo> = this.getGodSkill(param1);
         for each(_loc5_ in _loc4_)
         {
            if(_loc5_.id == param2)
            {
               if(_loc5_.lv >= param3)
               {
                  return 1;
               }
               return 2;
            }
         }
         return 0;
      }
      
      public function getGodSkill(param1:int) : Vector.<SkillInfo>
      {
         var _loc2_:GodInstanceInfo = this.getGodInfoByGodId(param1);
         if(_loc2_)
         {
            return _loc2_.skillArr;
         }
         return null;
      }
      
      public function getGodReplaceAbledSkill(param1:int) : Vector.<SkillInfo>
      {
         var _loc3_:Vector.<int> = null;
         var _loc4_:Vector.<SkillInfo> = null;
         var _loc5_:int = 0;
         var _loc2_:GodInstanceInfo = this.getGodInfoByGodId(param1);
         if(_loc2_)
         {
            _loc3_ = this.getGodFixSkills(param1);
            _loc4_ = new Vector.<SkillInfo>();
            _loc5_ = 0;
            while(_loc5_ < _loc2_.skillArr.length)
            {
               if(_loc3_.indexOf(_loc2_.skillArr[_loc5_].id) == -1)
               {
                  _loc4_.push(_loc2_.skillArr[_loc5_]);
               }
               _loc5_++;
            }
            return _loc4_;
         }
         return null;
      }
      
      public function getGodInfoByGodId(param1:int) : GodInstanceInfo
      {
         var _loc2_:GodInstanceInfo = null;
         for each(_loc2_ in this._godArr)
         {
            if(_loc2_.roleType == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function removeGodByType(param1:int) : void
      {
         var _loc2_:int = int(this._godArr.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._godArr[_loc3_].roleType == param1)
            {
               this._godArr.splice(_loc3_,1);
               dispatchEvent(new Event(GOD_LIST_CHANGE));
               return;
            }
            _loc3_++;
         }
      }
      
      public function get godArr() : Vector.<GodInstanceInfo>
      {
         return this._godArr;
      }
      
      public function hasGod(param1:int) : Boolean
      {
         var _loc2_:GodInstanceInfo = null;
         for each(_loc2_ in this.godArr)
         {
            if(_loc2_.roleType == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function getFightingGod() : GodInstanceInfo
      {
         var _loc1_:GodInstanceInfo = null;
         for each(_loc1_ in this._godArr)
         {
            if(_loc1_.sate == GodStatType.GOD_FIGHT)
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      public function updateGodNickName(param1:int, param2:String) : void
      {
         var _loc3_:ByteArray = StringUtil.toByteArray(param2,16);
         SocketConnection.send(CommandID.GOD_CHANGE_NICKNAME,param1,_loc3_);
         SocketConnection.addCmdListener(CommandID.GOD_CHANGE_NICKNAME,this.socketGodChangeNick);
      }
      
      private function socketGodChangeNick(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:String = _loc2_.readUTFBytes(16);
         var _loc5_:GodInstanceInfo = this.getGodInfoByGodId(_loc3_);
         if(_loc5_)
         {
            _loc5_.nick = _loc4_;
            dispatchEvent(new DataEvent(GOD_INFO_CHANGE,_loc3_));
         }
      }
      
      public function getGodFixSkills(param1:int) : Vector.<int>
      {
         var _loc2_:Vector.<int> = new Vector.<int>();
         var _loc3_:RoleInfo = RoleXMLInfo.getInfo(param1);
         _loc2_.push(_loc3_.skillID);
         if(_loc3_.otherSkills)
         {
            _loc2_ = _loc2_.concat(_loc3_.otherSkills);
         }
         return _loc2_;
      }
      
      public function getCanHatchItems() : Vector.<int>
      {
         var _loc4_:SingleItemInfo = null;
         var _loc1_:Array = ItemManager.itemList;
         var _loc2_:Vector.<int> = new Vector.<int>();
         var _loc3_:int = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc4_ = _loc1_[_loc3_] as SingleItemInfo;
            if(ItemXMLInfo.getGodId(_loc4_.itemID) > 0)
            {
               _loc2_.push(_loc4_.itemID);
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function getInstanceByItemID(param1:int) : GodInstanceInfo
      {
         var _loc3_:GodInstanceInfo = null;
         var _loc4_:Vector.<SkillInfo> = null;
         var _loc5_:Vector.<int> = null;
         var _loc6_:int = 0;
         var _loc7_:RoleInfo = null;
         var _loc8_:SkillInfo = null;
         var _loc2_:int = int(ItemXMLInfo.getGodId(param1));
         if(_loc2_)
         {
            _loc3_ = new GodInstanceInfo();
            _loc3_.roleType = _loc2_;
            _loc3_.nick = RoleXMLInfo.getName(_loc2_);
            _loc3_.level = 0;
            _loc3_.exp = 0;
            _loc3_.hatchItemID = param1;
            _loc4_ = new Vector.<SkillInfo>();
            _loc5_ = this.getGodFixSkills(_loc2_);
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               _loc8_ = new SkillInfo();
               _loc8_.id = _loc5_[_loc6_];
               _loc8_.lv = 1;
               _loc4_.push(_loc8_);
               _loc6_++;
            }
            _loc3_.skillArr = _loc4_;
            _loc7_ = RoleXMLInfo.getInfo(_loc2_);
            if(_loc7_)
            {
               _loc3_.atk = _loc7_.atk;
               _loc3_.duration = _loc7_.atkDuration;
               _loc3_.hp = _loc7_.hp;
               _loc3_.quality = _loc7_.gradation;
            }
            return _loc3_;
         }
         return null;
      }
   }
}

