package com.gfp.core.map
{
   import com.adobe.serialization.json.JSON;
   import com.gfp.core.CommandID;
   import com.gfp.core.action.mouse.MouseProcess;
   import com.gfp.core.cache.ByteArrayLoader;
   import com.gfp.core.cache.CommonCache;
   import com.gfp.core.config.xml.MapXMLInfo;
   import com.gfp.core.config.xml.NpcXMLInfo;
   import com.gfp.core.config.xml.SummonXMLInfo;
   import com.gfp.core.config.xml.TollgateXMLInfo;
   import com.gfp.core.controller.KeyController;
   import com.gfp.core.events.MapEvent;
   import com.gfp.core.events.MoveEvent;
   import com.gfp.core.info.MapConfigInfo;
   import com.gfp.core.info.MapInfo;
   import com.gfp.core.info.NpcInstanceInfo;
   import com.gfp.core.info.SummonInfo;
   import com.gfp.core.info.TollgateInfo;
   import com.gfp.core.info.TransportPoint;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.AlertManager;
   import com.gfp.core.manager.DeffEquiptManager;
   import com.gfp.core.manager.FunctionManager;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.ModuleManager;
   import com.gfp.core.manager.ShaoDangMananger;
   import com.gfp.core.manager.SummonManager;
   import com.gfp.core.manager.TasksManager;
   import com.gfp.core.manager.TradeManager;
   import com.gfp.core.manager.UserInfoManager;
   import com.gfp.core.manager.UserManager;
   import com.gfp.core.model.MapModel;
   import com.gfp.core.model.PeopleModel;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.ui.alert.TextAlert;
   import com.gfp.core.ui.controller.GuideAdapter;
   import com.gfp.core.utils.ActivityManagerUtil;
   import com.gfp.core.utils.Logger;
   import com.gfp.core.utils.TimeUtil;
   import com.gfp.core.utils.TransportType;
   import flash.events.ErrorEvent;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.utils.ByteArray;
   import flash.utils.IDataInput;
   import flash.utils.getDefinitionByName;
   import org.taomee.algo.AStar;
   import org.taomee.manager.DepthManager;
   import org.taomee.net.SocketEvent;
   import org.taomee.utils.DisplayUtil;
   import org.taomee.utils.Tick;
   
   public class CityMap
   {
      
      private static var _instance:CityMap;
      
      private static var _isLogin:Boolean = true;
      
      private var _isRefMap:Boolean = false;
      
      private var _isSwitching:Boolean = false;
      
      private var _loadingType:int = 1;
      
      private var _newMapModel:MapModel;
      
      private var _mapModel:MapModel;
      
      private var _newMapID:uint;
      
      private var _newMapType:uint;
      
      private var _tempStyleID:uint;
      
      private var _outPos:Point;
      
      private var _outMapInfo:MapInfo;
      
      private var _forPos:Point;
      
      private var _newTradeMapId:uint;
      
      private var _tradeMapLogicId:uint;
      
      public var disableChangeMap:Boolean;
      
      private var _gizmoTollgateId:int;
      
      private var _tollgatePosInMap:Point;
      
      private var _donotHighlight:Boolean;
      
      public function CityMap()
      {
         super();
      }
      
      public static function get instance() : CityMap
      {
         if(_instance == null)
         {
            _instance = new CityMap();
         }
         return _instance;
      }
      
      public static function destroy() : void
      {
         if(_instance)
         {
            _instance.destroy();
            _instance = null;
         }
      }
      
      public function get newMapID() : uint
      {
         return this._newMapID;
      }
      
      public function changeMap(param1:uint, param2:uint = 0, param3:int = 1, param4:Point = null) : Boolean
      {
         if(this.disableChangeMap)
         {
            return false;
         }
         if(FunctionManager.disabledPointTran && Boolean(this._mapModel))
         {
            if(!this._mapModel.checkCurMapConnectWithMap(param1))
            {
               FunctionManager.dispatchDisabledEvt();
               return false;
            }
         }
         var _loc5_:MapConfigInfo = MapXMLInfo.getMapInfoById(param1);
         var _loc6_:int = _loc5_ != null ? int(_loc5_.lvRestrict) : 0;
         if(MainManager.actorInfo.lv < _loc6_)
         {
            AlertManager.showSimpleAlarm("小侠士，满" + _loc6_ + "级后才能进入" + _loc5_.mapName + "。");
            return false;
         }
         if(param1 == 29)
         {
            if(FunctionManager.disabledTradeHouse)
            {
               FunctionManager.dispatchDisabledEvt();
               return false;
            }
            if(MainManager.actorInfo.lv < 40 && !MainManager.actorInfo.isTurnBack)
            {
               AlertManager.showSimpleAlarm("小侠士，满40级后才能进入万博会。");
               return false;
            }
            if(!this.isTradeOpenTime())
            {
               TextAlert.show("小侠士,万博会的开放时间为每天7点到23点");
               return false;
            }
         }
         if(TradeManager.isOnSale)
         {
            AlertManager.showSimpleAlarm("小侠士，你正在开店中。");
            return false;
         }
         if(param1 == 40 && param2 == 0)
         {
            this.changeMiniHome();
            return false;
         }
         if(this._isSwitching)
         {
            return false;
         }
         if(this._mapModel == null)
         {
            this._mapModel = new MapModel(new MapInfo());
         }
         if(!_isLogin)
         {
            if(param1 == this._mapModel.info.id || param1 == this._newMapID)
            {
               if(param2 == this._newMapType)
               {
                  return false;
               }
            }
         }
         this._newMapID = param1;
         this._newMapType = param2;
         this._tempStyleID = this._mapModel.info.styleID;
         this._isRefMap = false;
         this._loadingType = param3;
         this._forPos = param4;
         MainManager.actorModel.execStandAction();
         this.startSwitch();
         return true;
      }
      
      private function isTradeOpenTime() : Boolean
      {
         var _loc1_:int = int(TimeUtil.getSeverHours());
         var _loc2_:int = int(TimeUtil.getSeverWeekIndex());
         if(_loc2_ == 4 && _loc1_ >= 23)
         {
            return true;
         }
         if(_loc2_ == 5 && _loc1_ < 7)
         {
            return true;
         }
         if(_loc1_ >= 7 && _loc1_ < 23)
         {
            return true;
         }
         return false;
      }
      
      public function changeTradeMap(param1:uint, param2:uint = 0, param3:int = 1, param4:int = 1, param5:Point = null) : void
      {
         if(param3 != 0 && FunctionManager.disabledTradeHouse)
         {
            FunctionManager.dispatchDisabledEvt();
            return;
         }
         if(param3 != 0 && MainManager.actorInfo.lv < 40 && !MainManager.actorInfo.isTurnBack)
         {
            AlertManager.showSimpleAlarm("小侠士，满40级后才能进入万博会。");
            return;
         }
         if(MainManager.actorInfo.wulinID != 0)
         {
            AlertManager.showSimpleAlarm(CoreLanguageDefine.WULIN_MSG_ARR[0]);
            return;
         }
         this._newTradeMapId = this._tradeMapLogicId + param3;
         if(param3 > 0)
         {
            this.changeMap(param1,param2,param4,new Point(1740,400));
         }
         else if(param3 < 0)
         {
            this.changeMap(param1,param2,param4,new Point(220,400));
         }
         else
         {
            this.changeMap(param1,param2);
         }
      }
      
      public function gotoTradeMap(param1:uint, param2:uint = 0, param3:uint = 0, param4:int = 1, param5:Point = null) : void
      {
         if(param3 != 0)
         {
            this._newTradeMapId = param3;
            this.changeMap(param1,param2,param4,new Point(1000,400));
         }
      }
      
      public function changeMiniHome(param1:uint = 1, param2:UserInfo = null) : void
      {
         if(FunctionManager.disabledMiniHome)
         {
            FunctionManager.dispatchDisabledEvt();
            return;
         }
         this.changeMap(61);
      }
      
      public function changeHeroRoom() : void
      {
         if(MainManager.actorInfo.fightTeamId != 0)
         {
            this.changeMap(1003);
         }
         else
         {
            AlertManager.showSimpleAlarm("小侠士，你还没有加入侠士团，不能进入侠士圣殿。");
         }
      }
      
      public function leaveMiniRoom(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int = 0) : void
      {
         SocketConnection.send(CommandID.MINIROOM_LEAVE,param1,param2,param3,param4,param5,param6);
      }
      
      public function inOtherMiniRoomEnterSelfMiniRoom() : void
      {
         this.leaveMiniRoom(MainManager.actorInfo.userID,MainManager.actorInfo.createTime,0,0,0);
      }
      
      public function refMap(param1:int = 1) : void
      {
         if(this._isSwitching)
         {
            return;
         }
         this._loadingType = param1;
         this._isRefMap = true;
         this.startSwitch();
      }
      
      public function tranChangeMap(param1:TransportPoint) : void
      {
         if(param1.mapId <= 0)
         {
            return;
         }
         if(FunctionManager.disabledPointTran)
         {
            FunctionManager.dispatchDisabledEvt();
            return;
         }
         if(MapManager.mapInfo.mapType == MapType.STAND)
         {
            if(param1.mapId == MapManager.mapInfo.id)
            {
               MouseProcess.execRun(MainManager.actorModel,param1.pos);
            }
            else
            {
               this.changeMap(param1.mapId,0,1,param1.pos);
            }
         }
         else if(MapManager.mapInfo.mapType == MapType.MINI_ROOM)
         {
            this.leaveMiniRoom(0,0,1,param1.mapId,param1.pos.x,param1.pos.y);
         }
      }
      
      public function tranChangeMapByTaskId(param1:int) : String
      {
         var _loc2_:String = TasksManager.getTranStr(param1);
         if(_loc2_ != "")
         {
            this.tranChangeMapByStr(_loc2_);
         }
         return _loc2_;
      }
      
      public function tranChangeMapByStr(param1:String) : void
      {
         var tran:TransportPoint = null;
         var tranType:String = null;
         var tollgateId:int = 0;
         var npcId:uint = 0;
         var timeClass:Class = null;
         var temp:Array = null;
         var mapId:int = 0;
         var srcArr:Array = null;
         var data:* = undefined;
         var selectedSummon:SummonInfo = null;
         var hatchId:int = 0;
         var summonType:int = 0;
         var summonName:String = null;
         var taskInfo:Array = null;
         var p:Point = null;
         var guide:GuideAdapter = null;
         var tranString:String = param1;
         var arr:Array = tranString.split(",");
         if(arr.length == 3)
         {
            tran = new TransportPoint();
            tran.mapId = arr[0];
            tran.pos = new Point(arr[1],arr[2]);
            this.tranChangeMap(tran);
         }
         else
         {
            arr = tranString.split("_");
            tranType = arr[0];
            if(arr.length > 1)
            {
               if(arr[0] == TransportType.NPC)
               {
                  npcId = uint(arr[1]);
                  this.tranToNpc(npcId);
               }
               else if(arr[0] == TransportType.TOLLGATE)
               {
                  tollgateId = int(arr[1]);
                  this.tranToTollgate(tollgateId);
               }
               else if(arr[0] == TransportType.TOLLGATE_ENTER_PANEL)
               {
                  tollgateId = int(arr[1]);
                  ModuleManager.turnAppModule("SPTRecordPanel","正在加载..",{"tollgateId":tollgateId});
               }
               else if(arr[0] == TransportType.TOLLGATEGIZMO)
               {
                  tollgateId = int(arr[1]);
                  this.tranToTollgateGizmo(tollgateId,arr.length >= 3 && arr[2] == "UNSPECIFIED");
               }
               else if(arr[0] == TransportType.PVETOLLGATE)
               {
                  timeClass = getDefinitionByName("com.gfp.app.fight.PveEntry") as Class;
                  if(timeClass != null)
                  {
                     if(arr[1] == "xinmo")
                     {
                        temp = [526,528,529,527,530,531,444,1220];
                        timeClass["instance"]["enterTollgate"](temp[MainManager.roleType - 1]);
                     }
                     else
                     {
                        timeClass["instance"]["enterTollgate"](int(arr[1]));
                     }
                  }
               }
               else if(arr[0] == TransportType.MAP && MapManager.mapInfo.mapType == MapType.STAND)
               {
                  if(arr.length >= 2)
                  {
                     MapManager.setMapEndAction(arr[2]);
                  }
                  mapId = int(arr[1]);
                  this.changeMap(mapId);
               }
               else if(arr[0] == TransportType.PANEL && MapManager.mapInfo.mapType == MapType.STAND)
               {
                  srcArr = arr[1].split(",");
                  data = srcArr.length > 1 ? srcArr[1] : null;
                  if(Boolean(data) && data is String)
                  {
                     data = com.adobe.serialization.json.JSON.decode(String(data));
                  }
                  if(srcArr[0] == "BossRoadMapPanel")
                  {
                     if(srcArr.length > 2)
                     {
                        ModuleManager.turnAppModule(srcArr[0],"正在加载。。。",{
                           "tag":srcArr[1],
                           "tgeid":srcArr[2]
                        });
                     }
                     else if(srcArr.length > 1)
                     {
                        ModuleManager.turnAppModule(srcArr[0],"正在加载。。。",{"tag":srcArr[1]});
                     }
                     else if(arr.length > 2)
                     {
                        if(arr.length == 3)
                        {
                           ModuleManager.turnAppModule(srcArr[0],"正在加载。。。",{"tag":arr[2]});
                        }
                        else
                        {
                           ModuleManager.turnAppModule(srcArr[0],"正在加载。。。",{
                              "tag":arr[2],
                              "tgeid":arr[3]
                           });
                        }
                     }
                     else
                     {
                        ModuleManager.turnAppModule(srcArr[0]);
                     }
                  }
                  else if(srcArr[0] == "SummonInfoPanel")
                  {
                     selectedSummon = SummonManager.getActorSummonInfo().selectedSummonInfo;
                     if(selectedSummon == null)
                     {
                        hatchId = SummonManager.getCanHatchID();
                        if(hatchId > 0)
                        {
                           summonType = int(SummonXMLInfo.getHatchSummon(hatchId));
                           summonName = SummonXMLInfo.getName(summonType);
                           AlertManager.showSimpleAlert("小侠士，你当前没有可用仙兽！" + summonName + "已可以孵化，是否孵化",function():void
                           {
                              SummonManager.hatchSummon(SummonManager.getCanHatchID());
                           });
                        }
                     }
                     else
                     {
                        ModuleManager.turnAppModule(srcArr[0],"正在加载。。。",data);
                     }
                  }
                  else
                  {
                     ModuleManager.turnAppModule(srcArr[0],"正在加载。。。",data);
                  }
               }
               else if(arr[0] == TransportType.STORY)
               {
                  taskInfo = arr[1].split(",");
                  TasksManager.exeTaskPro(taskInfo[0],taskInfo[1]);
               }
               else if(arr[0] == TransportType.FRIEND)
               {
                  getDefinitionByName("com.gfp.app.im.IMController")["show"]();
               }
               else if(arr[0] == TransportType.JUMP)
               {
                  p = new Point(arr[1],arr[2]);
                  MainManager.actorModel.pos = p;
                  MainManager.actorModel.execStandAction();
               }
               else if(arr[0] == TransportType.ESCORT)
               {
                  ActivityManagerUtil.getManagerInstance("EscortManager").selectEscortType(parseInt(arr[1]),parseInt(arr[2]));
               }
               else if(arr[0] == TransportType.GUIDE)
               {
                  guide = new GuideAdapter(parseInt(arr[1]));
                  guide.show();
               }
            }
         }
      }
      
      public function tranToTollgate(param1:int) : void
      {
         var _loc2_:TollgateInfo = TollgateXMLInfo.getTollgateInfoById(param1);
         if(_loc2_ != null && _loc2_.tranPoint.pos.length != 0)
         {
            if(_loc2_.tollgateMapID == MapManager.mapInfo.id)
            {
               MouseProcess.execRun(MainManager.actorModel,_loc2_.tollgatePosInMap);
            }
            else
            {
               MainManager.targetTollgateId = param1;
               this.tranChangeMap(_loc2_.tranPoint);
            }
         }
      }
      
      public function tranToTollgateGizmo(param1:int, param2:Boolean = false) : void
      {
         var _loc3_:TollgateInfo = TollgateXMLInfo.getTollgateInfoById(param1);
         if(_loc3_ != null && _loc3_.tranPoint.pos.length != 0)
         {
            this._gizmoTollgateId = param1;
            this._donotHighlight = param2;
            this._tollgatePosInMap = _loc3_.tranPoint.pos;
            if(_loc3_.tollgateMapID == MapManager.mapInfo.id)
            {
               MainManager.actorModel.addEventListener(MoveEvent.MOVE_START,this._addChStopListener);
               MouseProcess.execRun(MainManager.actorModel,this._tollgatePosInMap);
            }
            else
            {
               MapManager.addEventListener(MapEvent.MAP_SWITCH_COMPLETE,this._openTollgatePanel);
               this.tranChangeMap(_loc3_.tranPoint);
            }
         }
      }
      
      protected function _addChStopListener(param1:MoveEvent) : void
      {
         MainManager.actorModel.removeEventListener(MoveEvent.MOVE_START,this._addChStopListener);
         MainManager.actorModel.addEventListener(MoveEvent.MOVE_END,this._openTollgatePanel);
      }
      
      private function _openTollgatePanel(param1:Event) : void
      {
         MainManager.actorModel.removeEventListener(MoveEvent.MOVE_END,this._openTollgatePanel);
         MapManager.removeEventListener(MapEvent.MAP_SWITCH_COMPLETE,this._openTollgatePanel);
         if(this._gizmoTollgateId == 0)
         {
            return;
         }
         if(this._tollgatePosInMap == null)
         {
            return;
         }
         if(param1 is MoveEvent)
         {
            if(Point.distance(MainManager.actorModel.pos,this._tollgatePosInMap) > 50)
            {
               this._gizmoTollgateId = 0;
               this._tollgatePosInMap = null;
               return;
            }
         }
         var _loc2_:TollgateInfo = TollgateXMLInfo.getTollgateInfoById(this._gizmoTollgateId);
         var _loc3_:int = MapXMLInfo.getLandIdByMapId(_loc2_.tollgateMapID);
         if(this._gizmoTollgateId == 1457)
         {
            _loc3_ = 8;
         }
         if(this._donotHighlight)
         {
            this._gizmoTollgateId = 0;
         }
         ModuleManager.turnAppModule("BossRoadMapPanel","正在加载...",{
            "tag":_loc3_,
            "highlightId":this._gizmoTollgateId
         });
         this._gizmoTollgateId = 0;
         this._tollgatePosInMap = null;
         this._donotHighlight = false;
      }
      
      public function tranToNpc(param1:int) : void
      {
         if(param1 < 1)
         {
            return;
         }
         MainManager.targetNpcId = param1;
         var _loc2_:NpcInstanceInfo = NpcXMLInfo.getNpcInstanceById(param1);
         var _loc3_:TransportPoint = _loc2_.transportPoint;
         this.tranChangeMap(_loc3_);
      }
      
      public function destroy() : void
      {
         this.clear();
         KeyController.destroy();
         this._newMapModel = null;
         this._outPos = null;
         this._outMapInfo = null;
         this._forPos = null;
      }
      
      public function clear() : void
      {
         KeyController.instance.clear();
         if(this._mapModel)
         {
            if(MapManager.currentMap == this._mapModel)
            {
               MapManager.isInMap = false;
               MapManager.currentMap = null;
               MapManager.mapInfo = null;
            }
            this._outPos = MainManager.actorModel.pos;
            this._outMapInfo = this._mapModel.info;
            MainManager.actorModel.actionManager.clear();
            MapManager.dispatchEvent(new MapEvent(MapEvent.MAP_DESTROY,this._mapModel));
            this._mapModel.destroy();
            this._mapModel = null;
         }
         this._newMapID = 0;
         this._newMapType = 0;
      }
      
      private function startSwitch() : void
      {
         this._isSwitching = true;
         MainManager.closeOperate();
         var _loc1_:MapInfo = new MapInfo();
         if(this._isRefMap && Boolean(this._outMapInfo))
         {
            _loc1_.prevID = this._outMapInfo.prevID;
            if(this._outMapInfo.id == 40)
            {
               _loc1_.id = 7;
               _loc1_.mapType = MapType.STAND;
            }
            else
            {
               _loc1_.id = this._outMapInfo.id;
               _loc1_.mapType = this._outMapInfo.mapType;
            }
            _loc1_.styleID = MapManager.getMapStyleID(_loc1_.id,_loc1_.mapType);
         }
         else
         {
            _loc1_.prevID = this._mapModel.info.id;
            _loc1_.id = this._newMapID;
            _loc1_.mapType = this._newMapType;
            _loc1_.styleID = MapManager.getMapStyleID(_loc1_.id,_loc1_.mapType);
         }
         MainManager.actorModel.tick.stop();
         Tick.instance.stop();
         this._newMapModel = new MapModel(_loc1_,!_isLogin,!this._isRefMap);
         this._newMapModel.addEventListener(MapEvent.MAP_INIT,this.onMapInit);
         this._newMapModel.addEventListener(ErrorEvent.ERROR,this.onMapFail);
         this._newMapModel.addEventListener(MapEvent.MAP_LOADER_CLOSE,this.onMapFail);
         this._newMapModel.loadMap(this._loadingType);
         ByteArrayLoader.stop();
      }
      
      public function initMap(param1:Boolean = true) : void
      {
         if(this._newMapModel == null)
         {
            return;
         }
         this._newMapModel.removeEventListener(MapEvent.MAP_LOADER_CLOSE,this.onMapFail);
         ByteArrayLoader.play();
         DisplayUtil.removeAllChild(LayerManager.uiLevel);
         this.clear();
         CommonCache.clearCityCache();
         this._mapModel = this._newMapModel;
         this._newMapModel = null;
         this._mapModel.show(LayerManager.mapLevel);
         MapManager.currentMap = this._mapModel;
         MapManager.mapInfo = this._mapModel.info;
         MainManager.actorInfo.mapType = this._mapModel.info.mapType;
         MainManager.actorInfo.mapID = this._mapModel.info.id;
         MainManager.preMapId = this._mapModel.info.id;
         AStar.instance.init(this._mapModel);
         this._mapModel.initFunction(MainManager.actorModel);
         if(this._isRefMap)
         {
            if(this._outPos)
            {
               MainManager.actorModel.pos = this._outPos.clone();
            }
            else
            {
               MainManager.actorModel.pos = this._mapModel.info.gotoPos;
            }
         }
         else if(this._forPos)
         {
            MainManager.actorModel.pos = this._forPos;
         }
         else
         {
            MainManager.actorModel.pos = this._mapModel.info.gotoPos;
         }
         if(this._mapModel.isBlock(MainManager.actorModel.pos))
         {
            MainManager.actorModel.pos = this._mapModel.info.gotoPos;
         }
         MapManager.isFightMap = false;
         this._mapModel.contentLevel.addChild(MainManager.actorModel);
         this._mapModel.closeLoading();
         this._isSwitching = false;
         MapManager.isInMap = true;
         DepthManager.swapDepthAll(this._mapModel.contentLevel);
         MainManager.actorModel.tick.start();
         Tick.instance.start();
         MainManager.openOperate();
         if(param1 && !DeffEquiptManager.isHideAllPlayer)
         {
            SocketConnection.send(CommandID.MAP_PLAYERLIST);
         }
         MapManager.dispatchEvent(new MapEvent(MapEvent.MAP_SWITCH_COMPLETE,this._mapModel));
      }
      
      private function onMapInit(param1:Event) : void
      {
         this._newMapModel.removeEventListener(MapEvent.MAP_INIT,this.onMapInit);
         this._newMapModel.removeEventListener(ErrorEvent.ERROR,this.onMapFail);
         MapManager.dispatchEvent(new MapEvent(MapEvent.MAP_SWITCH_OPEN,this._newMapModel));
         if(_isLogin)
         {
            _isLogin = false;
            this._outMapInfo = this._mapModel.info;
            this.initMap();
            SocketConnection.addCmdListener(CommandID.MAP_ENTER,this.onEnterMap);
            SocketConnection.addCmdListener(CommandID.MAP_ON_SWITCH,this.onMapOnSwitch);
            SocketConnection.addEventListener(SocketEvent.SOCKET_ERROR,this.onSocketError);
            SocketConnection.addCmdListener(CommandID.MAP_ENTER_TRADE,this.onEnterTradeMap);
            SocketConnection.addCmdListener(CommandID.MAP_LEAVE_TRADE,this.onLeaveTradeMap);
            ShaoDangMananger.instance.getShaoDangInfo();
         }
         else if(this._isRefMap)
         {
            this.initMap();
         }
         else if(this._newMapID == 29)
         {
            SocketConnection.send(CommandID.MAP_ENTER_TRADE,this._newTradeMapId);
         }
         else if(this._tradeMapLogicId != 0)
         {
            SocketConnection.send(CommandID.MAP_LEAVE_TRADE,this._newMapID);
         }
         else if(this._forPos)
         {
            SocketConnection.send(CommandID.MAP_ENTER,0,this._newMapID,this._forPos.x,this._forPos.y,0);
         }
         else if(this._newMapModel)
         {
            SocketConnection.send(CommandID.MAP_ENTER,0,this._newMapID,this._newMapModel.info.gotoPos.x,this._newMapModel.info.gotoPos.y,this.getTeleportIndex());
         }
      }
      
      private function getTeleportIndex() : uint
      {
         var _loc1_:Number = MainManager.actorModel.x;
         var _loc2_:Number = MainManager.actorModel.y;
         var _loc3_:Number = this._mapModel.width / 2;
         var _loc4_:Number = this._mapModel.height / 2;
         var _loc5_:Number = Math.abs(_loc1_ - _loc3_);
         var _loc6_:Number = Math.abs(_loc2_ - _loc4_);
         var _loc7_:uint = 0;
         if(_loc5_ > _loc6_)
         {
            if(_loc1_ > _loc3_)
            {
               _loc7_ = 4;
            }
            else
            {
               _loc7_ = 2;
            }
         }
         else if(_loc2_ > _loc4_)
         {
            _loc7_ = 1;
         }
         else
         {
            _loc7_ = 3;
         }
         return _loc7_;
      }
      
      private function onMapOnSwitch(param1:SocketEvent) : void
      {
         if(this._newMapModel)
         {
            this.onMapFail(null);
         }
      }
      
      private function onSocketError(param1:SocketEvent) : void
      {
         if(param1.headInfo.commandID == 4001 && param1.headInfo.error == 13003)
         {
            if(this._newMapModel)
            {
               this.onMapFail(null);
            }
         }
      }
      
      private function onMapFail(param1:Event) : void
      {
         this._newMapModel.removeEventListener(MapEvent.MAP_INIT,this.onMapInit);
         this._newMapModel.removeEventListener(ErrorEvent.ERROR,this.onMapFail);
         this._newMapModel.removeEventListener(MapEvent.MAP_LOADER_CLOSE,this.onMapFail);
         this._newMapModel.closeLoading();
         this._newMapModel.destroy();
         this._newMapModel = null;
         ByteArrayLoader.play();
         MainManager.actorModel.tick.start();
         Tick.instance.start();
         this._newMapType = this._mapModel.info.mapType;
         this._newMapID = this._mapModel.info.id;
         this._mapModel.info.styleID = this._tempStyleID;
         this._mapModel.closeLoading();
         this._mapModel.contentLevel.addChild(MainManager.actorModel);
         MainManager.actorModel.execStandAction();
         MainManager.openOperate();
         MapManager.isInMap = true;
         this._isSwitching = false;
         if(!DeffEquiptManager.isHideAllPlayer)
         {
            SocketConnection.send(CommandID.MAP_PLAYERLIST);
         }
         if(param1)
         {
            if(param1.type == ErrorEvent.ERROR)
            {
               MapManager.dispatchEvent(new MapEvent(MapEvent.MAP_SWITCH_FAIL));
            }
         }
      }
      
      private function onEnterMap(param1:SocketEvent) : void
      {
         var _loc3_:UserInfo = null;
         var _loc2_:uint = param1.headInfo.userID;
         if(_loc2_ == MainManager.actorID)
         {
            UserInfo.updateActorInfo(MainManager.actorInfo,param1.data as IDataInput);
            this.initMap();
         }
         else
         {
            if(MapManager.currentMap == null || DeffEquiptManager.isHideAllPlayer)
            {
               return;
            }
            if(!UserManager.contains(_loc2_))
            {
               _loc3_ = UserInfoManager.creatInfo(_loc2_);
               _loc3_.serverID = MainManager.serverID;
               UserInfo.setForPeoleInfo(_loc3_,param1.data as IDataInput);
               MapManager.currentMap.addUser(_loc2_,new PeopleModel(_loc3_));
            }
         }
         MapManager.dispatchEvent(new MapEvent(MapEvent.USER_ENTER_MAP,MapManager.currentMap));
      }
      
      private function onEnterTradeMap(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         this._tradeMapLogicId = _loc2_.readUnsignedInt();
         this._mapModel.info.id = this._tradeMapLogicId;
         MapManager.dispatchEvent(new MapEvent(MapEvent.USER_ENTER_TRADE_MAP,MapManager.currentMap));
      }
      
      private function onLeaveTradeMap(param1:SocketEvent) : void
      {
         this._tradeMapLogicId = 0;
         this._newTradeMapId = 0;
         MapManager.dispatchEvent(new MapEvent(MapEvent.USER_LEAVE_TRADE_MAP));
         Logger.debug(this,"Leave trade room");
      }
      
      public function get isSwitching() : Boolean
      {
         return this._isSwitching;
      }
   }
}

