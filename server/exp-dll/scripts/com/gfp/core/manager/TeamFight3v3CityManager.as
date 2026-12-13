package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.events.MapEvent;
   import com.gfp.core.events.MoveEvent;
   import com.gfp.core.events.UserEvent;
   import com.gfp.core.info.fight.BruiseInfo;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.model.HiddenModel;
   import com.gfp.core.model.PeopleModel;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.ui.alert.TextAlert;
   import com.gfp.core.ui.component.ProcessTimeBar;
   import com.gfp.core.ui.component.ResourceAddTip;
   import com.gfp.core.ui.component.StageGoldScorePanel;
   import com.gfp.core.utils.HiddenState;
   import com.greensock.TweenLite;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.utils.ByteArray;
   import flash.utils.clearTimeout;
   import org.taomee.net.SocketEvent;
   import org.taomee.utils.DisplayUtil;
   
   public class TeamFight3v3CityManager
   {
      
      private static var _instance:TeamFight3v3CityManager;
      
      private var _teamScore1:int;
      
      private var _teamScore2:int;
      
      private var _fengTeamId:int;
      
      private var _shuiTeamId:int;
      
      private var _isTeam1Stolen:Boolean;
      
      private var _isTeam2Stolen:Boolean;
      
      private var _fengStatus:int;
      
      private var _shuiStatus:int;
      
      private var _gold1Status:int;
      
      private var _gold2Status:int;
      
      private var _jiTanTeamId:int;
      
      private var _jiTanStatus:int;
      
      private var _processBar:ProcessTimeBar;
      
      private var _processModel:HiddenModel;
      
      private var _processTimer:int;
      
      private var _resource:ResourceAddTip;
      
      private var _goldStolenMovie:MovieClip;
      
      private var _fengTakeMove:MovieClip;
      
      private var _shuiTakeMove:MovieClip;
      
      private var _jiTanTakeMove:MovieClip;
      
      private var _goldDispearTip:MovieClip;
      
      private var _flagMovies:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      public var isStart:Boolean;
      
      private var _panel:StageGoldScorePanel;
      
      public function TeamFight3v3CityManager()
      {
         super();
      }
      
      public static function getInstance() : TeamFight3v3CityManager
      {
         if(_instance == null)
         {
            _instance = new TeamFight3v3CityManager();
         }
         return _instance;
      }
      
      public static function isRoleType(param1:int) : Boolean
      {
         if(param1 >= 30041 && param1 <= 30044 || param1 == 30046)
         {
            return true;
         }
         return false;
      }
      
      public function setup() : void
      {
         this.isStart = true;
         this.init();
      }
      
      private function init() : void
      {
         this.initUI();
         this.addEvent();
      }
      
      private function initUI() : void
      {
         this._panel = new StageGoldScorePanel();
         this._panel.x = LayerManager.stageWidth / 2;
         this._panel.y = LayerManager.stageHeight - 60;
         LayerManager.topLevel.addChild(this._panel);
      }
      
      private function addEvent() : void
      {
         SocketConnection.addCmdListener(CommandID.FIGHT_COMMON_NOTIFY,this.onInfo);
         MapManager.addEventListener(MapEvent.STAGE_USER_LISET_COMPLETE,this.onUserLoadComplete);
      }
      
      private function removeEvent() : void
      {
         SocketConnection.removeCmdListener(CommandID.FIGHT_COMMON_NOTIFY,this.onInfo);
         MapManager.removeEventListener(MapEvent.STAGE_USER_LISET_COMPLETE,this.onUserLoadComplete);
      }
      
      private function checkModelStatus(param1:UserModel) : void
      {
         var _loc2_:MovieClip = null;
         if(param1.info.troop == 1)
         {
            _loc2_ = MapManager.currentMap.libManager.getMovieClip("UI_PvpSideWrite");
         }
         else if(param1.info.troop == 2)
         {
            _loc2_ = MapManager.currentMap.libManager.getMovieClip("UI_PvpSideBlack");
         }
         if(_loc2_)
         {
            _loc2_.mouseEnabled = false;
            _loc2_.mouseChildren = false;
            _loc2_.y = -param1.height;
            param1.addChild(_loc2_);
            this._flagMovies.push(_loc2_);
         }
      }
      
      private function onUserLoadComplete(param1:MapEvent) : void
      {
         var _loc3_:UserModel = null;
         var _loc2_:Array = UserManager.getModels();
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_ is PeopleModel)
            {
               this.checkModelStatus(_loc3_);
            }
         }
         this.checkModelStatus(MainManager.actorModel);
      }
      
      private function onInfo(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         var _loc3_:int = _loc2_.readInt();
         this.teamScore1 = _loc2_.readInt();
         this.teamScore2 = _loc2_.readInt();
         this.fengTeamId = _loc2_.readInt();
         this.shuiTeamId = _loc2_.readInt();
         this.isTeam1Stolen = _loc2_.readInt() != 0;
         this.isTeam2Stolen = _loc2_.readInt() != 0;
         this.fengStatus = _loc2_.readInt();
         this.shuiStatus = _loc2_.readInt();
         this.gold1Status = _loc2_.readInt();
         this.gold2Status = _loc2_.readInt();
         _loc2_.position = 4 * 13;
         this.jiTanStatus = _loc2_.readInt();
         this.jiTanTeamId = _loc2_.readInt();
      }
      
      public function destory() : void
      {
         var _loc1_:MovieClip = null;
         this.isStart = false;
         this.removeEvent();
         if(this._processBar)
         {
            this._processBar.destory();
            this._processBar = null;
         }
         if(this._resource)
         {
            this._resource.destory();
            this._resource = null;
         }
         if(this._goldStolenMovie)
         {
            TweenLite.killTweensOf(this._goldStolenMovie);
            DisplayUtil.removeForParent(this._goldStolenMovie);
            this._goldStolenMovie = null;
         }
         if(this._goldDispearTip)
         {
            TweenLite.killTweensOf(this._goldDispearTip);
            DisplayUtil.removeForParent(this._goldDispearTip);
            this._goldDispearTip = null;
         }
         if(this._fengTakeMove)
         {
            DisplayUtil.removeForParent(this._fengTakeMove);
            this._fengTakeMove = null;
         }
         if(this._shuiTakeMove)
         {
            DisplayUtil.removeForParent(this._shuiTakeMove);
            this._shuiTakeMove = null;
         }
         if(this._jiTanTakeMove)
         {
            DisplayUtil.removeForParent(this._jiTanTakeMove);
            this._jiTanTakeMove = null;
         }
         for each(_loc1_ in this._flagMovies)
         {
            DisplayUtil.removeForParent(_loc1_);
         }
         this._flagMovies = new Vector.<MovieClip>();
         if(this._panel)
         {
            this._panel.destory();
            this._panel = null;
         }
         this.teamScore1 = 0;
         this.teamScore2 = 0;
         this.fengTeamId = 0;
         this.shuiTeamId = 0;
         this.isTeam1Stolen = false;
         this.isTeam2Stolen = false;
         this.fengStatus = 0;
         this.shuiStatus = 0;
         this.gold1Status = 0;
         this.gold2Status = 0;
      }
      
      public function get fengTeamId() : int
      {
         return this._fengTeamId;
      }
      
      public function set fengTeamId(param1:int) : void
      {
         if(param1 != this._fengTeamId)
         {
            this._fengTeamId = param1;
            this.updateFengStatus();
            CustomEventMananger.dispatchEvent(new Event(CustomEventMananger.TEAM_GOLD_SCORE_CHANGED));
         }
      }
      
      public function get shuiTeamId() : int
      {
         return this._shuiTeamId;
      }
      
      public function set shuiTeamId(param1:int) : void
      {
         if(param1 != this._shuiTeamId)
         {
            this._shuiTeamId = param1;
            this.updateShuiStatus();
            CustomEventMananger.dispatchEvent(new Event(CustomEventMananger.TEAM_GOLD_SCORE_CHANGED));
         }
      }
      
      private function updateJiTanStatus() : void
      {
         var _loc1_:UserModel = null;
         if(this._jiTanTeamId != 0)
         {
            _loc1_ = UserManager.getModelByRoleType(30046);
            if(_loc1_ == null)
            {
               return;
            }
            if(this._jiTanTakeMove == null)
            {
               this._jiTanTakeMove = MapManager.currentMap.libManager.getMovieClip("StageTakeBox");
               this._jiTanTakeMove.mouseChildren = false;
               this._jiTanTakeMove.mouseEnabled = false;
            }
            this._jiTanTakeMove.gotoAndStop(this._jiTanTeamId);
            _loc1_.addChild(this._jiTanTakeMove);
         }
         else
         {
            DisplayUtil.removeForParent(this._jiTanTakeMove,false);
         }
      }
      
      private function updateFengStatus() : void
      {
         var _loc1_:UserModel = null;
         if(this._fengTeamId != 0)
         {
            _loc1_ = UserManager.getModelByRoleType(30041);
            if(_loc1_ == null)
            {
               return;
            }
            if(this._fengTakeMove == null)
            {
               this._fengTakeMove = MapManager.currentMap.libManager.getMovieClip("StageTakeBox");
               this._fengTakeMove.mouseChildren = false;
               this._fengTakeMove.mouseEnabled = false;
            }
            this._fengTakeMove.gotoAndStop(this._fengTeamId);
            _loc1_.addChild(this._fengTakeMove);
         }
         else
         {
            DisplayUtil.removeForParent(this._fengTakeMove,false);
         }
      }
      
      private function updateShuiStatus() : void
      {
         var _loc1_:UserModel = null;
         if(this._shuiTeamId != 0)
         {
            _loc1_ = UserManager.getModelByRoleType(30042);
            if(_loc1_ == null)
            {
               return;
            }
            if(this._shuiTakeMove == null)
            {
               this._shuiTakeMove = MapManager.currentMap.libManager.getMovieClip("StageTakeBox");
               this._shuiTakeMove.mouseChildren = false;
               this._shuiTakeMove.mouseEnabled = false;
            }
            this._shuiTakeMove.gotoAndStop(this._shuiTeamId);
            _loc1_.addChild(this._shuiTakeMove);
         }
         else
         {
            DisplayUtil.removeForParent(this._shuiTakeMove,false);
         }
      }
      
      public function get isTeam1Stolen() : Boolean
      {
         return this._isTeam1Stolen;
      }
      
      public function set isTeam1Stolen(param1:Boolean) : void
      {
         if(param1 != this._isTeam1Stolen)
         {
            this._isTeam1Stolen = param1;
            if(param1)
            {
               this.showGodStolen(1);
            }
         }
      }
      
      public function get isTeam2Stolen() : Boolean
      {
         return this._isTeam2Stolen;
      }
      
      public function set isTeam2Stolen(param1:Boolean) : void
      {
         if(param1 != this._isTeam2Stolen)
         {
            this._isTeam2Stolen = param1;
            if(param1)
            {
               this.showGodStolen(2);
            }
         }
      }
      
      private function showGodStolen(param1:int) : void
      {
         if(this._goldStolenMovie == null)
         {
            this._goldStolenMovie = MapManager.currentMap.libManager.getMovieClip("StageTakeGod");
            this._goldStolenMovie.mouseChildren = false;
            this._goldStolenMovie.mouseEnabled = false;
         }
         TweenLite.killTweensOf(this._goldStolenMovie);
         this._goldStolenMovie.gotoAndStop(param1);
         this._goldStolenMovie.y = 130;
         this._goldStolenMovie.x = LayerManager.stageWidth / 2;
         LayerManager.topLevel.addChild(this._goldStolenMovie);
         this._goldStolenMovie.alpha = 1;
         this._goldStolenMovie.visible = true;
         TweenLite.to(this._goldStolenMovie,3,{
            "alpha":0,
            "onComplete":this.onGodTipFinish
         });
      }
      
      private function onGodTipFinish() : void
      {
         DisplayUtil.removeForParent(this._goldStolenMovie,false);
         if(this._goldDispearTip == null)
         {
            this._goldDispearTip = MapManager.currentMap.libManager.getMovieClip("StageGodDispearTip");
            this._goldDispearTip.mouseChildren = false;
            this._goldDispearTip.mouseEnabled = false;
         }
         this._goldDispearTip.y = 130;
         this._goldDispearTip.x = LayerManager.stageWidth / 2;
         LayerManager.topLevel.addChild(this._goldDispearTip);
         this._goldDispearTip.alpha = 1;
         this._goldDispearTip.visible = true;
         TweenLite.to(this._goldDispearTip,3,{
            "alpha":0,
            "onComplete":this.onGodDispearFinish
         });
      }
      
      private function onGodDispearFinish() : void
      {
         DisplayUtil.removeForParent(this._goldDispearTip,false);
      }
      
      public function showProcess(param1:HiddenModel, param2:int, param3:int) : void
      {
         this._processModel = param1;
         this._processTimer = param3;
         if(this._processBar)
         {
            this._processBar.reset(param2);
         }
         else
         {
            this._processBar = new ProcessTimeBar(param2,this.processComplete);
         }
         this._processBar.x = param1.x - 20;
         this._processBar.y = param1.y - param1.height - 20;
         MapManager.currentMap.upLevel.addChild(this._processBar);
         this.addProcessEvent();
      }
      
      private function processComplete() : void
      {
         this.removeProcessEvent();
      }
      
      public function addProcessEvent() : void
      {
         MainManager.actorModel.addEventListener(MoveEvent.MOVE_ENTER,this.onActorMoveForStandMap);
         UserManager.addEventListener(UserEvent.USER_DPS_HIT,this.onDpsHit);
      }
      
      public function removeProcessEvent() : void
      {
         MainManager.actorModel.removeEventListener(MoveEvent.MOVE_ENTER,this.onActorMoveForStandMap);
         UserManager.removeEventListener(UserEvent.USER_DPS_HIT,this.onDpsHit);
      }
      
      private function onDpsHit(param1:UserEvent) : void
      {
         var _loc2_:BruiseInfo = param1.data as BruiseInfo;
         if(_loc2_.userID == MainManager.actorID && _loc2_.decHP != 0)
         {
            this.stopProcess();
         }
      }
      
      private function onActorMoveForStandMap(param1:MoveEvent) : void
      {
         this.stopProcess();
      }
      
      private function stopProcess() : void
      {
         SocketConnection.send(CommandID.STAGE_HIDDEN_OPENED,this._processModel.info.userID,this._processModel.info.roleType,HiddenState.STATE_HIDDEN);
         this._processBar.stop();
         this.removeProcessEvent();
         clearTimeout(this._processTimer);
         this._processTimer = 0;
      }
      
      public function get teamScore1() : int
      {
         return this._teamScore1;
      }
      
      public function set teamScore1(param1:int) : void
      {
         var _loc2_:int = 0;
         if(param1 != this._teamScore1)
         {
            _loc2_ = param1 - this._teamScore1;
            this._teamScore1 = param1;
            this.onScoreAdd(_loc2_,this.isMyTeam(1));
            CustomEventMananger.dispatchEvent(new Event(CustomEventMananger.TEAM_GOLD_SCORE_CHANGED));
         }
      }
      
      public function get teamScore2() : int
      {
         return this._teamScore2;
      }
      
      public function set teamScore2(param1:int) : void
      {
         var _loc2_:int = 0;
         if(param1 != this._teamScore2)
         {
            _loc2_ = param1 - this._teamScore2;
            this._teamScore2 = param1;
            this.onScoreAdd(_loc2_,this.isMyTeam(2));
            CustomEventMananger.dispatchEvent(new Event(CustomEventMananger.TEAM_GOLD_SCORE_CHANGED));
         }
      }
      
      public function isMyTeam(param1:int) : Boolean
      {
         return MainManager.actorInfo.troop == param1;
      }
      
      public function onScoreAdd(param1:int, param2:Boolean) : void
      {
         if(param2)
         {
            if(param1 <= 0)
            {
               return;
            }
            if(this._resource == null)
            {
               this._resource = new ResourceAddTip(param1);
            }
            else
            {
               this._resource.setNum(param1);
            }
            this._resource.x = LayerManager.stageWidth >> 1;
            this._resource.y = 100;
            this._resource.show(LayerManager.topLevel);
         }
      }
      
      public function get fengStatus() : int
      {
         return this._fengStatus;
      }
      
      public function set fengStatus(param1:int) : void
      {
         if(param1 != this._fengStatus)
         {
            if(param1 == 1)
            {
               TextAlert.show("风车正在被白队占领。");
            }
            else if(param1 == 2)
            {
               TextAlert.show("风车正在被黑队占领。");
            }
            else if(param1 == 0)
            {
               if(this._fengStatus == 1 && this._fengTeamId != 1)
               {
                  TextAlert.show("白队中断了对风车的占领。");
               }
               else if(this._fengStatus == 2 && this._fengTeamId != 2)
               {
                  TextAlert.show("黑队中断了对风车的占领。");
               }
            }
            this._fengStatus = param1;
         }
      }
      
      public function get shuiStatus() : int
      {
         return this._shuiStatus;
      }
      
      public function set shuiStatus(param1:int) : void
      {
         if(param1 != this._shuiStatus)
         {
            if(param1 == 1)
            {
               TextAlert.show("水井正在被白队占领。");
            }
            else if(param1 == 2)
            {
               TextAlert.show("水井正在被黑队占领。");
            }
            else if(param1 == 0)
            {
               if(this._shuiStatus == 1 && this._shuiTeamId != 1)
               {
                  TextAlert.show("白队中断了对水井的占领。");
               }
               else if(this._shuiStatus == 2 && this._shuiTeamId != 2)
               {
                  TextAlert.show("黑队中断了对水井的占领。");
               }
            }
            this._shuiStatus = param1;
         }
      }
      
      public function get gold1Status() : int
      {
         return this._gold1Status;
      }
      
      public function set gold1Status(param1:int) : void
      {
         if(param1 != this._gold1Status)
         {
            if(param1 == 1)
            {
               TextAlert.show("白方金矿正在被白队占领。");
            }
            else if(param1 == 2)
            {
               TextAlert.show("白方金矿正在被黑队占领。");
            }
            else if(param1 == 0)
            {
               if(this._gold1Status == 1)
               {
                  TextAlert.show("白队中断了对白方金矿的占领。");
               }
               else if(this._gold1Status == 2 && !this._isTeam1Stolen)
               {
                  TextAlert.show("黑队中断了对白方金矿的占领。");
               }
            }
            this._gold1Status = param1;
         }
      }
      
      public function get gold2Status() : int
      {
         return this._gold2Status;
      }
      
      public function set gold2Status(param1:int) : void
      {
         if(param1 != this._gold2Status)
         {
            if(param1 == 1)
            {
               TextAlert.show("黑方金矿正在被白队占领。");
            }
            else if(param1 == 2)
            {
               TextAlert.show("黑方金矿正在被黑队占领。");
            }
            else if(param1 == 0)
            {
               if(this._gold2Status == 1 && !this._isTeam2Stolen)
               {
                  TextAlert.show("白队中断了对黑方金矿的占领。");
               }
               else if(this._gold2Status == 2)
               {
                  TextAlert.show("黑队中断了对黑方金矿的占领。");
               }
            }
            this._gold2Status = param1;
         }
      }
      
      public function get jiTanStatus() : int
      {
         return this._jiTanStatus;
      }
      
      public function set jiTanStatus(param1:int) : void
      {
         if(param1 != this._jiTanStatus)
         {
            if(param1 == 1)
            {
               TextAlert.show("祭坛正在被白队占领。");
            }
            else if(param1 == 2)
            {
               TextAlert.show("祭坛正在被黑队占领。");
            }
            else if(param1 == 0)
            {
               if(this._jiTanStatus == 1 && this._jiTanTeamId != 1)
               {
                  TextAlert.show("白队中断了对祭坛的占领。");
               }
               else if(this._jiTanStatus == 2 && this._jiTanTeamId != 2)
               {
                  TextAlert.show("黑队中断了对祭坛的占领。");
               }
            }
            this._jiTanStatus = param1;
         }
      }
      
      public function get jiTanTeamId() : int
      {
         return this._jiTanTeamId;
      }
      
      public function set jiTanTeamId(param1:int) : void
      {
         if(param1 != this._jiTanTeamId)
         {
            this._jiTanTeamId = param1;
            this.updateJiTanStatus();
            CustomEventMananger.dispatchEvent(new Event(CustomEventMananger.TEAM_GOLD_SCORE_CHANGED));
         }
      }
   }
}

