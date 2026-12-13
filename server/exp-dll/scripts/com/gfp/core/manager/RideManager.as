package com.gfp.core.manager
{
   import com.gfp.core.behavior.ChangeRideBehavior;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.config.xml.RoleXMLInfo;
   import com.gfp.core.events.RideEvent;
   import com.gfp.core.info.RideInfo;
   import com.gfp.core.info.RoleInfo;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.ui.alert.TextAlert;
   import com.gfp.core.utils.ArrayUtilGFP;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import org.taomee.ds.HashMap;
   
   public class RideManager
   {
      
      private static var _callRideID:uint;
      
      private static var _isOnRide:Boolean;
      
      private static var _isOnChange:Boolean;
      
      private static var _rideSkill:uint;
      
      private static var _ed:EventDispatcher;
      
      private static var _rideMap:HashMap = new HashMap();
      
      private static var _rideSkillMap:Array = [];
      
      private static var _noRideSkillMap:Array = [1092001];
      
      setupRideSkill();
      
      public function RideManager()
      {
         super();
      }
      
      public static function setupRideSkill() : void
      {
         var _loc2_:RoleInfo = null;
         var _loc1_:Array = RoleXMLInfo.getRideList();
         for each(_loc2_ in _loc1_)
         {
            _rideSkillMap.push(_loc2_.skillID);
         }
      }
      
      public static function isRideSkillID(param1:uint) : Boolean
      {
         return _rideSkillMap.indexOf(param1) != -1;
      }
      
      public static function changeRide(param1:uint) : void
      {
         if(MainManager.actorInfo.monsterID != 0)
         {
            TextAlert.show("小侠士，变身状态下无法切换坐骑");
            return;
         }
         if(getRideList().length == 0)
         {
            AlertManager.showSimpleAlarm("对不起，你现在还没有坐骑。");
            return;
         }
         if(_callRideID == 0)
         {
            ModuleManager.turnAppModule("NewRideInfoPanel");
            return;
         }
         UserManager.execBehavior(MainManager.actorID,new ChangeRideBehavior(param1,true),true);
      }
      
      public static function doChangeRide(param1:uint) : void
      {
         callRideID = param1;
         changeRide(param1);
      }
      
      public static function addRide(param1:int, param2:uint = 0, param3:int = -1) : void
      {
         var _loc4_:uint = 0;
         var _loc5_:RideInfo = null;
         if(ItemXMLInfo.isRideEquip(param1))
         {
            _loc4_ = ItemXMLInfo.getRideID(param1);
            _loc5_ = RoleXMLInfo.getRideInfo(_loc4_);
            _loc5_.rideEquipID = param1;
            _loc5_.endTimeInSecond = param2;
            _loc5_.unqieid = param3;
            _rideMap.add(_loc5_.rideEquipID,_loc5_);
         }
      }
      
      public static function removeRide(param1:int) : void
      {
         _rideMap.remove(param1);
      }
      
      public static function getRide(param1:uint) : RideInfo
      {
         return _rideMap.getValue(param1);
      }
      
      public static function getRideList() : Array
      {
         var _loc1_:Array = _rideMap.getValues();
         return ArrayUtilGFP.sortOnDESC("rideID",_loc1_);
      }
      
      public static function get callRideID() : uint
      {
         return _callRideID;
      }
      
      public static function set callRideID(param1:uint) : void
      {
         _callRideID = param1;
      }
      
      public static function get isOnRide() : Boolean
      {
         return _isOnRide;
      }
      
      public static function set isOnRide(param1:Boolean) : void
      {
         _isOnRide = param1;
      }
      
      public static function get rideSkill() : uint
      {
         return _rideSkill;
      }
      
      public static function set rideSkill(param1:uint) : void
      {
         var _loc2_:int = 0;
         if(MapManager.mapInfo)
         {
            _loc2_ = int(MapManager.mapInfo.id);
         }
         if(param1 > 0 && _rideSkillMap.indexOf(param1) != -1 && MapManager.isFightMap && _noRideSkillMap.indexOf(_loc2_) == -1)
         {
            _rideSkill = param1;
            dispatchEvent(new RideEvent(RideEvent.RIDE_SKILL_APPEARED));
         }
         else
         {
            _rideSkill = 0;
            dispatchEvent(new RideEvent(RideEvent.RIDE_SKILL_DISAPPEARED));
         }
      }
      
      public static function get isOnChange() : Boolean
      {
         return _isOnChange;
      }
      
      public static function set isOnChange(param1:Boolean) : void
      {
         _isOnChange = param1;
      }
      
      private static function getED() : EventDispatcher
      {
         if(_ed == null)
         {
            _ed = new EventDispatcher();
         }
         return _ed;
      }
      
      public static function dispatchEvent(param1:Event) : void
      {
         getED().dispatchEvent(param1);
      }
      
      public static function addEventListener(param1:String, param2:Function) : void
      {
         getED().addEventListener(param1,param2);
      }
      
      public static function removeEventListener(param1:String, param2:Function) : void
      {
         getED().removeEventListener(param1,param2);
      }
   }
}

