package com.gfp.core.action.normal
{
   import com.gfp.core.CommandID;
   import com.gfp.core.Constant;
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.constants.ActionType;
   import com.gfp.core.action.data.AttackInfo;
   import com.gfp.core.action.events.ActionEvent;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.RoleXMLInfo;
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.controller.MoveControl;
   import com.gfp.core.info.fight.SkillInfo;
   import com.gfp.core.info.fight.SkillLevelInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.Bridge;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.SkillManager;
   import com.gfp.core.manager.TimeIntervalManager;
   import com.gfp.core.manager.UserManager;
   import com.gfp.core.manager.WeaponGildManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.sound.SoundManager;
   import com.gfp.core.ui.alert.TextAlert;
   import com.gfp.core.utils.Direction;
   import com.gfp.core.utils.SkillType;
   import com.gfp.core.utils.TextFormatUtil;
   import flash.geom.Point;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   
   public class SkillAction extends BaseSkillAction
   {
      
      private static var soundHowls:Array;
      
      private static var soundHowlLen:int;
      
      private static const colors:Array = [64767,16734713,2031360,16750848,16088070,15925503,15925503,16088070];
      
      private static const borderColors:Array = [6230,4325404,14872,8797440,3813163,3812154,3812154,3813163];
      
      private var _attackInfo:AttackInfo;
      
      private var _roleID:uint;
      
      private var _startTime:Number;
      
      private var _monsterID:int;
      
      private var VIEWS:Array = [50101,60101,70101,80101,100101,110101];
      
      private var preSentTime:uint;
      
      public function SkillAction(param1:ActionInfo, param2:SkillLevelInfo = null, param3:int = 0, param4:uint = 0, param5:Boolean = true, param6:Boolean = false, param7:Boolean = false, param8:int = 0)
      {
         super(param1,param2,param3,param5);
         if(_skillInfo)
         {
            this._attackInfo = _skillInfo.attackInfo;
         }
         this._roleID = param4;
      }
      
      private static function showTextAlert(param1:SkillLevelInfo) : void
      {
         var _loc2_:String = null;
         if(param1)
         {
            _loc2_ = TextFormatUtil.substitute(CoreLanguageDefine.TEXTALERT_MSG_ARR[3],param1.lv.toString());
            TextAlert.show(_loc2_ + " " + param1.name,colors[MainManager.roleType - 1],borderColors[MainManager.roleType - 1]);
         }
      }
      
      private static function playSoundHowl(param1:uint) : void
      {
         if(soundHowls == null)
         {
            soundHowls = RoleXMLInfo.soundHowlMap.getValue(param1);
            soundHowlLen = soundHowls.length;
         }
         if(soundHowlLen > 0)
         {
            if(Math.random() > 0.8)
            {
               SoundManager.playSound(ClientConfig.getSoundHowl(soundHowls[int(Math.random() * soundHowlLen)]),0,false,0.5);
            }
         }
      }
      
      private function getViewID() : int
      {
         var _loc1_:int = int(Bridge.TransfigurationXMLInfo.getResID(this._monsterID));
         if(_loc1_ != 0)
         {
            return this.VIEWS[_loc1_ - 1];
         }
         return 20001;
      }
      
      private function hasSkill(param1:uint) : Boolean
      {
         var _loc2_:uint = 0;
         var _loc3_:Vector.<SkillInfo> = null;
         var _loc4_:SkillInfo = null;
         if(param1 != 0)
         {
            _loc2_ = uint(this._monsterID);
            _loc3_ = RoleXMLInfo.getMonsterSkills(_loc2_);
            for each(_loc4_ in _loc3_)
            {
               if(_loc4_.id == param1)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      override protected function initNodeLater() : void
      {
         this._startTime = getTimer();
         super.initNodeLater();
         if(this._roleID > 0)
         {
            playSoundHowl(this._roleID);
         }
         if(_info.skillID)
         {
            if(isNet)
            {
               if(Boolean(_info.type == ActionType.NORMAL_ATTACK) && Boolean(this._attackInfo) && Boolean(MapManager.mapInfo))
               {
                  if(MapManager.mapInfo.mapType == MapType.PVP)
                  {
                     this.sendToSkill(_info.skillID,_target.x,_target.y,_target.h);
                  }
                  else if(this._roleID == Constant.ROLE_TYPE_DARGON || this._roleID == Constant.ROLE_TYPE_HORSE)
                  {
                     this.sendToSkill(_info.skillID,_target.x,_target.y,_target.h);
                  }
                  else if(UserManager.regionHit(_target.x,_target.y,_troop,this._attackInfo.regionX,this._attackInfo.regionY,_target.direction))
                  {
                     this.sendToSkill(_info.skillID,_target.x,_target.y,_target.h);
                  }
               }
               else
               {
                  showTextAlert(_skillInfo);
                  if(_info.skillID == WeaponGildManager.getActorGildSkillID())
                  {
                     SocketConnection.send(CommandID.FIGHT_ACTIVITY_EFFECT,4,_info.skillID,0);
                  }
                  else
                  {
                     this.sendToSkill(_info.skillID,_target.x,_target.y,_target.h);
                  }
               }
               MainManager.actorInfo.lastWalkPoint = new Point(_target.x,_target.y);
            }
         }
         if(_target.hasEventListener(ActionEvent.ACTION_SKILL))
         {
            _target.addDispatcher(new ActionEvent(ActionEvent.ACTION_SKILL,_info));
         }
      }
      
      override public function destroy() : void
      {
         if(_target.hasEventListener(ActionEvent.ACTION_SKILL))
         {
            _target.addDispatcher(new ActionEvent(ActionEvent.ACTION_SKILL,_info));
         }
         if(_info.skillID == 100701)
         {
            this.sendStandCmd();
         }
         super.destroy();
      }
      
      private function sendToSkill(param1:uint, param2:uint, param3:uint, param4:uint) : void
      {
         var _loc9_:uint = 0;
         var _loc5_:uint = TimeIntervalManager.calculateServer();
         var _loc6_:uint = TimeIntervalManager.calculateServerMillisecond();
         this.preSentTime = _loc5_;
         var _loc7_:ByteArray = new ByteArray();
         var _loc8_:int = RoleXMLInfo.getSkillID(MainManager.roleType);
         if(SkillXMLInfo.getType(param1) == SkillType.SKILL_TYPE_NORM && _loc8_ != param1 && MainManager.actorInfo.magicID == 0 && SkillManager.preSkillID != 0)
         {
            _loc9_ = SkillManager.preSkillID;
            if(param1 != SkillXMLInfo.getRunID(_loc9_) && param1 != SkillXMLInfo.getAirID(_loc9_) && param1 != SkillXMLInfo.getCaromID(_loc9_) && param1 != SkillXMLInfo.getTurnBackCarom(_loc9_))
            {
               param1 = uint(_loc8_);
            }
         }
         SkillManager.preSkillID = param1;
         _loc7_.writeUnsignedInt(param1);
         _loc7_.writeUnsignedInt(param2);
         _loc7_.writeUnsignedInt(param3);
         _loc7_.writeUnsignedInt(param4);
         _loc7_.writeUnsignedInt(_loc5_);
         _loc7_.writeUnsignedInt(_loc6_);
         MoveControl.instance.sendSkill(_loc7_);
      }
      
      private function sendStandCmd() : void
      {
         var _loc1_:ByteArray = new ByteArray();
         var _loc2_:Point = MainManager.actorInfo.lastWalkPoint;
         _loc2_ = _loc2_ == null ? _target.pos : _loc2_;
         _loc1_.writeUnsignedInt(_loc2_.x);
         _loc1_.writeUnsignedInt(_loc2_.y);
         _loc1_.writeUnsignedInt(_target.x);
         _loc1_.writeUnsignedInt(_target.y);
         _loc1_.writeByte(Direction.strToIndex2(_target.direction));
         _loc1_.writeUnsignedInt(TimeIntervalManager.calculateServer());
         _loc1_.writeUnsignedInt(TimeIntervalManager.calculateServerMillisecond());
         SocketConnection.send(CommandID.STAND,_loc1_);
      }
   }
}

