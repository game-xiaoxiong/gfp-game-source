package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.events.SummonEvent;
   import com.gfp.core.info.SummonInfo;
   import com.gfp.core.info.UserSummonInfos;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.model.SummonModel;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.net.SocketLoader;
   import com.gfp.core.utils.SummonStateType;
   import flash.utils.ByteArray;
   import org.taomee.ds.HashMap;
   import org.taomee.net.SocketEvent;
   import org.taomee.utils.DisplayUtil;
   
   public class HomeSummonManager
   {
      
      private static var _instance:HomeSummonManager;
      
      private var _homeSummonModelMap:HashMap = new HashMap();
      
      private var _summonList:Array;
      
      private var _userHomeSummerNumMap:HashMap = new HashMap();
      
      private var _userHomeLvlMap:HashMap = new HashMap();
      
      public function HomeSummonManager()
      {
         super();
         this.addEventListeren();
      }
      
      public static function get instance() : HomeSummonManager
      {
         if(_instance == null)
         {
            _instance = new HomeSummonManager();
         }
         return _instance;
      }
      
      private function addEventListeren() : void
      {
         SummonManager.addEventListener(SummonEvent.SUMMON_HOME_STATE_CHANGE,this.onSummerHomeStateChange);
         SocketConnection.addCmdListener(CommandID.MINIROOM_SUMMON_MOVE,this.onSummonMove);
         SocketConnection.addCmdListener(CommandID.SUMMON_USER_HOME_STATE,this.onSummonStateChange);
      }
      
      public function initMonster(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:SummonInfo = null;
         var _loc6_:SummonModel = null;
         var _loc2_:UserSummonInfos = SummonManager.getUserSummonInfo(param1);
         if(_loc2_)
         {
            this._summonList = _loc2_.summonList;
            _loc3_ = int(this._summonList.length);
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc5_ = this._summonList[_loc4_];
               if(_loc5_.state == SummonStateType.STATE_HOOME)
               {
                  _loc6_ = new SummonModel(_loc5_,null);
                  this._homeSummonModelMap.add(_loc5_.uniqueID,_loc6_);
                  _loc6_.x = MainManager.actorModel.x + 50 * _loc4_;
                  _loc6_.y = MainManager.actorModel.y;
                  MapManager.currentMap.contentLevel.addChild(_loc6_);
                  _loc6_.startRandomWalk();
               }
               _loc4_++;
            }
         }
      }
      
      public function requestHomeSummon() : void
      {
         SocketConnection.send(CommandID.MAP_HOME_INFO);
      }
      
      private function onSummerHomeStateChange(param1:SummonEvent) : void
      {
         var _loc2_:Object = param1.data;
         var _loc3_:uint = uint(_loc2_["uniqueID"]);
         var _loc4_:uint = uint(_loc2_["state"]);
         this.updateSummonDisplay(_loc3_,_loc4_);
      }
      
      private function updateSummonDisplay(param1:int, param2:int) : void
      {
         var _loc3_:SummonModel = null;
         var _loc4_:SummonInfo = null;
         if(param2 == SummonStateType.STATE_BAG || param2 == SummonStateType.STATE_ON_HOOK)
         {
            _loc3_ = this._homeSummonModelMap.getValue(param1);
            if(_loc3_)
            {
               this._homeSummonModelMap.remove(param1);
               DisplayUtil.removeForParent(_loc3_);
               _loc3_.destroy();
               _loc3_ = null;
            }
         }
         else
         {
            _loc4_ = this.getSummonInfoByUniaId(param1);
            if(_loc4_)
            {
               this.addSummonModel(_loc4_);
            }
         }
      }
      
      public function addSummonModel(param1:SummonInfo) : void
      {
         var _loc2_:SummonModel = new SummonModel(param1,null);
         this._homeSummonModelMap.add(param1.uniqueID,_loc2_);
         _loc2_.x = MainManager.actorModel.x;
         _loc2_.y = MainManager.actorModel.y;
         MapManager.currentMap.contentLevel.addChild(_loc2_);
         _loc2_.startRandomWalk();
      }
      
      public function getCurrentHomeSummonNum() : uint
      {
         var _loc1_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:SummonInfo = null;
         var _loc2_:UserSummonInfos = SummonManager.getUserSummonInfo(MiniRoomManager.ownerID);
         if(_loc2_)
         {
            _loc3_ = _loc2_.summonList;
            _loc4_ = int(_loc3_.length);
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc6_ = _loc3_[_loc5_];
               if(_loc6_.state == SummonStateType.STATE_HOOME)
               {
                  _loc1_ += 1;
               }
               _loc5_++;
            }
         }
         return _loc1_;
      }
      
      private function getSummonInfoByUniaId(param1:int) : SummonInfo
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
      
      private function onSummonMove(param1:SocketEvent) : void
      {
      }
      
      private function onSummonStateChange(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         if(_loc3_ == MainManager.actorInfo.userID)
         {
            return;
         }
         var _loc4_:int = int(_loc2_.readUnsignedInt());
         var _loc5_:int = int(_loc2_.readUnsignedInt());
         var _loc6_:int = int(_loc2_.readUnsignedInt());
         var _loc7_:UserSummonInfos = SummonManager.getUserSummonInfo(_loc3_);
         SummonManager.changeUserSummonState(_loc3_,_loc5_,_loc6_);
      }
      
      public function destorySummon() : void
      {
         var _loc2_:int = 0;
         var _loc3_:SummonModel = null;
         var _loc1_:Array = this._homeSummonModelMap.getKeys();
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = this._homeSummonModelMap.getValue(_loc2_);
            DisplayUtil.removeForParent(_loc3_);
            _loc3_.destroy();
            _loc3_ = null;
         }
         this._homeSummonModelMap.clear();
      }
      
      public function getHomeSummonNum(param1:uint, param2:uint, param3:Function) : void
      {
         var _loc6_:int = 0;
         var _loc4_:String = param1 + "_" + param2;
         if(this._userHomeSummerNumMap.containsKey(_loc4_))
         {
            _loc6_ = this._userHomeSummerNumMap.getValue(_loc4_);
            param3(param1,param2,_loc6_);
            return;
         }
         var _loc5_:SocketLoader = new SocketLoader(CommandID.SUMMON_HOME_NUM);
         _loc5_.addEventListener(SocketLoader.COMPLETE,this.onHomeSummonNum);
         _loc5_.extData = param3;
         _loc5_.load(param1,param2);
      }
      
      private function onHomeSummonNum(param1:SocketEvent) : void
      {
         var _loc2_:SocketLoader = param1.target as SocketLoader;
         _loc2_.removeEventListener(SocketLoader.COMPLETE,this.onHomeSummonNum);
         var _loc3_:Function = _loc2_.extData as Function;
         _loc2_.destroy();
         var _loc4_:Array = [];
         var _loc5_:ByteArray = param1.data as ByteArray;
         _loc5_.position = 0;
         var _loc6_:uint = _loc5_.readUnsignedInt();
         var _loc7_:uint = _loc5_.readUnsignedInt();
         var _loc8_:uint = _loc5_.readUnsignedInt();
         _loc5_.position = 0;
         _loc3_(_loc6_,_loc7_,_loc8_);
         var _loc9_:String = _loc6_ + "_" + _loc7_;
         this._userHomeSummerNumMap.add(_loc9_,_loc8_);
      }
      
      public function getHomeAttr(param1:uint, param2:uint, param3:Function) : void
      {
         var _loc5_:int = 0;
         var _loc4_:String = param1 + "_" + param2;
         if(this._userHomeLvlMap.containsKey(_loc4_))
         {
            _loc5_ = this._userHomeLvlMap.getValue(_loc4_);
            param3(param1,param2,_loc5_);
            return;
         }
         param3(param1,param2,1);
      }
      
      public function addHomeLvl(param1:uint, param2:uint, param3:uint) : void
      {
         var _loc4_:String = param1 + "_" + param2;
         this._userHomeLvlMap.add(_loc4_,param3);
      }
   }
}

