package com.gfp.core.config.xml
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.info.RideInfo;
   import com.gfp.core.info.RoleInfo;
   import com.gfp.core.info.fight.SkillInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.model.SpriteModel;
   import com.gfp.core.utils.StringConstants;
   import flash.net.registerClassAlias;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   import org.taomee.ds.HashMap;
   
   public class RoleXMLInfo
   {
      
      private static var _dataMap:HashMap;
      
      private static var _cacheRoleInfoArr:Array;
      
      public static var godConfigList:Vector.<RoleInfo>;
      
      public static var peoples:Array = [];
      
      public static const soundHitMap:HashMap = new HashMap();
      
      public static const soundHowlMap:HashMap = new HashMap();
      
      private static const ITEMNAME:String = "roleInfo";
      
      private static var xmlClass:Class = RoleXMLInfo_xmlClass;
      
      setup();
      
      public function RoleXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc2_:RoleInfo = null;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:ByteArray = null;
         var _loc6_:Object = null;
         var _loc7_:Array = null;
         var _loc8_:Object = null;
         _dataMap = new HashMap();
         registerClassAlias("com.gfp.core.info.fight.SkillInfo",SkillInfo);
         registerClassAlias("Vector.<SkillInfo>",Vector.<SkillInfo> as Class);
         registerClassAlias("Vector.<int>",Vector.<int> as Class);
         registerClassAlias("com.gfp.core.info.RoleInfo",RoleInfo);
         var _loc1_:uint = uint(getTimer());
         _loc5_ = new xmlClass();
         _loc5_.uncompress();
         _loc6_ = _loc5_.readObject();
         _loc7_ = _loc6_.roles;
         _loc3_ = _loc6_.soundHitObj;
         _loc4_ = _loc6_.soundHowlObj;
         for each(_loc2_ in _loc7_)
         {
            if(_loc2_.id <= SpriteModel.PEOPLE_MAX)
            {
               peoples.push(_loc2_.id);
            }
            _dataMap.add(_loc2_.id,_loc2_);
         }
         for(_loc8_ in _loc3_)
         {
            soundHitMap.add(_loc8_,_loc3_[_loc8_]);
         }
         for(_loc8_ in _loc4_)
         {
            soundHowlMap.add(_loc8_,_loc4_[_loc8_]);
         }
         _loc5_.clear();
         WebTraceLog.log("[RoleXMLInfo]解析时间" + (getTimer() - _loc1_));
      }
      
      public static function exportByteArray(param1:XML) : ByteArray
      {
         var _loc3_:RoleInfo = null;
         var _loc4_:Object = null;
         var _loc5_:Object = null;
         var _loc6_:ByteArray = null;
         var _loc7_:XML = null;
         var _loc8_:Object = null;
         var _loc9_:uint = 0;
         var _loc10_:XMLList = null;
         var _loc11_:Vector.<SkillInfo> = null;
         var _loc12_:XML = null;
         var _loc13_:SkillInfo = null;
         var _loc2_:XMLList = param1.elements("Monster");
         _loc4_ = {};
         _loc5_ = {};
         _cacheRoleInfoArr = [];
         for each(_loc7_ in _loc2_)
         {
            _loc3_ = new RoleInfo();
            _loc3_.id = uint(_loc7_.@ID);
            _loc3_.flag = int(_loc7_.@Flag);
            _loc3_.type = int(_loc7_.@Type);
            _loc3_.name = String(_loc7_.@Name);
            _loc3_.skillID = uint(_loc7_.@skillID);
            _loc3_.otherSkills = _loc7_.@otherSkills.toString().length > 0 ? Vector.<int>(_loc7_.@otherSkills.split(",")) : null;
            _loc3_.beSkillID = uint(_loc7_.@beSkillID);
            _loc3_.unBeSkillID = uint(_loc7_.@unBeSkillID);
            _loc3_.turnBackSkillID = int(_loc7_.@tSkillID);
            if(_loc3_.turnBackSkillID == 0 && _loc3_.skillID != 0)
            {
               _loc3_.turnBackSkillID = _loc3_.skillID;
            }
            _loc3_.length = int(_loc7_.@Length);
            _loc3_.width = int(_loc7_.@Width);
            _loc3_.height = int(_loc7_.@Height);
            _loc3_.atk = int(_loc7_.@Atk);
            _loc3_.defRate = int(_loc7_.@DefRate);
            _loc3_.atkDuration = int(_loc7_.@AtkDuration);
            _loc3_.hitRate = int(_loc7_.@HitRate);
            _loc3_.hp = int(_loc7_.@Hp);
            _loc3_.mp = int(_loc7_.@Mp);
            _loc3_.lv = int(_loc7_.@Lv);
            _loc3_.speed = Number(_loc7_.@Speed);
            _loc3_.visualField = Number(_loc7_.@VisualField);
            _loc3_.gradation = int(_loc7_.@Gradation);
            _loc3_.born = int(_loc7_.@Born);
            _loc3_.hide = int(_loc7_.@Hide);
            _loc3_.hideBloodBar = int(_loc7_.@HideBloodBar);
            _loc3_.keyBoardOpen = int(_loc7_.@KeyBoardOpen);
            _loc3_.from = String(_loc7_.@From);
            _loc3_.layer = int(_loc7_.@Layer);
            _loc3_.actorRun = int(_loc7_.@ActorRun);
            _loc3_.stageEnable = int(_loc7_.@StageEnable) == 0;
            _loc3_.nextRide = uint(_loc7_.@nextRide);
            _loc3_.duration = int(_loc7_.@duration);
            _loc3_.awaysMov = int(_loc7_.@always) == 1;
            _loc3_.getWay = String(_loc7_.@getWay);
            _loc3_.getpath = String(_loc7_.@getpath);
            if(_loc3_.id <= SpriteModel.PEOPLE_MAX)
            {
               _loc3_.color = parseInt(_loc7_.@Color,16);
               _loc3_.viewLevel = String(_loc7_.@viewLevel).split(",");
               _loc3_.fashionViewLv = String(_loc7_.@fashionView).split(",");
               _loc3_.turnBackViewLv = String(_loc7_.@turnBackView).split(",");
               peoples.push(_loc3_.id);
               soundHitMap.add(_loc3_.id,String(_loc7_.@soundHits).split(StringConstants.TASK_PARAM_SIGN));
               soundHowlMap.add(_loc3_.id,String(_loc7_.@soundHowls).split(StringConstants.TASK_PARAM_SIGN));
               _loc4_[_loc3_.id] = soundHitMap.getValue(_loc3_.id);
               _loc5_[_loc3_.id] = soundHowlMap.getValue(_loc3_.id);
            }
            _loc9_ = uint(_loc7_.@resID);
            _loc3_.resID = _loc9_ == 0 ? _loc3_.id : _loc9_;
            _loc3_.desc = _loc7_.@desc;
            _loc10_ = _loc7_.elements("Skill");
            _loc11_ = new Vector.<SkillInfo>();
            for each(_loc12_ in _loc10_)
            {
               _loc13_ = new SkillInfo();
               _loc13_.id = _loc12_.@ID;
               _loc13_.lv = _loc12_.@Lv;
               _loc11_.push(_loc13_);
            }
            _loc3_.monsterSkill = _loc11_;
            _dataMap.add(_loc3_.id,_loc3_);
            _cacheRoleInfoArr.push(_loc3_);
         }
         _loc8_ = new Object();
         _loc8_.roles = _cacheRoleInfoArr;
         _loc8_.soundHitObj = _loc4_;
         _loc8_.soundHowlObj = _loc5_;
         _loc6_ = new ByteArray();
         _loc6_.writeObject(_loc8_);
         _loc6_.compress();
         return _loc6_;
      }
      
      public static function getInfo(param1:uint) : RoleInfo
      {
         return _dataMap.getValue(param1);
      }
      
      public static function getName(param1:uint) : String
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.name;
         }
         return "";
      }
      
      public static function getViewLevel(param1:uint) : Array
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.viewLevel;
         }
         return null;
      }
      
      public static function getFashionViewLv(param1:uint) : Array
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.fashionViewLv;
         }
         return null;
      }
      
      public static function getTurnBackViewLv(param1:uint) : Array
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.turnBackViewLv;
         }
         return null;
      }
      
      public static function getFlag(param1:uint) : int
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.flag;
         }
         return 0;
      }
      
      public static function getType(param1:uint) : int
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.type;
         }
         return 0;
      }
      
      public static function getSkillID(param1:uint) : int
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.skillID;
         }
         return 0;
      }
      
      public static function getTurnBackSkillID(param1:uint) : int
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.turnBackSkillID;
         }
         return 0;
      }
      
      public static function getLength(param1:uint) : int
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.length;
         }
         return 1;
      }
      
      public static function getWidth(param1:uint) : int
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.width;
         }
         return 1;
      }
      
      public static function getHeight(param1:uint) : int
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.height;
         }
         return 1;
      }
      
      public static function getSpeed(param1:uint) : Number
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.speed;
         }
         return MainManager.DefSpeed;
      }
      
      public static function getLv(param1:uint) : uint
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.lv;
         }
         return 0;
      }
      
      public static function getHp(param1:uint) : int
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.hp;
         }
         return 0;
      }
      
      public static function getMp(param1:uint) : int
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.mp;
         }
         return 0;
      }
      
      public static function getAtkDuration(param1:uint) : int
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.atkDuration;
         }
         return 0;
      }
      
      public static function getColor(param1:uint) : uint
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.color;
         }
         return 0;
      }
      
      public static function getResID(param1:uint) : uint
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.resID;
         }
         return param1;
      }
      
      public static function getBorn(param1:uint) : uint
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.born;
         }
         return 0;
      }
      
      public static function getHide(param1:uint) : uint
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.hide;
         }
         return 0;
      }
      
      public static function getHideBloodBar(param1:uint) : Boolean
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.hideBloodBar == 1;
         }
         return false;
      }
      
      public static function isObstacle(param1:uint) : Boolean
      {
         return true;
      }
      
      public static function isRide(param1:uint) : Boolean
      {
         return param1 > 2000 && param1 < 3000;
      }
      
      public static function getDesc(param1:uint) : String
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.desc;
         }
         return "";
      }
      
      public static function isKeyboardType(param1:uint) : Boolean
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.keyBoardOpen == 1;
         }
         return false;
      }
      
      public static function isRideRole(param1:uint) : Boolean
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            if(_loc2_.type == 10)
            {
               return true;
            }
         }
         return false;
      }
      
      public static function getRideInfo(param1:uint) : RideInfo
      {
         var _loc3_:RoleInfo = null;
         var _loc2_:RideInfo = new RideInfo();
         if(isRideRole(param1))
         {
            _loc3_ = _dataMap.getValue(param1);
            if(_loc3_)
            {
               _loc2_.rideID = _loc3_.id;
               _loc2_.name = _loc3_.name;
               _loc2_.from = _loc3_.from;
               _loc2_.speed = _loc3_.speed;
               _loc2_.skillID = _loc3_.skillID;
               _loc2_.beSkillID = _loc3_.beSkillID;
               _loc2_.unBeSkillID = _loc3_.unBeSkillID;
               _loc2_.desc = _loc3_.desc;
            }
         }
         return _loc2_;
      }
      
      public static function getRideList() : Array
      {
         var roles:Array = _dataMap.getValues();
         return roles.filter(function(param1:RoleInfo, param2:int, param3:Array):Boolean
         {
            if(param1.type == 10)
            {
               return true;
            }
            return false;
         });
      }
      
      public static function getLayer(param1:uint) : int
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.layer;
         }
         return 0;
      }
      
      public static function getActorRun(param1:uint) : int
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.actorRun;
         }
         return 0;
      }
      
      public static function getStageEnable(param1:uint) : Boolean
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.stageEnable;
         }
         return false;
      }
      
      public static function getMonsterSkills(param1:uint) : Vector.<SkillInfo>
      {
         var _loc2_:RoleInfo = _dataMap.getValue(param1);
         if(_loc2_)
         {
            return _loc2_.monsterSkill;
         }
         return null;
      }
      
      public static function getAllGodConfigInfo() : Vector.<RoleInfo>
      {
         var _loc2_:RoleInfo = null;
         if(!godConfigList)
         {
            godConfigList = new Vector.<RoleInfo>();
            var _loc1_:int = 9001;
            while(_loc1_ < 9999)
            {
               _loc2_ = getInfo(_loc1_);
               if(_loc2_)
               {
                  godConfigList.push(_loc2_);
               }
               _loc1_++;
            }
            return godConfigList;
         }
         return godConfigList;
      }
      
      public static function getRoleActionPath(param1:uint, param2:uint) : String
      {
         var _loc3_:uint = getResID(param2);
         if(param1 == 10002 || param1 == 10003)
         {
            param1 = 10001;
         }
         return ClientConfig.getNpcActionPath(_loc3_.toString(),param1.toString());
      }
   }
}

