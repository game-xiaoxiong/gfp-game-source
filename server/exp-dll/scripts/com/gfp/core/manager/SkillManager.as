package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.events.DataEvent;
   import com.gfp.core.events.SkillLearnEvent;
   import com.gfp.core.events.UserEvent;
   import com.gfp.core.info.KeyInfo;
   import com.gfp.core.info.SkillUpgradeInfo;
   import com.gfp.core.info.fight.SkillInfo;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.utils.KeyCodeType;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import org.taomee.data.HashMapProvider;
   import org.taomee.net.SocketEvent;
   
   public class SkillManager
   {
      
      public static var preSkillID:uint;
      
      public static var _dataTable:HashMapProvider = new HashMapProvider();
      
      private static var _dispatcher:EventDispatcher = new EventDispatcher();
      
      private static var _islist:Boolean = false;
      
      public static const SKILL_UPDATE:String = "skill_update";
      
      public static const UPGRADE:String = "skill_upgrade";
      
      public static const LEARN:String = "skill_learn";
      
      private static var disableSetQuickSkills:Array = [800706,800707,800708,800709,800806,800807,800808,800809,800817];
      
      setup();
      
      public function SkillManager()
      {
         super();
      }
      
      public static function resetListFlag() : void
      {
         _islist = false;
      }
      
      public static function setup() : void
      {
         SocketConnection.addCmdListener(CommandID.SKILL_UPDATE,onSkillUpgrade);
         SocketConnection.addCmdListener(CommandID.LEARN_SKILL,onSkillLearn);
      }
      
      private static function onSkillUpgrade(param1:SocketEvent) : void
      {
         var _loc2_:SkillUpgradeInfo = param1.data as SkillUpgradeInfo;
         MainManager.actorInfo.silverCoin = _loc2_.leftPoint;
         MainManager.actorInfo.coins = _loc2_.coins;
         if(_loc2_.deleteItemID > 0)
         {
            ItemManager.removeItem(_loc2_.deleteItemID,_loc2_.deleteItemCount);
         }
         var _loc3_:SkillInfo = new SkillInfo();
         _loc3_.id = _loc2_.skillID;
         _loc3_.lv = _loc2_.skillLv;
         SkillManager.add(_loc3_.id,_loc3_);
         SkillManager.refresh();
         MainManager.actorModel.dispatchEvent(new UserEvent(UserEvent.SKILL_CHANGE,_loc2_));
         KeyManager.updateSkillKeyInfo(_loc3_);
         _dataTable.dispatchEvent(new DataEvent(UPGRADE,_loc3_));
      }
      
      private static function onSkillLearn(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:uint = _loc2_.readUnsignedInt();
         var _loc5_:uint = _loc2_.readUnsignedInt();
         var _loc6_:uint = _loc2_.readUnsignedInt();
         var _loc7_:uint = _loc2_.readUnsignedInt();
         if(_loc5_ > 0)
         {
            ItemManager.removeItem(_loc5_,1);
         }
         if(_loc6_ > 0)
         {
            ItemManager.removeItem(_loc6_,_loc7_);
         }
         MainManager.actorInfo.silverCoin = _loc4_;
         var _loc8_:SkillInfo = new SkillInfo();
         _loc8_.id = _loc3_;
         _loc8_.lv = 1;
         SkillManager.add(_loc8_.id,_loc8_);
         SkillManager.refresh();
         var _loc9_:SkillUpgradeInfo = new SkillUpgradeInfo(null);
         _loc9_.skillID = _loc3_;
         _loc9_.skillLv = 1;
         _loc9_.coins = MainManager.actorInfo.coins;
         _loc9_.leftPoint = _loc4_;
         MainManager.actorModel.dispatchEvent(new UserEvent(UserEvent.SKILL_CHANGE,_loc9_));
         _dataTable.dispatchEvent(new DataEvent(LEARN,_loc8_));
         var _loc10_:uint = getUnsetSkillFuncID();
         if(_loc10_ != 0 && disableSetQuickSkills.indexOf(_loc3_) == -1)
         {
            setInfos(_loc10_,_loc3_);
         }
      }
      
      private static function getUnsetSkillFuncID() : uint
      {
         var _loc3_:uint = 0;
         var _loc1_:Vector.<uint> = KeyManager.skillQuickKeys;
         var _loc2_:uint = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc3_ = _loc1_[_loc2_];
            if(KeyManager.getSingleInfoForFuncID(_loc3_).dataID == 0)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return 0;
      }
      
      private static function setInfos(param1:uint, param2:uint) : void
      {
         var _loc6_:uint = 0;
         var _loc7_:KeyInfo = null;
         var _loc8_:KeyInfo = null;
         var _loc3_:Vector.<uint> = KeyManager.skillQuickKeys;
         var _loc4_:Array = new Array();
         var _loc5_:uint = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc6_ = _loc3_[_loc5_];
            _loc7_ = KeyManager.getSingleInfoForFuncID(_loc6_);
            _loc8_ = new KeyInfo();
            _loc8_.funcID = _loc7_.funcID;
            _loc8_.type = _loc7_.type;
            _loc8_.code = _loc7_.code;
            _loc8_.dataID = _loc7_.dataID;
            _loc8_.name = _loc7_.name;
            _loc8_.lv = _loc7_.lv;
            if(_loc8_.funcID == param1)
            {
               _loc8_.type = KeyCodeType.SKILL;
               _loc8_.dataID = param2;
               _loc8_.lv = 1;
            }
            if(_loc8_.dataID != 0)
            {
               _loc4_.push(_loc8_);
            }
            _loc5_++;
         }
         KeyManager.setSkillQuickKeys(_loc4_,false);
      }
      
      public static function getData() : void
      {
         if(_islist)
         {
            _dataTable.refresh();
         }
         else
         {
            SocketConnection.addCmdListener(CommandID.SKILL_LIST,onSkillList);
            SocketConnection.send(CommandID.SKILL_LIST);
         }
      }
      
      public static function add(param1:uint, param2:SkillInfo) : void
      {
         _dataTable.add(param1,param2);
         _dataTable.dispatchEvent(new SkillLearnEvent(SkillLearnEvent.LEARN_SKILL,param1));
      }
      
      public static function addRideSkill(param1:uint) : void
      {
         _dataTable.dispatchEvent(new SkillLearnEvent(SkillLearnEvent.RIDE_BE_SKILL,param1));
      }
      
      public static function removeRideSkill(param1:uint) : void
      {
         _dataTable.dispatchEvent(new SkillLearnEvent(SkillLearnEvent.UN_RIDE_BE_SKILL,param1));
      }
      
      public static function remove(param1:uint) : void
      {
         _dataTable.remove(param1);
         _dataTable.dispatchEvent(new SkillLearnEvent(SkillLearnEvent.LEARN_SKILL,param1));
      }
      
      public static function refresh() : void
      {
         _dataTable.refresh();
      }
      
      public static function getSkillInfo(param1:int) : SkillInfo
      {
         return _dataTable.getValue(param1);
      }
      
      public static function addEventListener(param1:String, param2:Function) : void
      {
         _dataTable.addEventListener(param1,param2);
      }
      
      public static function removeEventListener(param1:String, param2:Function) : void
      {
         _dataTable.removeEventListener(param1,param2);
      }
      
      private static function onSkillList(param1:SocketEvent) : void
      {
         var _loc5_:SkillInfo = null;
         SocketConnection.removeCmdListener(CommandID.SKILL_LIST,onSkillList);
         _islist = true;
         _dataTable.removeAll();
         _dataTable.autoUpdate = false;
         var _loc2_:ByteArray = param1.data as ByteArray;
         MainManager.actorInfo.skillPoint = _loc2_.readUnsignedInt();
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = new SkillInfo();
            _loc5_.id = _loc2_.readUnsignedInt();
            _loc5_.lv = _loc2_.readUnsignedInt();
            _loc5_.sp = _loc2_.readUnsignedInt();
            if(_loc5_.id)
            {
               _dataTable.add(_loc5_.id,_loc5_);
            }
            _loc4_++;
         }
         _dataTable.autoUpdate = true;
         _dataTable.refresh();
         _dataTable.dispatchEvent(new Event(SKILL_UPDATE));
      }
      
      public static function getSkillsByType(param1:uint) : Array
      {
         var type:uint = param1;
         var skillInfos:Array = _dataTable.getValues();
         var result:Array = skillInfos.filter(function(param1:SkillInfo, param2:uint, param3:Array):Boolean
         {
            var _loc4_:* = param1.id;
            if(SkillXMLInfo.getType(_loc4_) == type)
            {
               return true;
            }
            return false;
         });
         return result;
      }
      
      public static function resetSkill() : void
      {
         var _loc1_:uint = getSkillUserPoint();
         MainManager.actorInfo.skillPoint += _loc1_;
         resetListFlag();
         MainManager.actorInfo.skills = new Vector.<KeyInfo>();
         KeyManager.upDateSkillQuickKeys(MainManager.actorInfo.skills);
      }
      
      private static function getSkillUserPoint() : uint
      {
         var _loc3_:SkillInfo = null;
         var _loc1_:uint = 0;
         var _loc2_:Array = _dataTable.getValues();
         for each(_loc3_ in _loc2_)
         {
            _loc1_ += _loc3_.lv;
         }
         return _loc1_;
      }
   }
}

