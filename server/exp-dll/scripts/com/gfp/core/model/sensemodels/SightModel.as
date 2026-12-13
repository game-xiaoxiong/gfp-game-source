package com.gfp.core.model.sensemodels
{
   import com.gfp.core.cache.SwfCache;
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.RoleXMLInfo;
   import com.gfp.core.config.xml.TasksXMLInfo;
   import com.gfp.core.controller.FocusKeyController;
   import com.gfp.core.events.MoveEvent;
   import com.gfp.core.events.SightModelEvent;
   import com.gfp.core.info.RoleInfo;
   import com.gfp.core.info.SightInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.TasksManager;
   import com.gfp.core.manager.UIManager;
   import com.gfp.core.map.IMapConfigFun;
   import com.gfp.core.map.MapConfigUtil;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.model.IPlayer;
   import com.gfp.core.model.SightView;
   import com.gfp.core.model.SpriteModel;
   import com.gfp.core.player.MovieClipPlayer;
   import com.gfp.core.ui.DialogBox;
   import com.gfp.core.utils.Direction;
   import com.gfp.core.utils.Logger;
   import com.gfp.core.utils.ScreenUtil;
   import com.gfp.core.utils.StringConstants;
   import com.gfp.core.utils.XMLUitl;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import org.taomee.utils.BitmapDataUtil;
   import org.taomee.utils.DisplayUtil;
   import org.taomee.utils.MathUtil;
   import org.taomee.utils.Utils;
   
   public class SightModel extends SpriteModel
   {
      
      private static const STATE_NONE:uint = 0;
      
      private static const STATE_ACCEPT:uint = 1;
      
      private static const STATE_UNREADY:uint = 2;
      
      private static const STATE_READY:uint = 3;
      
      protected var _configXML:XML;
      
      protected var _info:SightInfo = new SightInfo();
      
      protected var _nickTxt:TextField;
      
      private var _txtOff:Point;
      
      private var _sayInvTime:uint;
      
      private var _sayList:Array = [];
      
      protected var _speed:Number = 100;
      
      protected var _view:SightView;
      
      protected var _shadow:Bitmap;
      
      protected var _headOver:MovieClipPlayer;
      
      protected var _hasPlayOver:Boolean;
      
      protected var _hasPlayOut:Boolean;
      
      protected var _playAutoXMLList:XMLList;
      
      protected var _playOverXMLList:XMLList;
      
      protected var _playOutXMLList:XMLList;
      
      protected var _playOverAndEnterList:XMLList;
      
      protected var _overHitPos:Point;
      
      protected var _overHitArea:int;
      
      protected var _outHitPos:Point;
      
      protected var _outHitArea:int;
      
      protected var _dialogBox:DialogBox;
      
      protected var _dialogInvTimeID:uint;
      
      protected var _dialogLangs:Array;
      
      private var _taskSign:MovieClip;
      
      private var _taskSignState:uint = 0;
      
      public var sightType:String;
      
      public const OUT_HIT_AREA:int = 30;
      
      protected var _isActorHitOut:Boolean = false;
      
      protected var _isActorHitOver:Boolean = false;
      
      public function SightModel(param1:XML)
      {
         this._configXML = param1;
         super();
      }
      
      override protected function initial() : void
      {
         super.initial();
         mouseChildren = false;
         mouseEnabled = false;
         if(this._configXML == null)
         {
            return;
         }
         this._info.id = uint(this._configXML.attribute(MapConfigUtil.A_ID));
         this._info.name = String(this._configXML.attribute(MapConfigUtil.A_NAME));
         this._info.dir = String(this._configXML.attribute(MapConfigUtil.A_DIR));
         this._info.defaultPos = XMLUitl.toPoint(String(this._configXML.attribute(MapConfigUtil.A_POS)));
         this._info.shadow = uint(this._configXML.attribute(MapConfigUtil.A_SHADOW));
         this._txtOff = XMLUitl.toPoint(String(this._configXML.attribute(MapConfigUtil.A_TXTOFF)));
         if(this._txtOff == null)
         {
            this._txtOff = new Point();
         }
         this._shadow = UIManager.getBitmap("UI_Shadow");
         if(this._info.shadow == 1)
         {
            this.showShadow();
         }
         else
         {
            this.hideShadow();
         }
         var _loc1_:XML = this._configXML.elements(MapConfigUtil.S_METERIALINFO)[0];
         if(_loc1_)
         {
            this._info.meterialType = uint(_loc1_.attribute(MapConfigUtil.A_TYPE));
            this._info.meterialSrc = String(_loc1_.attribute(MapConfigUtil.A_SRC));
            this._info.meterialLevel = String(_loc1_.attribute(MapConfigUtil.A_LEVEL));
         }
         if(this._info.meterialType == 2)
         {
            spriteID = parseInt(this._info.meterialSrc);
            if(spriteID)
            {
               this.updateRole(spriteID);
            }
         }
         pos = this._info.defaultPos;
         if(this._info.name != "")
         {
            this.setNickName();
         }
         this.initDialog(this._configXML.elements(MapConfigUtil.T_SAY)[0]);
         this.initPlay(this._configXML.elements(MapConfigUtil.S_PLAYEVENT)[0]);
      }
      
      private function updateRole(param1:int) : void
      {
         var _loc2_:RoleInfo = RoleXMLInfo.getInfo(param1);
         if(_loc2_)
         {
            this._speed = _loc2_.speed;
            length = _loc2_.length;
            width = _loc2_.width;
            height = _loc2_.height;
            this._info.name = _loc2_.name;
         }
      }
      
      public function get info() : SightInfo
      {
         return this._info;
      }
      
      public function set info(param1:SightInfo) : void
      {
         this._info = param1;
      }
      
      public function get configXML() : XML
      {
         return this._configXML;
      }
      
      public function get player() : IPlayer
      {
         return this._view;
      }
      
      override public function set direction(param1:String) : void
      {
         if(param1 == null || param1 == "")
         {
            return;
         }
         if(_direction == param1)
         {
            return;
         }
         if(this._view)
         {
            if(param1 == Direction.LEFT)
            {
               this._view.scaleX = -1;
            }
            else if(param1 == Direction.RIGHT)
            {
               this._view.scaleX = 1;
            }
         }
         super.direction = param1;
      }
      
      public function set nickText(param1:String) : void
      {
         if(this._nickTxt)
         {
            this._nickTxt.text = param1;
         }
      }
      
      public function showShadow() : void
      {
         if(this._shadow)
         {
            addChildAt(this._shadow,0);
         }
      }
      
      public function hideShadow() : void
      {
         if(this._shadow)
         {
            DisplayUtil.removeForParent(this._shadow);
         }
      }
      
      public function hideHeadOver() : void
      {
         if(this._headOver)
         {
            DisplayUtil.removeForParent(this._headOver);
         }
      }
      
      override protected function removeEvent() : void
      {
         super.removeEvent();
         MainManager.actorModel.removeEventListener(MoveEvent.MOVE_ENTER,this.onActorMove);
         MainManager.actorModel.removeEventListener(MoveEvent.MOVE_START,this.onActorWalkStart);
         clearInterval(this._dialogInvTimeID);
      }
      
      override public function destroy() : void
      {
         if(this._nickTxt)
         {
            this._nickTxt.cacheAsBitmap = false;
            this._nickTxt = null;
         }
         SwfCache.cancel(ClientConfig.getResPath(this._info.src),this.onMcResLoad);
         super.destroy();
         DisplayUtil.removeForParent(this._view);
         if(this._view)
         {
            this._view.destroy();
         }
         this._view = null;
         this._configXML = null;
         this._info = null;
         this._headOver = null;
      }
      
      override protected function drawLayout() : void
      {
         super.drawLayout();
         if(this._nickTxt)
         {
            this._nickTxt.x = -this._nickTxt.textWidth / 2 + this._txtOff.x;
            this._nickTxt.y = -(height + 10) + this._txtOff.y;
            setChildIndex(this._nickTxt,numChildren - 1);
         }
         if(this._shadow)
         {
            this._shadow.scaleX = this._shadow.scaleY = _length / this._shadow.width;
            this._shadow.x = -this._shadow.width / 2;
            this._shadow.y = -this._shadow.height / 2;
         }
         if(this._taskSign)
         {
            this._taskSign.x = this._txtOff.x;
            this._taskSign.y = -(height + 30) + this._txtOff.y;
            addChild(this._taskSign);
         }
      }
      
      public function playAnimation(param1:uint = 0) : void
      {
         if(this._view)
         {
            if(this._view.totalFrames == 1)
            {
               return;
            }
            if(param1 == 0)
            {
               this._view.play();
            }
            else
            {
               this._view.gotoAndPlay(param1);
            }
         }
      }
      
      public function stopAnimation(param1:uint = 1) : void
      {
         if(this._view)
         {
            this._view.gotoAndStop(param1);
         }
      }
      
      public function refreshActorOver() : void
      {
         this.onActorWalkStart();
      }
      
      public function refreshTaskSign() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:Array = null;
         var _loc3_:Array = TasksXMLInfo.getLinkerOvers(this._info.id);
         _loc2_ = int(_loc3_.length);
         _loc1_ = 0;
         while(_loc1_ < _loc2_)
         {
            if(TasksManager.isReady(uint(_loc3_[_loc1_])))
            {
               this.setTaskSign(STATE_READY);
               return;
            }
            _loc1_++;
         }
         var _loc4_:Array = TasksXMLInfo.getLinkerProcess(this._info.id);
         _loc2_ = int(_loc4_.length);
         _loc1_ = 0;
         while(_loc1_ < _loc2_)
         {
            _loc6_ = String(_loc4_[_loc1_]).split(StringConstants.TASK_PARAM_SIGN);
            if(TasksManager.isProcess(uint(_loc6_[0]),uint(_loc6_[1])))
            {
               this.setTaskSign(STATE_READY);
               return;
            }
            _loc1_++;
         }
         var _loc5_:Array = TasksXMLInfo.getLinkerAccepts(this._info.id);
         _loc2_ = int(_loc5_.length);
         _loc1_ = 0;
         while(_loc1_ < _loc2_)
         {
            if(TasksManager.isAcceptable(uint(_loc5_[_loc1_])))
            {
               this.setTaskSign(STATE_ACCEPT);
               return;
            }
            _loc1_++;
         }
         _loc2_ = int(_loc3_.length);
         _loc1_ = 0;
         while(_loc1_ < _loc2_)
         {
            if(TasksManager.isAccepted(uint(_loc3_[_loc1_])))
            {
               this.setTaskSign(STATE_UNREADY);
               return;
            }
            _loc1_++;
         }
         this.setTaskSign(STATE_NONE);
      }
      
      private function setTaskSign(param1:uint) : void
      {
         if(this._taskSignState == param1)
         {
            return;
         }
         this._taskSignState = param1;
         if(this._taskSign)
         {
            DisplayUtil.removeForParent(this._taskSign);
            this._taskSign = null;
         }
         if(this._taskSignState == STATE_ACCEPT)
         {
            this._taskSign = UIManager.getMovieClip("TaskSign_CanReceive");
         }
         else if(this._taskSignState == STATE_READY)
         {
            this._taskSign = UIManager.getMovieClip("TaskSign_Ready");
         }
         else if(this._taskSignState == STATE_UNREADY)
         {
            this._taskSign = UIManager.getMovieClip("TaskSign_Unready");
         }
         if(this._taskSign)
         {
            this._taskSign.x = this._txtOff.x;
            this._taskSign.y = -(height + 30) + this._txtOff.y;
            addChild(this._taskSign);
         }
      }
      
      override protected function onAddedToStage(param1:Event) : void
      {
         super.onAddedToStage(param1);
         MainManager.actorModel.addEventListener(MoveEvent.MOVE_ENTER,this.onActorMove);
         MainManager.actorModel.addEventListener(MoveEvent.MOVE_START,this.onActorWalkStart);
         this.startAutoDialog(this._sayInvTime,this._sayList);
      }
      
      override protected function onRemoveToStage(param1:Event) : void
      {
         super.onRemoveToStage(param1);
         MainManager.actorModel.removeEventListener(MoveEvent.MOVE_ENTER,this.onActorMove);
         MainManager.actorModel.removeEventListener(MoveEvent.MOVE_START,this.onActorWalkStart);
         MainManager.actorModel.removeEventListener(MoveEvent.MOVE_ENTER,this.onActorMoveEnter);
         FocusKeyController.removeKeyListener(67,this.onMoveOverAndKeydown);
         clearInterval(this._dialogInvTimeID);
      }
      
      protected function execConfigFunction(param1:XMLList) : void
      {
         var _loc2_:XML = null;
         var _loc3_:Class = null;
         var _loc4_:IMapConfigFun = null;
         for each(_loc2_ in param1)
         {
            _loc3_ = Utils.getClass(MapConfigUtil.funClassPath + _loc2_.localName().toString());
            if(_loc3_)
            {
               _loc4_ = new _loc3_() as IMapConfigFun;
               if(!_loc4_)
               {
               }
               _loc4_.exec(this,_loc2_,param1);
            }
            else
            {
               Logger.error(this,"没有找到地图XML配置表中对应的功能类");
            }
         }
      }
      
      public function initView() : void
      {
         var _loc1_:XML = null;
         var _loc2_:Point = null;
         var _loc3_:uint = 0;
         var _loc4_:BitmapData = null;
         var _loc5_:Array = null;
         var _loc6_:MovieClip = null;
         if(this._info.meterialType == MapConfigUtil.A_FIXED)
         {
            _loc1_ = this._configXML.elements(MapConfigUtil.S_BMPINFO)[0];
            _loc2_ = XMLUitl.toPoint(String(_loc1_.attribute(MapConfigUtil.A_SIZE)));
            _loc3_ = uint(int(_loc1_.attribute(MapConfigUtil.A_FRAMES)));
            _loc4_ = MapManager.currentMap.libManager.getBitmapData(this._info.meterialSrc);
            _loc5_ = BitmapDataUtil.makeList(_loc4_,_loc2_.x,_loc2_.y,_loc3_);
            _loc4_.dispose();
            _loc4_ = null;
            this._view = new SightView();
            this._view.setSource(_loc5_,SightView.TYPE_FIXED);
            this._view.offset = String(_loc1_.attribute(MapConfigUtil.A_OFFSET)).split(",");
            addChild(this._view);
            this.execConfigFunction(this._playAutoXMLList);
         }
         else if(this._info.meterialType == MapConfigUtil.A_MCEMBED)
         {
            if(this._nickTxt)
            {
               DisplayUtil.removeForParent(this._nickTxt);
               this._nickTxt = null;
            }
            _loc6_ = this.getItemMC(this._info.meterialLevel,this._info.meterialSrc);
            this._view = new SightView();
            this._view.setSource(_loc6_,SightView.TYPE_MOVIECLIP);
            pos = new Point(_loc6_.x,_loc6_.y);
            _loc6_.x = _loc6_.y = 0;
            addChild(this._view);
            this.execConfigFunction(this._playAutoXMLList);
         }
         else if(this._info.meterialType == MapConfigUtil.A_SEQCODE)
         {
            this._view = new SightView();
            this._view.setSource(uint(this._info.meterialSrc),SightView.TYPE_NPC);
            addChild(this._view);
            this._view.init(10001);
            this._view.play();
            this.execConfigFunction(this._playAutoXMLList);
         }
         this.direction = this._info.dir;
      }
      
      public function changeNpcView(param1:int) : void
      {
         this._view.destroy();
         this._view = new SightView();
         this._view.setSource(param1,SightView.TYPE_NPC);
         addChild(this._view);
         this._view.init(10001);
         this._view.play();
         this.updateRole(param1);
      }
      
      private function getItemMC(param1:String, param2:String) : MovieClip
      {
         var _loc3_:MovieClip = null;
         if(param1 == "content")
         {
            _loc3_ = MapManager.currentMap.contentLevel[param2];
         }
         else if(param1 == "down")
         {
            _loc3_ = MapManager.currentMap.downLevel[param2];
         }
         else if(param1 == "up")
         {
            _loc3_ = MapManager.currentMap.upLevel[param2];
         }
         return _loc3_;
      }
      
      private function initDialog(param1:XML) : void
      {
         var _loc2_:XMLList = null;
         var _loc3_:XML = null;
         if(param1 == null)
         {
            return;
         }
         this._sayInvTime = uint(param1.attribute("invTime"));
         if(this._sayInvTime > 0)
         {
            this._sayList = [];
            _loc2_ = param1.elements(MapConfigUtil.NODE);
            for each(_loc3_ in _loc2_)
            {
               this._sayList.push(_loc3_.toString());
            }
            if(this._sayList.length > 0)
            {
               this.startAutoDialog(this._sayInvTime,this._sayList);
            }
         }
      }
      
      private function initPlay(param1:XML) : void
      {
         if(param1 == null)
         {
            return;
         }
         this.initPlayAuto(param1.elements(MapConfigUtil.T_PLAY_AUTO)[0]);
         this.initPlayOver(param1.elements(MapConfigUtil.T_PLAY_OVER)[0]);
         this.initPlayOut(param1.elements(MapConfigUtil.T_PLAY_OUT)[0]);
         this.initPlayAndEnter(param1.elements(MapConfigUtil.T_PLAY_OVER_AND_ENTER)[0]);
      }
      
      private function initPlayAuto(param1:XML) : void
      {
         if(param1 == null)
         {
            return;
         }
         this._playAutoXMLList = param1.elements();
      }
      
      private function initPlayOver(param1:XML) : void
      {
         if(param1 == null)
         {
            return;
         }
         this._hasPlayOver = true;
         this._playOverXMLList = param1.elements();
         if(this._playOverXMLList.length() == 0)
         {
            return;
         }
         this._overHitPos = XMLUitl.toPoint(String(param1.attribute(MapConfigUtil.A_HITPOS)));
         if(this._overHitPos.length == 0)
         {
            this._overHitPos = pos;
         }
         this._overHitArea = int(param1.attribute(MapConfigUtil.A_HITAREA));
         if(this._overHitArea == 0)
         {
            this._overHitArea = this.OUT_HIT_AREA;
         }
         MainManager.actorModel.addEventListener(MoveEvent.MOVE_START,this.onActorWalkStart);
         MainManager.actorModel.addEventListener(MoveEvent.MOVE_ENTER,this.onActorMove);
      }
      
      private function initPlayOut(param1:XML) : void
      {
         if(param1 == null)
         {
            return;
         }
         this._hasPlayOut = true;
         this._playOutXMLList = param1.elements();
         if(this._playOutXMLList.length() == 0)
         {
            return;
         }
         this._outHitPos = XMLUitl.toPoint(String(param1.attribute(MapConfigUtil.A_HITPOS)));
         if(this._outHitPos.length == 0)
         {
            this._outHitPos = pos;
         }
         this._outHitArea = int(param1.attribute(MapConfigUtil.A_HITAREA));
         if(this._outHitArea == 0)
         {
            this._outHitArea = this.OUT_HIT_AREA;
         }
         MainManager.actorModel.addEventListener(MoveEvent.MOVE_START,this.onActorWalkStart);
         MainManager.actorModel.addEventListener(MoveEvent.MOVE_ENTER,this.onActorMove);
      }
      
      private function initPlayAndEnter(param1:XML) : void
      {
         if(param1 == null)
         {
            return;
         }
         this._hasPlayOver = true;
         this._hasPlayOut = true;
         this._playOverAndEnterList = param1.elements();
         if(this._playOverAndEnterList.length() == 0)
         {
            return;
         }
         this._overHitPos = XMLUitl.toPoint(String(param1.attribute(MapConfigUtil.A_HITPOS)));
         if(this._overHitPos.length == 0)
         {
            this._overHitPos = pos;
         }
         this._overHitArea = int(param1.attribute(MapConfigUtil.A_HITAREA));
         if(this._overHitArea == 0)
         {
            this._overHitArea = this.OUT_HIT_AREA;
         }
         this._outHitPos = XMLUitl.toPoint(String(param1.attribute(MapConfigUtil.A_HITPOS)));
         if(this._outHitPos.length == 0)
         {
            this._outHitPos = pos;
         }
         this._outHitArea = int(param1.attribute(MapConfigUtil.A_HITAREA));
         if(this._outHitArea == 0)
         {
            this._outHitArea = this.OUT_HIT_AREA;
         }
         MainManager.actorModel.addEventListener(MoveEvent.MOVE_ENTER,this.onActorMoveEnter);
      }
      
      protected function onActorWalkStart(param1:MoveEvent = null) : void
      {
         if(this._hasPlayOver)
         {
            if(Point.distance(MainManager.actorModel.pos,this._overHitPos) <= this._overHitArea)
            {
               this._isActorHitOver = true;
            }
            else
            {
               this._isActorHitOver = false;
            }
         }
         if(this._hasPlayOut)
         {
            if(Point.distance(MainManager.actorModel.pos,this._outHitPos) <= this._outHitArea)
            {
               this._isActorHitOut = true;
            }
            else
            {
               this._isActorHitOut = false;
            }
         }
      }
      
      protected function onActorMove(param1:MoveEvent) : void
      {
         if(this._hasPlayOver)
         {
            if(!this._isActorHitOver)
            {
               if(Point.distance(MainManager.actorModel.pos,this._overHitPos) <= this._overHitArea)
               {
                  this._isActorHitOver = true;
                  this.execConfigFunction(this._playOverXMLList);
               }
            }
         }
         if(this._hasPlayOut)
         {
            if(this._isActorHitOut)
            {
               if(Point.distance(MainManager.actorModel.pos,this._outHitPos) > this._outHitArea)
               {
                  this._isActorHitOut = false;
                  this.execConfigFunction(this._playOutXMLList);
               }
            }
         }
      }
      
      private function onActorMoveEnter(param1:MoveEvent) : void
      {
         if(!this._isActorHitOver)
         {
            if(Point.distance(MainManager.actorModel.pos,this._overHitPos) <= this._overHitArea)
            {
               this._isActorHitOver = true;
               FocusKeyController.addKeyListener(67,this.onMoveOverAndKeydown);
            }
         }
         else if(Point.distance(MainManager.actorModel.pos,this._overHitPos) > this._overHitArea)
         {
            this._isActorHitOver = false;
            FocusKeyController.removeKeyListener(67,this.onMoveOverAndKeydown);
         }
      }
      
      private function onMoveOverAndKeydown(param1:Event) : void
      {
         if(Point.distance(MainManager.actorModel.pos,this._overHitPos) <= this._overHitArea && visible == true)
         {
            this.execConfigFunction(this._playOverAndEnterList);
            dispatchEvent(new SightModelEvent(SightModelEvent.SIGHTMODEL_KEYENTER));
         }
      }
      
      protected function onMcResLoad(param1:SwfInfo) : void
      {
         this._view = new SightView();
         this._view.setSource(param1.content as MovieClip,SightView.TYPE_MOVIECLIP);
         this.direction = _direction;
         addChild(this._view);
         this.execConfigFunction(this._playAutoXMLList);
      }
      
      protected function onBmpResLoad(param1:SwfInfo) : void
      {
         this._view = new SightView();
         this._view.setSource(param1.content as MovieClip,SightView.TYPE_MOVIECLIP);
         this.direction = _direction;
         addChild(this._view);
         this.execConfigFunction(this._playAutoXMLList);
      }
      
      public function showBox(param1:String, param2:Number = 0) : void
      {
         if(this._dialogBox)
         {
            this._dialogBox.destroy();
            this._dialogBox = null;
         }
         this._dialogBox = new DialogBox();
         this._dialogBox.name = "dialogBox";
         this._dialogBox.show(param1,0,-height + param2,this);
      }
      
      public function startAutoDialog(param1:uint, param2:Array) : void
      {
         if(param1 == 0)
         {
            return;
         }
         if(param2.length == 0)
         {
            return;
         }
         this._dialogLangs = param2.concat();
         clearInterval(this._dialogInvTimeID);
         this._dialogInvTimeID = setInterval(this.onAutoDialog,MathUtil.randomHalfAdd(param1 * 1000));
      }
      
      private function onAutoDialog() : void
      {
         var _loc1_:String = this._dialogLangs[int(this._dialogLangs.length * Math.random())];
         if(_loc1_ != "")
         {
            this.showBox(_loc1_);
         }
      }
      
      public function checkViewVisible() : void
      {
         if(this is DoorModel)
         {
            return;
         }
         if(this.info.id < 10025)
         {
            return;
         }
         if(MapManager.mapInfo.mapType == MapType.STAND)
         {
            if(ScreenUtil.isPointVisible(localToGlobal(_pos),_pos,width,height))
            {
               this.playAnimation();
            }
            else
            {
               this.stopAnimation();
            }
         }
      }
      
      public function setNickName() : void
      {
         if(this._nickTxt == null)
         {
            this._nickTxt = new TextField();
            this._nickTxt.mouseEnabled = false;
            this._nickTxt.defaultTextFormat = new TextFormat(null,14,255);
            this._nickTxt.cacheAsBitmap = true;
            this._nickTxt.autoSize = TextFieldAutoSize.CENTER;
            this._nickTxt.filters = [new GlowFilter(16777215,1,3,3,5)];
         }
         this.nickText = this._info.name;
         addChild(this._nickTxt);
      }
   }
}

