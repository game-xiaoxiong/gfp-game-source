package com.gfp.core.model
{
   import com.gfp.core.action.normal.BornAction;
   import com.gfp.core.action.normal.StandAction;
   import com.gfp.core.action.summon.FollowMoveAction;
   import com.gfp.core.action.summon.PosTimedMoveAction;
   import com.gfp.core.behavior.IBehavior;
   import com.gfp.core.buff.BuffInfo;
   import com.gfp.core.buff.movie.MagicChangeBuff;
   import com.gfp.core.buff.movie.MovieBuff;
   import com.gfp.core.config.xml.ActionXMLInfo;
   import com.gfp.core.config.xml.GloryXMLInfo;
   import com.gfp.core.config.xml.RoleXMLInfo;
   import com.gfp.core.events.MoveEvent;
   import com.gfp.core.events.UserEvent;
   import com.gfp.core.info.ActivityInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.info.UserSummonInfos;
   import com.gfp.core.info.ZhengGuInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.manager.DeffEquiptManager;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.SummonManager;
   import com.gfp.core.manager.UserInfoManager;
   import com.gfp.core.manager.UserManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.player.MagicChangePlayer;
   import com.gfp.core.player.NpcPlayer;
   import com.gfp.core.player.SpngPlayer;
   import com.gfp.core.ui.NickTextFiled;
   import com.gfp.core.utils.BornType;
   import com.gfp.core.utils.Direction;
   import com.gfp.core.utils.StringConstants;
   import com.mmc.components.HBox;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import org.taomee.utils.DisplayUtil;
   
   public class UserModel extends ActionSpriteModel
   {
      
      protected var _iconContainer:HBox = new HBox();
      
      protected var _info:UserInfo;
      
      protected var _player:IPlayer;
      
      protected var _nickText:NickTextFiled;
      
      protected var _titleTxt:TextField;
      
      protected var _nickLvShow:Boolean = true;
      
      private var _clickButton:SimpleButton;
      
      protected var _playerContainer:Sprite;
      
      protected var _overHeadSprite:MovieClip;
      
      protected var _changePlayer:IPlayer;
      
      protected var _magicChangePlayer:IPlayer;
      
      private var _roleChangeStatus:int;
      
      public var disableUserClick:Boolean;
      
      private const FOLLOW_RANGE:uint = 75;
      
      private var _ringPlayer:SpngPlayer;
      
      public var isZhengGued:Boolean = false;
      
      private var _initScaleX:Number;
      
      private var _initScaleY:Number;
      
      public function UserModel(param1:UserInfo)
      {
         this._info = param1;
         this._iconContainer.spacing = 2;
         this._iconContainer.mouseChildren = false;
         this._iconContainer.mouseEnabled = false;
         addChild(this._iconContainer);
         super();
      }
      
      public function get iconContainer() : HBox
      {
         return this._iconContainer;
      }
      
      public function get roleChangeStatus() : int
      {
         return this._roleChangeStatus;
      }
      
      override public function destroy() : void
      {
         if(this._player)
         {
            this._player.destroy();
         }
         if(this._titleTxt)
         {
            this._titleTxt.cacheAsBitmap = false;
         }
         if(this._nickText)
         {
            this._nickText.cacheAsBitmap = false;
         }
         if(this._changePlayer)
         {
            this._changePlayer.destroy();
         }
         if(this._magicChangePlayer)
         {
            this._magicChangePlayer.destroy();
         }
         this.destroyRing();
         super.destroy();
         this._info = null;
         this._titleTxt = null;
         if(this._nickText != null)
         {
            this._nickText.destroy();
         }
         this._nickText = null;
         this._player = null;
         this._clickButton = null;
      }
      
      override protected function initial() : void
      {
         super.initial();
         mouseEnabled = false;
         this._info = this.info;
         spriteID = this._info.roleType;
         pos = this._info.pos;
         this._playerContainer = new Sprite();
         this._playerContainer.mouseEnabled = false;
         addChild(this._playerContainer);
         this._player = this.getPlayer();
         this._playerContainer.addChild(this._player as DisplayObject);
         this.direction = Direction.indexToStr2(this._info.direction);
         _speed = this._info.serverSpeed;
         if(_speed == 0)
         {
            _speed = RoleXMLInfo.getSpeed(spriteID);
         }
         length = RoleXMLInfo.getLength(spriteID);
         width = RoleXMLInfo.getWidth(spriteID);
         height = RoleXMLInfo.getHeight(spriteID);
         this.createTitleTxt();
         this._nickText = new NickTextFiled();
         this._nickText.cacheAsBitmap = true;
         this._nickText.mouseEnabled = false;
         addChild(this._nickText);
         this.setNickText(this._info.nick);
         this.setNicStyle(15658734);
         this.initClickBtn();
         this.updateOverHeadSprite();
      }
      
      private function initClickBtn() : void
      {
         var _loc1_:Shape = new Shape();
         _loc1_.graphics.beginFill(0,0);
         _loc1_.graphics.drawRect(-_length / 2,-_height,_length,_height);
         _loc1_.graphics.endFill();
         this._clickButton = new SimpleButton();
         this._clickButton.hitTestState = _loc1_;
         this._clickButton.mouseEnabled = true;
         addChild(this._clickButton);
      }
      
      override protected function addEvent() : void
      {
         super.addEvent();
         this._clickButton.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      override protected function removeEvent() : void
      {
         super.removeEvent();
         if(this._clickButton != null)
         {
            this._clickButton.removeEventListener(MouseEvent.CLICK,this.onClick);
         }
      }
      
      override protected function drawLayout() : void
      {
         super.drawLayout();
         if(this._titleTxt.text == StringConstants.EMPTY)
         {
            this._nickText.y = 10;
         }
         else
         {
            this._titleTxt.y = 4;
            this._nickText.y = 20;
         }
         if(DisplayUtil.hasParent(this._titleTxt))
         {
            setChildIndex(this._titleTxt,numChildren - 1);
         }
         if(DisplayUtil.hasParent(this._nickText))
         {
            setChildIndex(this._nickText,numChildren - 1);
         }
         this._iconContainer.y = this._nickText.y - 2;
         this._iconContainer.draw();
         this._iconContainer.x = -(this._nickText.width + this._iconContainer.width) / 2;
         this._nickText.x = this._iconContainer.x + this._iconContainer.width;
      }
      
      protected function getPlayer() : IPlayer
      {
         return new NpcPlayer(this._info.roleType);
      }
      
      public function set clickEnabled(param1:Boolean) : void
      {
         this._clickButton.mouseEnabled = param1;
      }
      
      public function get clickEnabled() : Boolean
      {
         return this._clickButton.mouseEnabled;
      }
      
      public function get info() : UserInfo
      {
         return this._info;
      }
      
      public function get activityInfo() : ActivityInfo
      {
         return ActivityInfo.instance;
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
         if(param1 == Direction.RIGHT)
         {
            this.player.scaleX = 1;
         }
         else if(param1 == Direction.LEFT)
         {
            this.player.scaleX = -1;
         }
         super.direction = param1;
      }
      
      override public function updateDirection() : void
      {
         if(this.player)
         {
            if(_direction == Direction.RIGHT)
            {
               this.player.scaleX = 1;
            }
            else if(_direction == Direction.LEFT)
            {
               this.player.scaleX = -1;
            }
         }
      }
      
      override public function get player() : IPlayer
      {
         return this._roleChangeStatus == 0 ? this._player : (this._roleChangeStatus == 1 ? this._changePlayer : this._magicChangePlayer);
      }
      
      public function setNickText(param1:String, param2:Boolean = true) : void
      {
         this._info.nick = param1;
         this._nickLvShow = param2;
         this.upDateNickText();
      }
      
      public function upDateNickText() : void
      {
         this._nickText.setText(this._info,this._nickLvShow);
         this._nickText.x = -this._nickText.width / 2;
         UserManager.dispatchUser(UserEvent.NICK_CHANGE,this._info.userID,this._info);
      }
      
      public function showNick() : void
      {
         if(!DisplayUtil.hasParent(this._nickText))
         {
            addChild(this._nickText);
         }
         if(!DisplayUtil.hasParent(this._titleTxt))
         {
            addChild(this._titleTxt);
         }
         if(!DisplayUtil.hasParent(this._iconContainer))
         {
            addChild(this._iconContainer);
         }
         invalidate();
      }
      
      public function hideNick() : void
      {
         DisplayUtil.removeForParent(this._nickText,false);
         DisplayUtil.removeForParent(this._titleTxt,false);
         DisplayUtil.removeForParent(this._iconContainer,false);
      }
      
      public function setNicStyle(param1:uint, param2:int = 0) : void
      {
         this._nickText.setNicStyle(param1,param2);
      }
      
      public function changeCloths(param1:Vector.<SingleEquipInfo>) : void
      {
      }
      
      override public function initHP(param1:int) : void
      {
         super.initHP(param1);
         this.info.maxHp = param1;
         this.dispatchUserHP();
      }
      
      override public function setHP(param1:int, param2:uint = 0) : void
      {
         this._info.hp = param1;
         super.setHP(param1,param2);
         this.dispatchUserHP();
      }
      
      override public function getHP() : int
      {
         return this._info ? this._info.hp : int(super.getHP());
      }
      
      override protected function _hpfun(param1:uint) : void
      {
         super._hpfun(param1);
         this.dispatchUserHP();
         if(_hp <= 0)
         {
            UserManager.addDispatcher(new UserEvent(UserEvent.DIE,this));
         }
      }
      
      override public function initMP(param1:int) : void
      {
         super.initMP(param1);
         this.info.maxMp = param1;
         this.dispatchUserMP();
      }
      
      override public function setMP(param1:int) : void
      {
         super.setMP(param1);
         this.info.mp = param1;
         this.dispatchUserMP();
      }
      
      override public function fallMP(param1:int) : void
      {
         super.fallMP(param1);
         this.dispatchUserMP();
      }
      
      public function execBehavior(param1:IBehavior) : void
      {
         param1.execute(this);
      }
      
      public function execPosTimedMove(param1:Point, param2:uint) : void
      {
         actionManager.execute(new PosTimedMoveAction(ActionXMLInfo.getInfo(10002),param1,param2));
      }
      
      override public function set x(param1:Number) : void
      {
         super.x = param1;
      }
      
      public function execFollow(param1:UserModel) : void
      {
         if(param1.pos)
         {
            if(Point.distance(pos,param1.pos) > this.FOLLOW_RANGE && actionManager.getAction(10002) == null)
            {
               actionManager.execute(new FollowMoveAction(ActionXMLInfo.getInfo(10020),param1));
            }
         }
      }
      
      public function growChanged() : void
      {
         dispatchEvent(new UserEvent(UserEvent.GROW_CHANGE,this._info));
      }
      
      public function assetChanged() : void
      {
         dispatchEvent(new UserEvent(UserEvent.ASSET_CHANGE,this._info));
      }
      
      protected function dispatchUserHP() : void
      {
         UserManager.dispatchEvent(new UserEvent(UserEvent.HP_CHANGE,this));
         UserInfoManager.ed.dispatchEvent(new UserEvent(UserEvent.HP_CHANGE,this._info));
      }
      
      protected function dispatchUserMP() : void
      {
         UserManager.dispatchEvent(new UserEvent(UserEvent.MP_CHANGE,this));
         UserInfoManager.ed.dispatchEvent(new UserEvent(UserEvent.MP_CHANGE,this._info));
      }
      
      override protected function onAddedToStage(param1:Event) : void
      {
         super.onAddedToStage(param1);
         this.execStandAction(false);
         this.execBornAction();
      }
      
      private function onActorMoveEnd(param1:MoveEvent) : void
      {
         var _loc2_:Point = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(MapManager.mapInfo.mapType == MapType.STAND && this._info.userID != MainManager.actorInfo.userID)
         {
            _loc2_ = localToGlobal(new Point(x,y));
            _loc3_ = _loc2_.x - x;
            _loc4_ = _loc2_.y - y;
            if(_loc3_ < width || _loc4_ < height || _loc3_ > LayerManager.stageWidth || _loc4_ + 60 > LayerManager.stageHeight)
            {
               hide();
            }
            else
            {
               show();
            }
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(!this.disableUserClick)
         {
            UserManager.dispatchEvent(new UserEvent(UserEvent.CLICK,this._info));
         }
      }
      
      private function execBornAction() : void
      {
         execAction(new BornAction(false,this.info.isVip,this.info.roleType));
      }
      
      public function execHideAction() : void
      {
      }
      
      public function get isHided() : Boolean
      {
         return RoleXMLInfo.getBorn(this.info.roleType) == BornType.HIDE;
      }
      
      public function get isHideBloodBar() : Boolean
      {
         return RoleXMLInfo.getHideBloodBar(this.info.roleType);
      }
      
      public function showRing(param1:String) : void
      {
         if(this._ringPlayer == null)
         {
            this._ringPlayer = new SpngPlayer();
            this._ringPlayer.alpha = 0.9;
         }
         this._ringPlayer.setView(param1);
         addChildAt(this._ringPlayer,0);
      }
      
      public function hideRing() : void
      {
         DisplayUtil.removeForParent(this._ringPlayer);
      }
      
      public function destroyRing() : void
      {
         if(this._ringPlayer)
         {
            this._ringPlayer.destroy();
            this._ringPlayer = null;
         }
      }
      
      private function createTitleTxt() : void
      {
         this._titleTxt = new TextField();
         this._titleTxt.mouseEnabled = false;
         this._titleTxt.cacheAsBitmap = true;
         this._titleTxt.autoSize = TextFieldAutoSize.CENTER;
         if(this._info.titleID != 0)
         {
            this._titleTxt.text = GloryXMLInfo.getTitleName(this._info.titleID);
         }
         else
         {
            this._titleTxt.text = this._info.title;
         }
         this._titleTxt.x = -this._titleTxt.textWidth * 0.5;
         this._titleTxt.textColor = 10079232;
         this._titleTxt.filters = [new GlowFilter(13056,1,1.5,1.5,10)];
         addChild(this._titleTxt);
      }
      
      public function updateTitle() : void
      {
         this._titleTxt.text = this._info.title;
         this._titleTxt.x = -this._titleTxt.textWidth * 0.5;
         this.drawLayout();
      }
      
      public function updateTitleByTitleID(param1:uint) : void
      {
         this._titleTxt.text = GloryXMLInfo.getTitleName(param1);
         this._titleTxt.x = -this._titleTxt.textWidth * 0.5;
         this.drawLayout();
      }
      
      public function updateOverHeadSprite() : void
      {
      }
      
      public function changeOverHeadSprite(param1:uint = 0) : void
      {
         if(Boolean(this._overHeadSprite) && param1 != 0)
         {
            this._overHeadSprite.gotoAndStop(param1);
         }
      }
      
      public function showOverHeadSprite() : void
      {
         if(this._overHeadSprite)
         {
            this._overHeadSprite.visible = true;
         }
      }
      
      public function hideOverHeadSprite() : void
      {
         if(this._overHeadSprite)
         {
            this._overHeadSprite.visible = false;
         }
      }
      
      public function get isShowOverHeadSprite() : Boolean
      {
         if(this._overHeadSprite)
         {
            return this._overHeadSprite.visible;
         }
         return false;
      }
      
      public function destroyOverHeadSprite() : void
      {
         if(this._overHeadSprite)
         {
            this._overHeadSprite.stop();
            DisplayUtil.removeForParent(this._overHeadSprite);
            this._overHeadSprite = null;
         }
      }
      
      override public function execStandAction(param1:Boolean = true) : void
      {
         execAction(new StandAction(this.info.isVip,param1,this.info.roleType));
      }
      
      public function magicChange(param1:int, param2:int = 0, param3:int = 0, param4:int = 0, param5:Boolean = false) : void
      {
         this.info.magicID = param1;
         this.info.magicClothID = param2;
         this.info.magicWeaponID = param3;
         this.info.magicJewelryID = param4;
         if(param1 == 0)
         {
            this.resetRoleView();
            return;
         }
         spriteID = param1;
         _actionManager.clear();
         var _loc6_:IPlayer = this.player;
         _loc6_.stop();
         DisplayUtil.removeForParent(_loc6_ as DisplayObject,false);
         if(this._changePlayer)
         {
            DisplayUtil.removeForParent(this._changePlayer as DisplayObject);
            this._changePlayer.destroy();
            this._changePlayer = null;
         }
         if(this._magicChangePlayer)
         {
            DisplayUtil.removeForParent(this._magicChangePlayer as DisplayObject);
            this._magicChangePlayer.destroy();
            this._magicChangePlayer = null;
         }
         this._magicChangePlayer = this.getMagicChangePlayer(param1);
         if(_direction == Direction.RIGHT)
         {
            this._magicChangePlayer.scaleX = 1;
         }
         else if(_direction == Direction.LEFT)
         {
            this._magicChangePlayer.scaleX = -1;
         }
         this._magicChangePlayer.x = _loc6_.x;
         this._magicChangePlayer.y = _loc6_.y;
         this._playerContainer.addChild(this._magicChangePlayer as DisplayObject);
         (this._magicChangePlayer as MagicChangePlayer).setEquips(param2,param3);
         this._roleChangeStatus = 2;
         if(param5)
         {
            execBuff(new MagicChangeBuff(param1));
         }
         this.execStandAction(false);
         UserManager.addDispatcher(new UserEvent(UserEvent.ROLE_VIEW_CHANGE,this));
         height = RoleXMLInfo.getHeight(param1);
         invalidate();
         resetBloodBarH();
      }
      
      public function changeRoleView(param1:uint) : void
      {
         var _loc3_:UserSummonInfos = null;
         var _loc2_:int = int(this.info.monsterID);
         this.info.monsterID = param1;
         if(_loc2_ == 10403 || param1 == 10403)
         {
            _loc3_ = SummonManager.getUserSummonInfo(this.info.userID);
            if(_loc2_ == 10403)
            {
               if(_loc3_ != null && !DeffEquiptManager.isHideAllPlayer)
               {
                  _loc3_.setFollowInfo(true);
                  SummonManager.updateSummonView(this.info.userID);
               }
            }
            else if(_loc3_ != null && !DeffEquiptManager.isHideAllPlayer)
            {
               _loc3_.setFollowInfo(false);
               SummonManager.updateSummonView(this.info.userID);
            }
         }
         if(param1 == 0)
         {
            this.resetRoleView();
            return;
         }
         if(ZhengGuInfo.monster_Map.indexOf(param1) != -1)
         {
            this.isZhengGued = true;
         }
         height = RoleXMLInfo.getHeight(param1);
         invalidate();
         this._roleChangeStatus = 1;
         _actionManager.clear();
         this._player.stop();
         DisplayUtil.removeForParent(this._player as DisplayObject,false);
         if(this._changePlayer)
         {
            DisplayUtil.removeForParent(this._changePlayer as DisplayObject);
            this._changePlayer.destroy();
         }
         this._changePlayer = this.getChangePlayer(param1);
         if(_direction == Direction.RIGHT)
         {
            this._changePlayer.scaleX = 1;
         }
         else if(_direction == Direction.LEFT)
         {
            this._changePlayer.scaleX = -1;
         }
         this._changePlayer.x = this._player.x;
         this._changePlayer.y = this._player.y;
         this._playerContainer.addChild(this._changePlayer as DisplayObject);
         this.execStandAction(false);
         dispatchEvent(new UserEvent(UserEvent.ROLE_VIEW_CHANGE,this._info));
         UserManager.addDispatcher(new UserEvent(UserEvent.ROLE_VIEW_CHANGE,this));
      }
      
      public function resetRoleView() : void
      {
         var _loc1_:IPlayer = this.player;
         if(_loc1_ != this._player)
         {
            spriteID = this._info.roleType;
            this.playChangeViewBuff();
            this._roleChangeStatus = 0;
            _actionManager.clear();
            this._player.scaleX = _loc1_.scaleX;
            DisplayUtil.removeForParent(_loc1_ as DisplayObject);
            _loc1_.destroy();
            this._playerContainer.addChild(this._player as DisplayObject);
            if(this.info.userID != MainManager.actorID)
            {
               this.execStandAction(false);
            }
            else
            {
               this.execStandAction();
            }
            dispatchEvent(new UserEvent(UserEvent.ROLE_VIEW_CHANGE_OVER,this._info));
            UserManager.addDispatcher(new UserEvent(UserEvent.ROLE_VIEW_CHANGE_OVER,this));
            this._changePlayer = null;
            this._magicChangePlayer = null;
            height = RoleXMLInfo.getHeight(spriteID);
            invalidate();
            resetBloodBarH();
         }
      }
      
      private function playChangeViewBuff() : void
      {
         var _loc1_:BuffInfo = new BuffInfo();
         _loc1_.id = 9006;
         _loc1_.duration = 1200;
         _loc1_.layer = 999;
         execBuff(new MovieBuff(_loc1_,false));
      }
      
      protected function getChangePlayer(param1:uint) : IPlayer
      {
         return new NpcPlayer(param1);
      }
      
      protected function getMagicChangePlayer(param1:uint) : IPlayer
      {
         return new MagicChangePlayer(this.info,this);
      }
      
      public function checkViewVisible() : void
      {
      }
      
      public function set playerRotation(param1:Number) : void
      {
         this._playerContainer.rotation = param1;
      }
      
      public function get playerRotation() : Number
      {
         return this._playerContainer.rotation;
      }
      
      public function changeScale(param1:Number) : void
      {
         this._initScaleX = this.scaleX;
         this._initScaleY = this.scaleY;
         this.scaleX = this._initScaleX * param1;
         this.scaleY = this._initScaleY * param1;
      }
      
      public function recoverScale() : void
      {
         this.scaleX = this._initScaleX;
         this.scaleY = this._initScaleY;
      }
      
      public function refreshRole() : void
      {
         height = RoleXMLInfo.getHeight(this._info.roleType);
         invalidate();
         this._roleChangeStatus = 0;
         _actionManager.clear();
         this._player.stop();
         DisplayUtil.removeForParent(this._player as DisplayObject,false);
         var _loc1_:Number = Number(this._player.x);
         var _loc2_:Number = Number(this._player.y);
         this._player.destroy();
         this._player = null;
         this._player = this.getPlayer();
         this._player.x = _loc1_;
         this._player.y = _loc2_;
         if(_direction == Direction.RIGHT)
         {
            this._player.scaleX = 1;
         }
         else if(_direction == Direction.LEFT)
         {
            this._player.scaleX = -1;
         }
         this.changeCloths(this._info.clothes);
         this._playerContainer.addChild(this._player as DisplayObject);
         this.execStandAction(false);
         dispatchEvent(new UserEvent(UserEvent.ROLE_VIEW_CHANGE,this._info));
         UserManager.addDispatcher(new UserEvent(UserEvent.ROLE_VIEW_CHANGE,this));
      }
   }
}

