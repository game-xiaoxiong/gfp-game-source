package com.gfp.core.config.xml
{
   import com.gfp.core.action.data.AttackInfo;
   import com.gfp.core.action.data.HitEffInfo;
   import com.gfp.core.action.data.RemoteInfo;
   import com.gfp.core.buff.BuffInfo;
   import com.gfp.core.config.AttributeConfig;
   import com.gfp.core.info.BaseBuffConfigInfo;
   import com.gfp.core.info.fight.BuffConfigInfo;
   import com.gfp.core.info.fight.PointEffectConfigInfo;
   import com.gfp.core.info.fight.SkillConfigInfo;
   import com.gfp.core.info.fight.SkillExtraEffectInfo;
   import com.gfp.core.info.fight.SkillInfo;
   import com.gfp.core.info.fight.SkillLevelInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.SkillManager;
   import com.gfp.core.utils.SkillType;
   import flash.net.registerClassAlias;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   import org.taomee.ds.HashMap;
   
   public class SkillXMLInfo
   {
      
      private static var _infoMap:HashMap;
      
      private static var _buffMap:HashMap;
      
      private static var _baseBuffMap:HashMap;
      
      private static var _effectMap:HashMap;
      
      private static var _cacheSkillInfoArr:Array;
      
      private static var _buffArr:Array;
      
      private static var _buffBaseArr:Array;
      
      private static var _effectArr:Array;
      
      private static var _info:SkillConfigInfo;
      
      private static const LAB_SKILL:String = "Skill";
      
      private static const LAB_LEVEL:String = "Level";
      
      private static const LAB_HITEFFECT:String = "HitEffect";
      
      private static const LAB_REMOTE:String = "Remote";
      
      private static const LAB_ATTACKINFO:String = "AttackInfo";
      
      private static const LAB_EXTRAEFFECT:String = "ExtraEffect";
      
      private static const LAB_BUFF:String = "Buff";
      
      private static const LAB_HITBUFF:String = "HitBuff";
      
      private static const ITEMNAME:String = "skillInfo";
      
      private static var xmlClass:Class = SkillXMLInfo_xmlClass;
      
      setup();
      
      public function SkillXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc3_:Object = null;
         var _loc4_:SkillConfigInfo = null;
         var _loc5_:BuffConfigInfo = null;
         var _loc6_:BaseBuffConfigInfo = null;
         var _loc7_:PointEffectConfigInfo = null;
         registerClassAlias("Vector.<RemoteInfo>",Vector.<RemoteInfo> as Class);
         registerClassAlias("Vector.<SkillExtraEffectInfo>",Vector.<SkillExtraEffectInfo> as Class);
         registerClassAlias("org.taomee.ds.HashMap.HashMap",HashMap);
         registerClassAlias("com.gfp.core.info.fight.SkillConfigInfo",SkillConfigInfo);
         registerClassAlias("com.gfp.core.info.fight.SkillLevelInfo",SkillLevelInfo);
         registerClassAlias("com.gfp.core.info.fight.SkillExtraEffectInfo",SkillExtraEffectInfo);
         registerClassAlias("com.gfp.core.action.RemoteInfo",RemoteInfo);
         registerClassAlias("com.gfp.core.action.AttackInfo",AttackInfo);
         registerClassAlias("com.gfp.core.action.HitEffInfo",HitEffInfo);
         registerClassAlias("com.gfp.core.buff.BuffInfo",BuffInfo);
         registerClassAlias("com.gfp.core.info.fight.BuffConfigInfo",BuffConfigInfo);
         registerClassAlias("com.gfp.core.info.BaseBuffConfigInfo",BaseBuffConfigInfo);
         registerClassAlias("com.gfp.core.info.fight.PointEffectConfigInfo",PointEffectConfigInfo);
         _infoMap = new HashMap();
         _buffMap = new HashMap();
         _baseBuffMap = new HashMap();
         _effectMap = new HashMap();
         var _loc1_:uint = uint(getTimer());
         var _loc2_:ByteArray = new ByteArray();
         _loc2_ = new xmlClass();
         _loc2_.uncompress();
         _loc3_ = _loc2_.readObject();
         _cacheSkillInfoArr = _loc3_.skill;
         _buffArr = _loc3_.buff;
         _buffBaseArr = _loc3_.buffBase;
         _effectArr = _loc3_.effect;
         if(_cacheSkillInfoArr)
         {
            for each(_loc4_ in _cacheSkillInfoArr)
            {
               _loc4_.initLevels();
               _infoMap.add(_loc4_.id,_loc4_);
            }
         }
         if(_buffArr)
         {
            for each(_loc5_ in _buffArr)
            {
               _buffMap.add(_loc5_.id,_loc5_);
            }
         }
         if(_buffBaseArr)
         {
            for each(_loc6_ in _buffBaseArr)
            {
               _baseBuffMap.add(_loc6_.buffID,_loc6_);
            }
         }
         if(_effectArr)
         {
            for each(_loc7_ in _effectArr)
            {
               _effectMap.add(_loc7_.effectID,_loc7_);
            }
         }
         WebTraceLog.log("[SkillXMLInfo]" + (getTimer() - _loc1_));
      }
      
      public static function exportByteArray(param1:XML) : ByteArray
      {
         _cacheSkillInfoArr = [];
         _buffArr = [];
         _buffBaseArr = [];
         _effectArr = [];
         initParse(param1);
         var _loc2_:Object = new Object();
         _loc2_.skill = _cacheSkillInfoArr;
         _loc2_.buff = _buffArr;
         _loc2_.buffBase = _buffBaseArr;
         _loc2_.effect = _effectArr;
         var _loc3_:ByteArray = new ByteArray();
         _loc3_.writeObject(_loc2_);
         _loc3_.compress();
         return _loc3_;
      }
      
      public static function setupXML(param1:XML) : void
      {
         _infoMap.clear();
         _buffArr.length = 0;
         _buffBaseArr.length = 0;
         _effectArr.length = 0;
         initParse(param1);
      }
      
      public static function emptyFunction() : void
      {
      }
      
      private static function initParse(param1:XML) : void
      {
         var _loc3_:XML = null;
         var _loc4_:XMLList = null;
         var _loc5_:XML = null;
         var _loc6_:XMLList = null;
         var _loc7_:XML = null;
         var _loc8_:XMLList = null;
         var _loc9_:XML = null;
         var _loc10_:SkillConfigInfo = null;
         var _loc11_:XMLList = null;
         var _loc12_:XML = null;
         var _loc13_:XMLList = null;
         var _loc14_:SkillLevelInfo = null;
         var _loc15_:XML = null;
         var _loc16_:BuffConfigInfo = null;
         var _loc17_:BaseBuffConfigInfo = null;
         var _loc18_:PointEffectConfigInfo = null;
         var _loc2_:XMLList = param1.elements(LAB_SKILL);
         for each(_loc3_ in _loc2_)
         {
            _loc10_ = new SkillConfigInfo();
            parseSkillConfig(_loc10_,_loc3_);
            _loc11_ = _loc3_.elements(LAB_LEVEL);
            for each(_loc12_ in _loc11_)
            {
               _loc14_ = new SkillLevelInfo();
               _loc14_.name = _loc10_.name;
               parseSkillLevel(_loc14_,_loc12_);
               parseHitEffect(_loc14_,_loc12_);
               parseRemote(_loc14_,_loc12_);
               parseAttackInfo(_loc14_,_loc12_);
               parseBuff(_loc14_,_loc12_);
               parseHitBuff(_loc14_,_loc12_);
               _loc10_.levels.add(_loc14_.lv,_loc14_);
               _loc10_.levelsObj[_loc14_.lv] = _loc14_;
            }
            _loc13_ = _loc3_.elements(LAB_EXTRAEFFECT);
            if(_loc13_.length())
            {
               _loc10_.extraEffects = new Vector.<SkillExtraEffectInfo>();
               for each(_loc15_ in _loc13_)
               {
                  _loc10_.extraEffects.push(new SkillExtraEffectInfo(_loc15_));
               }
            }
            if(_loc10_.id != 0)
            {
               _infoMap.add(_loc10_.id,_loc10_);
               _cacheSkillInfoArr.push(_loc10_);
            }
         }
         _loc4_ = param1.elements("SkillBuff");
         for each(_loc5_ in _loc4_)
         {
            _loc16_ = new BuffConfigInfo(_loc5_);
            _buffMap.add(_loc16_.id,_loc16_);
            _buffArr.push(_loc16_);
         }
         _loc6_ = param1.elements("BaseBuff");
         for each(_loc7_ in _loc6_)
         {
            _loc17_ = new BaseBuffConfigInfo(_loc7_);
            _baseBuffMap.add(_loc17_.buffID,_loc17_);
            _buffBaseArr.push(_loc17_);
         }
         _loc8_ = param1.elements("PointEffect");
         for each(_loc9_ in _loc8_)
         {
            _loc18_ = new PointEffectConfigInfo(_loc9_);
            _effectMap.add(_loc18_.effectID,_loc18_);
            _effectArr.push(_loc18_);
         }
      }
      
      private static function parseSkillConfig(param1:SkillConfigInfo, param2:XML) : void
      {
         var _loc3_:String = null;
         param1.id = uint(param2.@id);
         param1.resID = uint(param2.@resID);
         param1.type = int(param2.@type);
         param1.caromID = uint(param2.@caromID);
         param1.turnBackCarom = uint(param2.@turnBackCarom);
         param1.airID = uint(param2.@airID);
         param1.runID = uint(param2.@runID);
         param1.name = String(param2.@name);
         param1.bruiseMonsterActionID = int(param2.@bruiseMonsterActionID);
         param1.autoConfig = uint(param2.@Auto_config);
         param1.roleType = uint(param2.@Role_type);
         param1.baseMpPer = uint(param2.@BaseMpPer);
         param1.basePercent = uint(param2.@Base_percent);
         param1.stepPercent = uint(param2.@Step_percent);
         if(param1.autoConfig == 1)
         {
            param1.addType = uint(param2.@Add_type);
            param1.addStart = uint(param2.@Add_start);
            param1.addStep = uint(param2.@Add_step);
            _loc3_ = String(param2.@PreSkill);
            if(Boolean(_loc3_) && _loc3_ != "")
            {
               param1.preSkill = _loc3_.split(",");
            }
         }
         else if(param1.autoConfig == 2)
         {
            param1.baseExtra = uint(param2.@Base_extra);
            param1.stepExtra = uint(param2.@Step_extra);
            _loc3_ = String(param2.@PreSkill);
            if(Boolean(_loc3_) && _loc3_ != "")
            {
               param1.preSkill = _loc3_.split(",");
            }
         }
         param1.learnItem = uint(param2.@learnItem);
         param1.funcType = uint(param2.@funcType);
         param1.useEffect = uint(param2.@useEffect);
         param1.isLoop = uint(param2.@isLoop) == 1;
      }
      
      private static function parseSkillLevel(param1:SkillLevelInfo, param2:XML) : void
      {
         param1.resID = uint(param2.@resID);
         param1.lv = uint(param2.@lv);
         param1.actionID = uint(param2.@actionID);
         param1.duration = int(param2.@duration);
         param1.useLv = uint(param2.@useLv);
         param1.desc = String(param2.@desc);
         param1.hp = uint(param2.@hp);
         param1.mp = uint(param2.parent().@mp);
         if("@mp" in param2)
         {
            param1.mp = uint(param2.@mp);
         }
         param1.sp = uint(param2.@sp);
         param1.attriDamage = uint(param2.@AttriDamage);
         param1.extraDamage = uint(param2.@ExtraDamage);
         param1.costSkillPoint = uint(param2.@ConsumeSP);
         param1.cd = int(param2.@cd);
         param1.cdFlag = int(param2.@CdFlag);
         var _loc3_:String = param2.@needItem;
         if(_loc3_.length > 0)
         {
            param1.needItem = _loc3_.split(",");
         }
         param1.stars = uint(param2.@stars);
         param1.coins = uint(param2.@coin);
         param1.exAtk = int(param2.@exAtk);
         param1.exCrit = int(param2.@exCrit);
         param1.exDef = int(param2.@exDef);
         param1.exDodge = int(param2.@exDodge);
         param1.exHit = int(param2.@exHit);
         param1.exHp = int(param2.@exHp);
         param1.exMp = int(param2.@exMp);
      }
      
      private static function parseHitEffect(param1:SkillLevelInfo, param2:XML) : void
      {
         var _loc3_:XML = null;
         if(LAB_HITEFFECT in param2)
         {
            _loc3_ = param2.elements(LAB_HITEFFECT)[0];
            if(_loc3_)
            {
               param1.hitEffInfo = new HitEffInfo();
               param1.hitEffInfo.id = uint(_loc3_.@id);
               param1.hitEffInfo.startTime = int(_loc3_.@startTime);
               param1.hitEffInfo.duration = int(_loc3_.@duration);
               param1.hitEffInfo.repeat = int(_loc3_.@repeat);
            }
         }
      }
      
      private static function parseRemote(param1:SkillLevelInfo, param2:XML) : void
      {
         var _loc3_:XMLList = null;
         var _loc4_:XML = null;
         var _loc5_:RemoteInfo = null;
         var _loc6_:int = 0;
         if(LAB_REMOTE in param2)
         {
            _loc3_ = param2.elements(LAB_REMOTE);
            for each(_loc4_ in _loc3_)
            {
               if(param1.remoteInfos == null)
               {
                  param1.remoteInfos = new Vector.<RemoteInfo>();
               }
               _loc5_ = new RemoteInfo();
               _loc5_.id = uint(_loc4_.@id);
               _loc5_.type = int(_loc4_.@type);
               _loc5_.startTime = int(_loc4_.@startTime);
               _loc5_.duration = int(_loc4_.@duration);
               _loc5_.repeat = int(_loc4_.@repeat);
               _loc5_.offX = int(_loc4_.@offX);
               _loc5_.offY = int(_loc4_.@offY);
               _loc6_ = int(_loc4_.@diraction);
               _loc5_.diraction = int(_loc4_.@diraction);
               _loc5_.dist = int(_loc4_.@dist);
               _loc5_.radius = int(_loc4_.@radius);
               _loc5_.funcVal = String(_loc4_.@func);
               param1.remoteInfos.push(_loc5_);
            }
         }
      }
      
      private static function parseAttackInfo(param1:SkillLevelInfo, param2:XML) : void
      {
         var _loc3_:XML = null;
         if(LAB_ATTACKINFO in param2)
         {
            _loc3_ = param2.elements(LAB_ATTACKINFO)[0];
            if(_loc3_)
            {
               param1.attackInfo = new AttackInfo();
               param1.attackInfo.startTime = int(_loc3_.@startTime);
               param1.attackInfo.regionX = int(_loc3_.@regionX);
               param1.attackInfo.regionY = int(_loc3_.@regionY);
            }
         }
      }
      
      private static function parseBuff(param1:SkillLevelInfo, param2:XML) : void
      {
         var _loc3_:XML = null;
         if(LAB_BUFF in param2)
         {
            _loc3_ = param2.elements(LAB_BUFF)[0];
            if(_loc3_)
            {
               param1.buffInfo = new BuffInfo();
               param1.buffInfo.id = uint(_loc3_.@id);
               param1.buffInfo.duration = int(_loc3_.@duration);
               param1.buffInfo.repeat = int(_loc3_.@repeat);
               param1.buffInfo.align = int(_loc3_.@align);
               param1.buffInfo.layer = uint(_loc3_.@layer);
               param1.buffInfo.offX = int(_loc3_.@offX);
               param1.buffInfo.offY = int(_loc3_.@offY);
            }
         }
      }
      
      private static function parseHitBuff(param1:SkillLevelInfo, param2:XML) : void
      {
         var _loc3_:XML = null;
         if(LAB_HITBUFF in param2)
         {
            _loc3_ = param2.elements(LAB_HITBUFF)[0];
            if(_loc3_)
            {
               param1.hitBuffInfo = new BuffInfo();
               param1.hitBuffInfo.id = uint(_loc3_.@id);
               param1.hitBuffInfo.duration = int(_loc3_.@duration);
               param1.hitBuffInfo.align = int(_loc3_.@align);
               param1.hitBuffInfo.layer = uint(_loc3_.@layer);
               param1.hitBuffInfo.offX = int(_loc3_.@offX);
               param1.hitBuffInfo.offY = int(_loc3_.@offY);
            }
         }
      }
      
      public static function getInfos() : Array
      {
         return _infoMap.getValues();
      }
      
      public static function getRoleInfos(param1:uint) : Array
      {
         var startID:uint = 0;
         var endID:uint = 0;
         var roleType:uint = param1;
         startID = uint(roleType * 100000) + 1;
         endID = uint((roleType + 1) * 100000);
         var all:Array = getInfos();
         var roleInfos:Array = all.filter(function(param1:SkillConfigInfo, param2:uint, param3:Array):Boolean
         {
            if(param1.id >= startID && param1.id < endID)
            {
               return true;
            }
            return false;
         });
         return roleInfos;
      }
      
      public static function getInfo(param1:uint) : SkillConfigInfo
      {
         return _infoMap.getValue(param1);
      }
      
      public static function getLevelInfo(param1:uint, param2:uint) : SkillLevelInfo
      {
         var _loc3_:SkillLevelInfo = null;
         _info = _infoMap.getValue(param1);
         if(_info)
         {
            if(_info.autoConfig)
            {
               _loc3_ = _info.levels.getValue(Math.min(param2 == 0 ? 1 : param2,_info.levels.length));
               _loc3_.lv = param2;
               return _loc3_;
            }
            return _info.levels.getValue(Math.min(param2 == 0 ? 1 : param2,_info.levels.length));
         }
         return null;
      }
      
      public static function getName(param1:uint) : String
      {
         _info = _infoMap.getValue(param1);
         if(_info)
         {
            return _info.name;
         }
         return "";
      }
      
      public static function getCaromID(param1:uint) : uint
      {
         _info = _infoMap.getValue(param1);
         if(_info)
         {
            return _info.caromID;
         }
         return 0;
      }
      
      public static function getTurnBackCarom(param1:uint) : uint
      {
         _info = _infoMap.getValue(param1);
         if(_info)
         {
            if(_info.turnBackCarom > 0)
            {
               return _info.turnBackCarom;
            }
            return _info.caromID;
         }
         return 0;
      }
      
      public static function getAirID(param1:uint) : uint
      {
         _info = _infoMap.getValue(param1);
         if(_info)
         {
            return _info.airID;
         }
         return 0;
      }
      
      public static function getRunID(param1:uint) : uint
      {
         _info = _infoMap.getValue(param1);
         if(_info)
         {
            return _info.runID;
         }
         return 0;
      }
      
      public static function getActionID(param1:uint, param2:uint) : uint
      {
         var _loc3_:SkillLevelInfo = null;
         _info = _infoMap.getValue(param1);
         if(_info)
         {
            _loc3_ = _info.levels.getValue(param2);
            if(_loc3_)
            {
               return _loc3_.actionID;
            }
         }
         return 0;
      }
      
      public static function getLevelDesc(param1:uint, param2:uint) : String
      {
         var _loc3_:SkillLevelInfo = null;
         _info = _infoMap.getValue(param1);
         if(_info)
         {
            _loc3_ = _info.levels.getValue(param2);
            if(_loc3_)
            {
               return _loc3_.desc;
            }
         }
         return "";
      }
      
      public static function getUseLv(param1:uint, param2:uint) : uint
      {
         var _loc3_:SkillLevelInfo = null;
         _info = _infoMap.getValue(param1);
         if(_info)
         {
            _loc3_ = _info.levels.getValue(param2);
            if(_loc3_)
            {
               return _loc3_.useLv;
            }
         }
         return 0;
      }
      
      public static function getBuffConfigInfo(param1:uint) : BuffConfigInfo
      {
         return _buffMap.getValue(param1);
      }
      
      public static function getBuffViewID(param1:uint) : uint
      {
         var _loc2_:BuffConfigInfo = _buffMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.buffViewID;
         }
         return 0;
      }
      
      public static function getBuffName(param1:uint) : String
      {
         var _loc2_:BuffConfigInfo = _buffMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.buffName;
         }
         return "";
      }
      
      public static function getBuffExec(param1:uint) : String
      {
         var _loc2_:BuffConfigInfo = _buffMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.buffExec;
         }
         return "";
      }
      
      public static function getPointEffectInfo(param1:uint) : PointEffectConfigInfo
      {
         return _effectMap.getValue(param1);
      }
      
      public static function canLearnNext(param1:uint, param2:uint) : Boolean
      {
         if(MainManager.actorInfo.isTurnBack == false && MainManager.actorInfo.skillPoint == 0)
         {
            return false;
         }
         var _loc3_:int = 20;
         if(getType(param1) == SkillType.SKILL_TYPE_BE)
         {
            return false;
         }
         return param2 < _loc3_;
      }
      
      public static function canLearnSkill(param1:uint) : Boolean
      {
         var _loc3_:SkillConfigInfo = null;
         var _loc4_:Array = null;
         var _loc5_:SkillInfo = null;
         var _loc2_:SkillLevelInfo = getLevelInfo(param1,0);
         if(_loc2_ == null)
         {
            return false;
         }
         if(MainManager.actorInfo.lv >= _loc2_.useLv)
         {
            _loc3_ = _infoMap.getValue(param1);
            _loc4_ = _loc3_.preSkill;
            if(_loc4_)
            {
               _loc5_ = SkillManager.getSkillInfo(_loc4_[0]);
               if(_loc5_)
               {
                  if(_loc5_.lv >= _loc4_[1])
                  {
                     return true;
                  }
                  return false;
               }
               return false;
            }
            return true;
         }
         return false;
      }
      
      public static function getOwnDamage(param1:uint, param2:uint) : uint
      {
         var _loc4_:SkillLevelInfo = null;
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         var _loc3_:SkillConfigInfo = getInfo(param1);
         if(_loc3_.autoConfig == 3)
         {
            _loc4_ = _loc3_.levels.getValue(param2);
            if(_loc4_)
            {
               return _loc4_.attriDamage;
            }
            return 0;
         }
         _loc5_ = _loc3_.basePercent;
         _loc6_ = _loc3_.stepPercent;
         return _loc5_ + _loc6_ * (param2 - 1);
      }
      
      public static function getAddDamage(param1:uint, param2:uint) : uint
      {
         var _loc4_:uint = 0;
         var _loc5_:SkillLevelInfo = null;
         var _loc3_:SkillConfigInfo = getInfo(param1);
         if(_loc3_.autoConfig == 1)
         {
            _loc4_ = uint(SkillAddDamageXmlInfo.getAddDamage(_loc3_.roleType,_loc3_.addType,_loc3_.addStart,_loc3_.addStep,param2));
         }
         else if(_loc3_.autoConfig == 2)
         {
            _loc4_ = _loc3_.baseExtra + _loc3_.stepExtra * (param2 - 1);
         }
         else if(_loc3_.autoConfig == 3)
         {
            _loc5_ = _loc3_.levels.getValue(param2);
            if(_loc5_)
            {
               _loc4_ = uint(_loc5_.extraDamage);
            }
         }
         return _loc4_;
      }
      
      public static function getAllSkillConfigInfo() : HashMap
      {
         return _infoMap;
      }
      
      public static function reload(param1:XML) : void
      {
         initParse(param1);
      }
      
      public static function getType(param1:int) : int
      {
         var _loc2_:SkillConfigInfo = getInfo(param1);
         if(_loc2_)
         {
            return _loc2_.type;
         }
         return 0;
      }
      
      public static function getSkillIconResId(param1:uint, param2:int = 1) : uint
      {
         var _loc3_:SkillLevelInfo = getLevelInfo(param1,param2);
         if(Boolean(_loc3_) && _loc3_.resID > 0)
         {
            return _loc3_.resID;
         }
         var _loc4_:SkillConfigInfo = _infoMap.getValue(param1);
         if((Boolean(_loc4_)) && _loc4_.resID > 0)
         {
            return _loc4_.resID;
         }
         return param1;
      }
      
      public static function caculateMP(param1:uint, param2:uint) : uint
      {
         var _loc4_:uint = 0;
         if(MainManager.actorInfo.isTurnBack)
         {
            return AttributeConfig.calcTurnBackBaseMP(MainManager.actorInfo.roleType,MainManager.actorInfo.lv) * 9 * getInfo(param1).baseMpPer / 100;
         }
         var _loc3_:uint = getBaseMpPer(param1);
         var _loc5_:SkillLevelInfo = SkillXMLInfo.getLevelInfo(param1,param2);
         if(_loc5_)
         {
            _loc4_ = _loc5_.mp;
         }
         var _loc6_:uint = uint(AttributeConfig.calcBaseMP(MainManager.actorInfo.roleType,MainManager.actorInfo.lv));
         if(MainManager.actorInfo.isCanChangeCloth)
         {
            _loc6_ *= 1.3;
         }
         return uint(_loc3_ * _loc6_ / 100) + _loc4_;
      }
      
      public static function getBaseMpPer(param1:uint) : uint
      {
         _info = _infoMap.getValue(param1);
         if(_info)
         {
            return _info.baseMpPer;
         }
         return 0;
      }
      
      public static function getLearnItemID(param1:uint) : int
      {
         var _loc2_:SkillConfigInfo = getInfo(param1);
         if(_loc2_)
         {
            return _loc2_.learnItem;
         }
         return 0;
      }
      
      public static function getBaseBuffInfo(param1:uint) : BaseBuffConfigInfo
      {
         return _baseBuffMap.getValue(param1);
      }
      
      public static function getBaseBuffViewID(param1:uint) : uint
      {
         var _loc2_:BaseBuffConfigInfo = _baseBuffMap.getValue(param1);
         if(_loc2_)
         {
            if(_loc2_.buffViewID != 0)
            {
               return _loc2_.buffViewID;
            }
            return _loc2_.buffID;
         }
         return 0;
      }
      
      public static function getBaseBuffName(param1:uint) : String
      {
         var _loc2_:BaseBuffConfigInfo = _baseBuffMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.buffName;
         }
         return "";
      }
      
      public static function getBaseBuffDesc(param1:uint) : String
      {
         var _loc2_:BaseBuffConfigInfo = _baseBuffMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.buffDesc;
         }
         return "";
      }
      
      public static function isBaseBuffFightShow(param1:uint) : Boolean
      {
         var _loc2_:BaseBuffConfigInfo = _baseBuffMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.fightShow == 1;
         }
         return false;
      }
      
      public static function isTurnBackSkill(param1:int) : Boolean
      {
         var _loc2_:SkillConfigInfo = getInfo(param1);
         if(_loc2_)
         {
            return _loc2_.autoConfig == 3;
         }
         return false;
      }
      
      public static function isLoopSkill(param1:uint) : Boolean
      {
         var _loc2_:SkillConfigInfo = getInfo(param1);
         if(_loc2_)
         {
            return _loc2_.isLoop;
         }
         return false;
      }
   }
}

