package com.gfp.core.model
{
   import com.gfp.core.CommandID;
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.events.ActionEvent;
   import com.gfp.core.action.normal.BaseSkillAction;
   import com.gfp.core.action.normal.DieAction;
   import com.gfp.core.action.normal.RandomWalkAction;
   import com.gfp.core.action.normal.StandAction;
   import com.gfp.core.action.summon.FollowMoveAction;
   import com.gfp.core.action.summon.PosTimedMoveAction;
   import com.gfp.core.behavior.ChatBehavior;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.ActionXMLInfo;
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.config.xml.SummonXMLInfo;
   import com.gfp.core.events.MoveEvent;
   import com.gfp.core.events.UserEvent;
   import com.gfp.core.info.SummonInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.info.fight.SkillLevelInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.SummonEmotionResManager;
   import com.gfp.core.manager.SummonManager;
   import com.gfp.core.manager.UIManager;
   import com.gfp.core.manager.UserManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.player.SpngPlayer;
   import com.gfp.core.player.TurnBackPlayer;
   import com.gfp.core.ui.SummonEquipIcon;
   import com.gfp.core.utils.Logger;
   import com.gfp.core.utils.NumberUtil;
   import com.gfp.core.utils.SpriteType;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.utils.clearInterval;
   import flash.utils.clearTimeout;
   import flash.utils.setInterval;
   import flash.utils.setTimeout;
   import org.taomee.utils.DisplayUtil;
   
   public class SummonModel extends UserModel
   {
      
      private static const FOLLOW_RANGE:Number = 75;
      
      private static const PULL_RANGE:Number = 300;
      
      public static const SUMMON_AI_TIME:int = 200;
      
      public static const MODE_NONE:uint = 0;
      
      public static const MODE_FOLLOW:uint = 1;
      
      public static const MODE_ATTACK:uint = 2;
      
      public static const MODE_PICK_ITEM:uint = 3;
      
      public static const MODE_RANDOM_WALK:uint = 4;
      
      private var _actionMode:uint;
      
      private var _backMode:uint;
      
      private var _masterModel:UserModel;
      
      private var _selectJuan:Bitmap;
      
      private var _intervalCode:uint;
      
      private var _attackPos:Point;
      
      private var _attackDirection:String;
      
      private var _skillID:uint;
      
      private var _skillLv:uint;
      
      private var _duration:uint;
      
      private var _pickItemOnlyID:uint;
      
      private var _randomSpearTime:int = NumberUtil.randRange(30000,60000);
      
      private var _summonInfo:SummonInfo;
      
      private var _nickQualityUI:MovieClip;
      
      private var _vipPlayer:SpngPlayer;
      
      private var _equipIcon:SummonEquipIcon;
      
      private var preSpeakTime:int;
      
      private var setTimeOutFoeEmotionId:int;
      
      private var _wordTime:uint;
      
      private var _wordTimeID:uint;
      
      public function SummonModel(param1:SummonInfo, param2:UserModel)
      {
         var _loc3_:UserInfo = SummonManager.getSummonUserInfoBySummonInfo(param1);
         this._masterModel = param2;
         _spriteType = SpriteType.SUMMON;
         this._summonInfo = param1;
         addEventListener(MouseEvent.CLICK,this.onClick);
         mouseChildren = false;
         super(_loc3_);
         if(SummonXMLInfo.isLegendRecommend(this._summonInfo.roleID))
         {
            this.createEquipIcon();
         }
      }
      
      private function createEquipIcon() : void
      {
         this._equipIcon = new SummonEquipIcon(true);
         _iconContainer.addChild(this._equipIcon);
      }
      
      override public function changeRoleView(param1:uint) : void
      {
         super.changeRoleView(param1);
      }
      
      override public function resetRoleView() : void
      {
         super.resetRoleView();
      }
      
      override protected function initial() : void
      {
         super.initial();
         addEventListener(Event.ADDED_TO_STAGE,this.onAddToStage);
         length = 30;
         width = 30;
         showShadow();
         if(this._masterModel)
         {
            this._masterModel.addEventListener(MoveEvent.MOVE_START,this.onMasterMoveStart);
            this._masterModel.addEventListener(MoveEvent.MOVE_END,this.onMasterMoveEnd);
            if(this._masterModel == MainManager.actorModel)
            {
               this._selectJuan = UIManager.getBitmap("UI_SelectJuan");
               this._selectJuan.x = -this._selectJuan.bitmapData.width / 2;
               this._selectJuan.y = -this._selectJuan.bitmapData.height / 2;
               addChildAt(this._selectJuan,0);
            }
         }
         this.initQulityNick();
         var _loc1_:uint = SummonXMLInfo.getVipBuff(_info.roleType);
         if(this._summonInfo.isTurnBack)
         {
            this._vipPlayer = new SpngPlayer();
            this._vipPlayer.setView(ClientConfig.getBuff("turnBack"));
            this._vipPlayer.isTick = true;
            this._vipPlayer.scaleX = this._vipPlayer.scaleY = 1.2;
            _playerContainer.addChildAt(this._vipPlayer,0);
         }
         else if(_loc1_ > 0)
         {
            this._vipPlayer = new SpngPlayer();
            this._vipPlayer.setView(ClientConfig.getBuff("vipBuff_" + _loc1_));
            this._vipPlayer.isTick = true;
            _playerContainer.addChildAt(this._vipPlayer,0);
         }
      }
      
      public function initQulityNick() : void
      {
         var _loc1_:uint = SummonManager.getQualityColorUint(this._summonInfo.quality);
         this.setSummonNickStyle(_loc1_,this._summonInfo.quality);
         if(this._nickQualityUI == null)
         {
         }
      }
      
      override protected function getChangePlayer(param1:uint) : IPlayer
      {
         var _loc2_:UserInfo = null;
         var _loc3_:TurnBackPlayer = null;
         if(param1 < 10)
         {
            _loc2_ = new UserInfo();
            _loc2_.roleType = param1;
            _loc2_.isTurnBack = true;
            _loc3_ = new TurnBackPlayer(_loc2_,this);
            _loc3_.setEquipList(new Vector.<SingleEquipInfo>());
            return _loc3_;
         }
         return super.getChangePlayer(param1);
      }
      
      private function setSummonNickStyle(param1:uint, param2:uint) : void
      {
         _nickText.setSummonNickStyle(param1,param2);
      }
      
      override public function hideNick() : void
      {
         super.hideNick();
         if(this._nickQualityUI)
         {
            DisplayUtil.removeForParent(this._nickQualityUI,false);
         }
      }
      
      override public function setNickText(param1:String, param2:Boolean = true) : void
      {
         super.setNickText(param1,param2);
         if(this._nickQualityUI != null)
         {
            this._nickQualityUI.x = _nickText.x - 10;
         }
      }
      
      private function onMasterMoveStart(param1:MoveEvent) : void
      {
         if(this._actionMode != MODE_ATTACK && this._actionMode != MODE_PICK_ITEM)
         {
            this._actionMode = MODE_FOLLOW;
         }
         else
         {
            this._backMode = MODE_FOLLOW;
         }
      }
      
      private function onMasterMoveEnd(param1:MoveEvent) : void
      {
         if(this._actionMode != MODE_ATTACK && this._actionMode != MODE_PICK_ITEM)
         {
            this._actionMode = MODE_NONE;
         }
         else
         {
            this._backMode = MODE_NONE;
         }
      }
      
      private function onAddToStage(param1:Event) : void
      {
         mouseEnabled = true;
         buttonMode = true;
         this._actionMode = MODE_NONE;
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddToStage);
         addEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveFromStage);
         if(this._masterModel)
         {
            pos = this._masterModel.pos;
         }
         if(getHP() <= 0 && MapManager.currentMap.info.mapType == MapType.PVE)
         {
            execAction(new DieAction(ActionXMLInfo.getInfo(40004),null,pos));
         }
         else
         {
            actionManager.execute(new StandAction(false,false));
         }
         if(MapManager.mapInfo.mapType != MapType.PVE)
         {
            this._intervalCode = setInterval(this.onMasterActionAI,SUMMON_AI_TIME);
         }
      }
      
      private function onRemoveFromStage(param1:Event) : void
      {
         this._actionMode = MODE_NONE;
         addEventListener(Event.ADDED_TO_STAGE,this.onAddToStage);
         removeEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveFromStage);
         clearInterval(this._intervalCode);
      }
      
      public function set masterModel(param1:UserModel) : void
      {
         this._masterModel = param1;
         this._masterModel.addEventListener(MoveEvent.MOVE,this.onMasterMove);
         this._actionMode == MODE_FOLLOW;
         this.execMasterFollow();
      }
      
      public function get masterModel() : UserModel
      {
         return this._masterModel;
      }
      
      private function onMasterMove(param1:MoveEvent) : void
      {
         this.execMasterFollow();
      }
      
      public function onMasterActionAI() : void
      {
         if(this._masterModel == null)
         {
            return;
         }
         if(this._actionMode == MODE_NONE)
         {
            this.execRandom();
         }
         else if(this._actionMode == MODE_FOLLOW)
         {
            this.execMasterFollow();
         }
         else if(this._actionMode != MODE_ATTACK)
         {
            if(this._actionMode == MODE_RANDOM_WALK)
            {
               this.execSpeak();
            }
         }
      }
      
      private function execRandom() : void
      {
         if(Point.distance(pos,this._masterModel.pos) > PULL_RANGE && actionManager.getAction(10002) == null && actionManager.getAction(10020) == null)
         {
            pos = this._masterModel.pos;
         }
      }
      
      public function execMasterFollow() : void
      {
         if(Point.distance(pos,this._masterModel.pos) > FOLLOW_RANGE && actionManager.getAction(10002) == null)
         {
            actionManager.execute(new FollowMoveAction(ActionXMLInfo.getInfo(10020),this._masterModel));
         }
      }
      
      private function execRandomWalk() : void
      {
         if(actionManager != null)
         {
            actionManager.execute(new RandomWalkAction(ActionXMLInfo.getInfo(10020),this._summonInfo.uniqueID,1,false));
         }
      }
      
      public function stopExecRandomWalk() : void
      {
         actionManager.clear();
      }
      
      public function randRange(param1:Number, param2:Number) : Number
      {
         return Math.floor(Math.random() * (param2 - param1 + 1)) + param1;
      }
      
      public function attackActionActivate(param1:Point, param2:String, param3:uint, param4:uint, param5:uint, param6:uint = 1000) : void
      {
         this._attackPos = param1;
         this._attackDirection = param2;
         this._skillID = param3;
         this._skillLv = param4;
         this._duration = param6;
         Logger.debug(this,"召唤兽模式ATTACK:" + this._actionMode);
         if(this._actionMode != param5)
         {
            this._backMode = this._actionMode;
         }
         this._actionMode = param5;
         actionManager.execute(new PosTimedMoveAction(ActionXMLInfo.getInfo(10002),this._attackPos,this._duration));
         addEventListener(MoveEvent.MOVE_END,this.onAttackMoveEnd);
      }
      
      public function pickItemActionActivate(param1:Point, param2:String, param3:uint, param4:uint, param5:uint, param6:uint = 1000) : void
      {
         this._pickItemOnlyID = param5;
         this.attackActionActivate(param1,param2,param3,param4,MODE_PICK_ITEM,param6);
      }
      
      public function startRandomWalk() : void
      {
         this._actionMode = MODE_RANDOM_WALK;
         this.execRandomWalk();
      }
      
      private function execSpeak() : void
      {
         this.preSpeakTime += SUMMON_AI_TIME;
         if(this.preSpeakTime > this._randomSpearTime)
         {
            this.summonSpeak();
            this.preSpeakTime = 0;
         }
      }
      
      private function summonSpeak() : void
      {
         var _loc1_:int = 0;
         if(this._summonInfo == null)
         {
            return;
         }
         if(this._summonInfo.mp < 50)
         {
            _loc1_ = 3;
         }
         else
         {
            _loc1_ = NumberUtil.randRange(0,2);
         }
         var _loc2_:String = CoreLanguageDefine.SUMMON_RANDOM_MSG_ARR[_loc1_];
         execBehavior(new ChatBehavior(0,_loc2_,0,false));
         if(SummonEmotionResManager.instance.isLoadComplere)
         {
            this.setTimeOutFoeEmotionId = setTimeout(this.setTimeOutFoeEmotion,5000,27 + _loc1_);
         }
      }
      
      private function setTimeOutFoeEmotion(param1:int) : void
      {
         clearTimeout(this.setTimeOutFoeEmotionId);
         execBehavior(new ChatBehavior(0,"#" + param1,0,false));
      }
      
      public function fightWord() : void
      {
      }
      
      private function execWord() : void
      {
         var _loc1_:uint = SummonManager.AI_State;
         var _loc2_:uint = NumberUtil.randRange(0,2);
         var _loc3_:String = CoreLanguageDefine.SUMMON_FIGHT_AI_WORDS[_loc1_ * 3 + _loc2_];
         execBehavior(new ChatBehavior(0,_loc3_,0,true));
         clearTimeout(this._wordTimeID);
         if(this._wordTimeID != 0)
         {
            this.fightWord();
         }
      }
      
      public function destroyAIwords() : void
      {
         clearTimeout(this._wordTimeID);
         this._wordTimeID = 0;
      }
      
      private function onAttackMoveEnd(param1:MoveEvent) : void
      {
         var _loc3_:ActionInfo = null;
         removeEventListener(MoveEvent.MOVE_END,this.onAttackMoveEnd);
         direction = this._attackDirection;
         var _loc2_:SkillLevelInfo = SkillXMLInfo.getLevelInfo(this._skillID,this._skillLv);
         if(_loc2_)
         {
            _loc3_ = ActionXMLInfo.getInfo(_loc2_.actionID);
            _loc3_.skillID = this._skillID;
            actionManager.execute(new BaseSkillAction(_loc3_,_loc2_,info.troop,false));
            addEventListener(ActionEvent.ACTION_FINISHED,this.onSkillEnd);
         }
         else
         {
            this._actionMode = this._backMode;
            Logger.debug(this,"召唤兽模式BACK:" + this._backMode);
         }
      }
      
      private function onSkillEnd(param1:ActionEvent) : void
      {
         removeEventListener(ActionEvent.ACTION_FINISHED,this.onSkillEnd);
         if(this._actionMode == MODE_PICK_ITEM)
         {
            SocketConnection.send(CommandID.ITEM_PICKUP,this._pickItemOnlyID,this.summonInfo.uniqueID);
         }
         this._actionMode = this._backMode;
         Logger.debug(this,"召唤兽模式BACK:" + this._backMode);
         actionManager.execute(new FollowMoveAction(ActionXMLInfo.getInfo(10020),this._masterModel));
      }
      
      override public function initHP(param1:int) : void
      {
         super.initHP(param1);
         this.dispatchActorHP();
      }
      
      override public function setHP(param1:int, param2:uint = 0) : void
      {
         super.setHP(param1,param2);
         this.dispatchActorHP();
      }
      
      override protected function _hpfun(param1:uint) : void
      {
         super._hpfun(param1);
         this.dispatchActorHP();
         if(_hp <= 0)
         {
            addDispatcher(new UserEvent(UserEvent.DIE,this));
         }
      }
      
      override public function initMP(param1:int) : void
      {
         super.initMP(param1);
         this.dispatchActorMP();
      }
      
      override public function setMP(param1:int) : void
      {
         super.setMP(param1);
         this.dispatchActorMP();
      }
      
      override public function fallMP(param1:int) : void
      {
         super.fallMP(param1);
         this.dispatchActorMP();
      }
      
      protected function dispatchActorHP() : void
      {
         if(hasEventListener(UserEvent.HP_CHANGE))
         {
            dispatchEvent(new UserEvent(UserEvent.HP_CHANGE,this));
         }
      }
      
      protected function dispatchActorMP() : void
      {
         if(hasEventListener(UserEvent.MP_CHANGE))
         {
            dispatchEvent(new UserEvent(UserEvent.MP_CHANGE,this));
         }
      }
      
      public function infoChanged() : void
      {
         dispatchEvent(new UserEvent(UserEvent.SUMMONE_INFO,_info));
      }
      
      override public function destroy() : void
      {
         super.destroy();
         clearInterval(this._intervalCode);
         clearTimeout(this.setTimeOutFoeEmotionId);
         this.destroyAIwords();
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddToStage);
         removeEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveFromStage);
         removeEventListener(MouseEvent.CLICK,this.onClick);
         if(this._masterModel)
         {
            this._masterModel.removeEventListener(MoveEvent.MOVE_START,this.onMasterMoveStart);
            this._masterModel.removeEventListener(MoveEvent.MOVE_END,this.onMasterMoveEnd);
            this._masterModel.removeEventListener(MoveEvent.MOVE,this.onMasterMove);
         }
         if(this._vipPlayer)
         {
            DisplayUtil.removeForParent(this._vipPlayer);
            this._vipPlayer.destroy();
            this._vipPlayer = null;
         }
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         UserManager.dispatchEvent(new UserEvent(UserEvent.CLICK,this._summonInfo));
      }
      
      public function get summonInfo() : SummonInfo
      {
         return this._summonInfo;
      }
      
      public function fightEndFollowMaster() : void
      {
         if(MapManager.mapInfo.mapType == MapType.PVE)
         {
            this._actionMode = MODE_FOLLOW;
            this._masterModel = MainManager.actorModel;
            this._intervalCode = setInterval(this.onMasterActionAI,SUMMON_AI_TIME);
         }
      }
   }
}

