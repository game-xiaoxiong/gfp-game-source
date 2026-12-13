package com.gfp.core.model
{
   import com.gfp.core.Constant;
   import com.gfp.core.behavior.ChangeRoleBehavior;
   import com.gfp.core.config.xml.GloryXMLInfo;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.config.xml.PlayerOrgeXMLInfo;
   import com.gfp.core.config.xml.RoleXMLInfo;
   import com.gfp.core.events.UserEvent;
   import com.gfp.core.info.TitleXmlInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.manager.Bridge;
   import com.gfp.core.manager.CustomEventMananger;
   import com.gfp.core.manager.DeffEquiptManager;
   import com.gfp.core.manager.SummonManager;
   import com.gfp.core.manager.UserManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.player.FashionPlayer;
   import com.gfp.core.player.GloryPlayer;
   import com.gfp.core.player.MultiEquipPlayer;
   import com.gfp.core.player.NpcPlayer;
   import com.gfp.core.player.PlayerType;
   import com.gfp.core.player.TurnBackPlayer;
   import com.gfp.core.ui.FamousPeopleIcon;
   import com.gfp.core.ui.InvertVBox;
   import com.gfp.core.ui.KillIcon;
   import com.gfp.core.ui.PvpSideIcon;
   import com.gfp.core.ui.Tuan100Icon;
   import com.gfp.core.ui.Vip2016Icon;
   import com.gfp.core.ui.VipIcon;
   import com.gfp.core.utils.EquipPart;
   import com.gfp.core.utils.SpriteType;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import org.taomee.utils.DisplayUtil;
   
   public class PeopleModel extends UserModel
   {
      
      private var _vipIcon:VipIcon;
      
      private var _bDestroyed:Boolean = false;
      
      private var _fightSummonModel:SummonModel;
      
      private var _vipIconVisible:Boolean = true;
      
      private var _sideIcon:PvpSideIcon;
      
      private var _headContainer:InvertVBox = new InvertVBox();
      
      private var _killIcon:KillIcon;
      
      private var _famousIcon:FamousPeopleIcon;
      
      private var _tuan100Icon:Tuan100Icon;
      
      private var _gloryPlayer:GloryPlayer;
      
      private var _fightTeamItem:FightTeamItem;
      
      public function PeopleModel(param1:UserInfo)
      {
         this._headContainer.spacing = 2;
         this._headContainer.mouseEnabled = false;
         addChild(this._headContainer);
         super(param1);
         _spriteType = SpriteType.PEOPLE;
         if(PlayerOrgeXMLInfo.isPlayerOrge(RoleXMLInfo.getResID(param1.roleType)))
         {
            _spriteType = SpriteType.OGRE;
         }
      }
      
      public function get vipIconVisible() : Boolean
      {
         return this._vipIconVisible;
      }
      
      public function set vipIconVisible(param1:Boolean) : void
      {
         if(param1 != this._vipIconVisible)
         {
            this._vipIconVisible = param1;
            invalidate();
         }
      }
      
      public function get vipIcon() : VipIcon
      {
         return this._vipIcon;
      }
      
      override protected function initial() : void
      {
         super.initial();
         if(DeffEquiptManager.isDisplayDeffEquipt)
         {
            this.displayDeffEquipt();
         }
         else
         {
            this.setEquiptList(_info.fashionClothes);
         }
         this._fightTeamItem = new FightTeamItem(_info);
         addChild(this._fightTeamItem);
         this._fightTeamItem.y = _nickText.y + 30;
         addEventListener(Event.ADDED_TO_STAGE,this.onAddToStage);
      }
      
      protected function onAddToStage(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddToStage);
         addEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveFromStage);
         UserManager.dispatchEvent(new UserEvent(UserEvent.ADD_TO_STAGE,this));
         this.updateSummonView();
         this.updateOverHeadSprite();
         if(_info.magicID != 0)
         {
            magicChange(_info.magicID,_info.magicClothID,_info.magicWeaponID,_info.magicJewelryID,false);
         }
         else if(_info.monsterID != 0)
         {
            if(MapManager.isFightMap)
            {
               if(RoleXMLInfo.getStageEnable(_info.monsterID))
               {
                  changeRoleView(_info.monsterID);
               }
            }
            else
            {
               changeRoleView(_info.monsterID);
            }
         }
         if(info.titleID != 0)
         {
            this.updateTitleByTitleID(info.titleID);
         }
         this.changeRide();
         this.changeHeroSoul();
         this.updateSideIcon();
         this.updateKillIcon();
         this.updateTuan100Icon();
         this.updateFamouseIcon();
         this.updateCountryIcon();
         invalidate();
      }
      
      public function updateIconContainer() : void
      {
         this.updateTuan100Icon();
         invalidate();
      }
      
      private function updateTuan100Icon() : void
      {
      }
      
      protected function onRemoveFromStage(param1:Event) : void
      {
         addEventListener(Event.ADDED_TO_STAGE,this.onAddToStage);
         removeEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveFromStage);
         UserManager.dispatchEvent(new UserEvent(UserEvent.REMOVE_FROM_STAGE,this));
      }
      
      public function updateSummonView() : void
      {
         SummonManager.updateSummonView(_info.userID);
      }
      
      override protected function addEvent() : void
      {
         super.addEvent();
         info.addEventListener(UserEvent.USER_SIDE_CHANGED,this.onUserSideChanged);
         info.addEventListener(UserEvent.USER_KILL_POINT_CHANGED,this.onKillPointChanged);
         info.addEventListener(UserEvent.USER_TUAN100_CHANGED,this.onTuan100Changed);
         info.addEventListener(UserEvent.USER_FAMOUSE_PEOPLE_CHANGED,this.onFamousChanged);
         info.addEventListener(UserEvent.USER_COUNTRY_CHANGED,this.onCountryChanged);
         info.addEventListener(UserEvent.FIGHT_TEAM_INFO_CHANGE,this.onTeamFightIdChanged);
         CustomEventMananger.addEventLisnter(CustomEventMananger.SELF_TEAM_FIGHT_IMAGE_CHANGED,this.onTeamFightIconChanged);
      }
      
      override protected function removeEvent() : void
      {
         super.removeEvent();
         info.removeEventListener(UserEvent.USER_SIDE_CHANGED,this.onUserSideChanged);
         info.removeEventListener(UserEvent.USER_KILL_POINT_CHANGED,this.onKillPointChanged);
         info.removeEventListener(UserEvent.USER_TUAN100_CHANGED,this.onTuan100Changed);
         info.removeEventListener(UserEvent.USER_FAMOUSE_PEOPLE_CHANGED,this.onFamousChanged);
         info.removeEventListener(UserEvent.USER_COUNTRY_CHANGED,this.onCountryChanged);
         info.removeEventListener(UserEvent.FIGHT_TEAM_INFO_CHANGE,this.onTeamFightIdChanged);
         CustomEventMananger.removeEventLisnter(CustomEventMananger.SELF_TEAM_FIGHT_IMAGE_CHANGED,this.onTeamFightIconChanged);
      }
      
      private function onTeamFightIconChanged(param1:Event) : void
      {
         if(this._fightTeamItem)
         {
            this._fightTeamItem.updateIcon();
            invalidate();
         }
      }
      
      private function onTeamFightIdChanged(param1:UserEvent) : void
      {
         if(this._fightTeamItem)
         {
            this._fightTeamItem.update(info);
            invalidate();
         }
      }
      
      private function onCountryChanged(param1:UserEvent) : void
      {
         this.updateCountryIcon();
         invalidate();
      }
      
      private function onTuan100Changed(param1:UserEvent) : void
      {
         this.updateTuan100Icon();
         invalidate();
      }
      
      private function onKillPointChanged(param1:UserEvent) : void
      {
         this.updateKillIcon();
         invalidate();
      }
      
      private function onFamousChanged(param1:UserEvent) : void
      {
         this.updateFamouseIcon();
         invalidate();
      }
      
      private function updateKillIcon() : void
      {
         if(!this._killIcon)
         {
            this._killIcon = new KillIcon(info.userID);
            addChild(this._killIcon);
         }
         this._killIcon.killPoint = info.killPoint;
      }
      
      private function updateFamouseIcon() : void
      {
         if(!this._famousIcon)
         {
            this._famousIcon = new FamousPeopleIcon(info.isFamousPeople);
            addChild(this._famousIcon);
         }
         this._famousIcon.isFamousPeople = info.isFamousPeople;
      }
      
      private function onUserSideChanged(param1:UserEvent) : void
      {
         this.updateSideIcon();
         this.upDateNickText();
      }
      
      private function updateSideIcon() : void
      {
         if(!this._sideIcon)
         {
            this._sideIcon = new PvpSideIcon(info.side);
            _iconContainer.addChildAt(this._sideIcon,0);
         }
         this._sideIcon.side = info.side;
      }
      
      private function updateCountryIcon() : void
      {
      }
      
      override public function upDateNickText() : void
      {
         _nickText.setText(_info,_nickLvShow);
         UserManager.dispatchUser(UserEvent.NICK_CHANGE,_info.userID,_info);
         invalidate();
      }
      
      override public function setNicStyle(param1:uint, param2:int = 0) : void
      {
         _nickText.setNicStyle(param1,param2);
      }
      
      override public function updateOverHeadSprite() : void
      {
         if(_overHeadSprite)
         {
            DisplayUtil.removeForParent(_overHeadSprite);
            _overHeadSprite = null;
         }
         if(_info.overHeadState != 1)
         {
            if(_info.overHeadState == 2)
            {
            }
         }
         if(_overHeadSprite)
         {
            _overHeadSprite.mouseChildren = false;
            _overHeadSprite.mouseChildren = false;
            _overHeadSprite.y = -150;
            addChild(_overHeadSprite);
         }
      }
      
      override protected function drawLayout() : void
      {
         super.drawLayout();
         if(info)
         {
            if(_info.isVip)
            {
               if(!this._vipIcon)
               {
                  this._vipIcon = new Vip2016Icon(_info,false);
                  this._vipIcon.scaleX = 0.55;
                  this._vipIcon.scaleY = 0.55;
                  _iconContainer.addChild(this._vipIcon);
               }
               this._vipIcon.setVisible(this._vipIconVisible);
            }
         }
         this._fightTeamItem.y = _nickText.y + 23;
         this.updaetHeadContainer();
         _nickText.x = _iconContainer.x + this.vipIconWidth;
      }
      
      public function get vipIconWidth() : int
      {
         if(this._vipIcon == null || this._vipIcon.visible == false)
         {
            return _iconContainer.width;
         }
         return _iconContainer.width - this._vipIcon.width + 20;
      }
      
      public function addHeadContainerChild(param1:DisplayObject) : void
      {
         this._headContainer.addChild(param1);
      }
      
      public function get headContainer() : DisplayObjectContainer
      {
         return this._headContainer;
      }
      
      public function removeHeadContainerChild(param1:DisplayObject) : void
      {
         if(this._headContainer.contains(param1))
         {
            this._headContainer.removeChild(param1);
         }
      }
      
      private function updaetHeadContainer() : void
      {
         addChild(this._headContainer);
         var _loc1_:int = info.ridedID > 0 ? RoleXMLInfo.getLength(ItemXMLInfo.getRideID(info.ridedID)) : 0;
         this._headContainer.y = -height - 25 - Math.max(0,_loc1_);
         if(this._killIcon)
         {
            this._headContainer.addChild(this._killIcon);
            this._killIcon.x = -this._killIcon.width / 2;
         }
         if(this._famousIcon)
         {
            this._headContainer.addChild(this._famousIcon);
            this._famousIcon.x = -this._famousIcon.width / 2;
         }
         if(this._gloryPlayer)
         {
            this._headContainer.addChild(this._gloryPlayer);
         }
      }
      
      public function setSummonVisible(param1:Boolean) : void
      {
         if(this.summonModel)
         {
            this.summonModel.visible = param1;
         }
      }
      
      public function getSummonVisible() : Boolean
      {
         if(this.summonModel)
         {
            return this.summonModel.visible;
         }
         return false;
      }
      
      override public function destroy() : void
      {
         if(!this._bDestroyed)
         {
            this._bDestroyed = true;
            SummonManager.removePeople(_info.userID);
            super.destroy();
            removeEventListener(Event.ADDED_TO_STAGE,this.onAddToStage);
            removeEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveFromStage);
         }
         if(this._sideIcon)
         {
            this._sideIcon.destory();
         }
         this.destoryGloryPlayer();
         if(this._vipIcon)
         {
            this._vipIcon.destroy();
         }
         this._vipIcon = null;
      }
      
      override public function changeCloths(param1:Vector.<SingleEquipInfo>) : void
      {
         var _loc2_:SingleEquipInfo = null;
         _info.clothes.fixed = false;
         _info.fashionClothes.fixed = false;
         _info.clothes.length = 0;
         _info.fashionClothes.length = 0;
         for each(_loc2_ in param1)
         {
            if(ItemXMLInfo.getEquipPart(_loc2_.itemID) < 21)
            {
               _info.clothes.push(_loc2_);
            }
            else
            {
               _info.fashionClothes.push(_loc2_);
            }
         }
         _info.clothes.fixed = true;
         _info.fashionClothes.fixed = true;
         if(_player is MultiEquipPlayer)
         {
            this.setEquiptList(_info.fashionClothes);
         }
         _info.equipAddition.updateInfo(param1);
      }
      
      override protected function getPlayer() : IPlayer
      {
         switch(_info.equipPlayerType)
         {
            case PlayerType.DIVIDED_EQUIP_TYPE:
               return new FashionPlayer(_info,this);
            case PlayerType.TWO_EQUIP_TYPE:
               return new TurnBackPlayer(_info,this);
            default:
               return null;
         }
      }
      
      public function get summonModel() : SummonModel
      {
         return SummonManager.getUserSummonModel(_info.userID);
      }
      
      public function set fightSummonModel(param1:SummonModel) : void
      {
         this._fightSummonModel = param1;
      }
      
      public function get fightSummonModel() : SummonModel
      {
         return this._fightSummonModel;
      }
      
      public function displayDeffEquipt() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:Vector.<SingleEquipInfo> = null;
         if(_player is MultiEquipPlayer)
         {
            _loc1_ = RoleXMLInfo.getResID(info.roleType);
            if(SpriteModel.getSpriteType(_loc1_) == SpriteType.PLAYER_OGRE)
            {
               _loc1_ = PlayerOrgeXMLInfo.getPlayerType(_loc1_);
            }
            _loc2_ = EquipPart.getUserDeffEquiptInfo(_loc1_,info.defEquipType);
            this.setEquiptList(_loc2_);
         }
      }
      
      public function displayReallyEquipt() : void
      {
         if(_player is MultiEquipPlayer)
         {
            this.setEquiptList(_info.fashionClothes);
         }
      }
      
      public function setChangeEquip(param1:Vector.<SingleEquipInfo>) : void
      {
         if(_player is MultiEquipPlayer)
         {
            this.setEquiptList(param1);
         }
      }
      
      private function setEquiptList(param1:Vector.<SingleEquipInfo>) : void
      {
         var _loc2_:Boolean = _info.isAdvanced;
         MultiEquipPlayer(_player).setEquipList(param1,_loc2_);
      }
      
      public function changeRole() : void
      {
         if(info.changeClothID != 0)
         {
            execBehavior(new ChangeRoleBehavior(info.changeClothID,false));
         }
      }
      
      public function changeRide() : void
      {
         var _loc2_:uint = 0;
         actionManager.clear();
         var _loc1_:uint = uint(MapManager.currentMap.info.mapType);
         if(info.ridedID == 0 || _loc1_ == MapType.PVE || _loc1_ == MapType.PVP || _loc1_ == MapType.PVAI || _loc1_ == MapType.WATCH)
         {
            MultiEquipPlayer(_player).removeRide();
            execStandAction(false);
         }
         else
         {
            resetRoleView();
            _loc2_ = ItemXMLInfo.getRideID(info.ridedID);
            MultiEquipPlayer(_player).addRide(_loc2_);
            execStandAction(false);
            this.checkRidePro(_loc2_);
         }
         this.updaetHeadContainer();
      }
      
      public function changeHeroSoul() : void
      {
         var _loc1_:uint = uint(MapManager.currentMap.info.mapType);
         if(info.heroSoulType == 0 || _loc1_ == MapType.PVE || _loc1_ == MapType.PVP || _loc1_ == MapType.PVAI || _loc1_ == MapType.WATCH)
         {
            MultiEquipPlayer(_player).removeSoul();
         }
         else
         {
            MultiEquipPlayer(_player).addHeroSoul(info.heroSoulType);
         }
      }
      
      protected function checkRidePro(param1:int) : void
      {
      }
      
      override protected function getChangePlayer(param1:uint) : IPlayer
      {
         var _loc2_:UserInfo = null;
         var _loc3_:FashionPlayer = null;
         if(Bridge.TransfigurationXMLInfo != null && Bridge.TransfigurationXMLInfo.getResID(param1) != 0)
         {
            param1 = uint(Bridge.TransfigurationXMLInfo.getResID(param1));
         }
         if(param1 <= Constant.MAX_ROLE_TYPE)
         {
            _loc2_ = new UserInfo();
            _loc2_.roleType = param1;
            _loc2_.isSuperAdvc = true;
            _loc3_ = new FashionPlayer(_loc2_,this);
            _loc3_.setEquipList(new Vector.<SingleEquipInfo>());
            return _loc3_;
         }
         return new NpcPlayer(param1);
      }
      
      public function showGloryEffect(param1:String) : void
      {
         this.destoryGloryPlayer();
         if(this._gloryPlayer == null)
         {
            this._gloryPlayer = new GloryPlayer();
            this._gloryPlayer.repeatCount = 0;
            this._gloryPlayer.effectId = param1;
            this._gloryPlayer.play();
            this._gloryPlayer.y = -height;
         }
         addChild(this._gloryPlayer);
      }
      
      override public function updateTitle() : void
      {
         super.updateTitle();
         this.destoryGloryPlayer();
      }
      
      private function destoryGloryPlayer() : void
      {
         if(this._gloryPlayer)
         {
            DisplayUtil.removeForParent(this._gloryPlayer);
            this._gloryPlayer.destory();
            this._gloryPlayer = null;
         }
      }
      
      override public function updateTitleByTitleID(param1:uint) : void
      {
         var _loc2_:TitleXmlInfo = GloryXMLInfo.getTitleDetail(param1);
         if(_loc2_)
         {
            if(_loc2_.effectId)
            {
               _titleTxt.text = "";
               this.showGloryEffect(_loc2_.effectId.toString());
               this.drawLayout();
            }
            else
            {
               this.destoryGloryPlayer();
               super.updateTitleByTitleID(param1);
            }
         }
         else
         {
            _titleTxt.text = "";
            super.updateTitleByTitleID(param1);
         }
      }
   }
}

import com.gfp.core.info.UserInfo;
import com.gfp.core.ui.FightTeamIcon;
import flash.display.Sprite;
import flash.filters.GlowFilter;
import flash.text.TextField;
import org.taomee.utils.DisplayUtil;

class FightTeamItem extends Sprite
{
   
   private static const TEAM_NAME_FILTER:GlowFilter = new GlowFilter(6502,1,2,2,7);
   
   private static const JOB_NAME_FILTER:GlowFilter = new GlowFilter(11278350,1,2,2,7);
   
   private var _teamNameLabel:TextField;
   
   private var _jobNameLabel:TextField;
   
   private var _userInfo:UserInfo;
   
   private var _teamIcon:FightTeamIcon;
   
   private var _hasIcon:Boolean = false;
   
   public function FightTeamItem(param1:UserInfo)
   {
      super();
      this._teamIcon = new FightTeamIcon(this.loadResultHandle);
      addChildAt(this._teamIcon,0);
      mouseChildren = false;
      this._teamNameLabel = new TextField();
      this._teamNameLabel.textColor = 4192767;
      this._teamNameLabel.width = 200;
      this._teamNameLabel.height = 23;
      addChild(this._teamNameLabel);
      this._teamNameLabel.filters = [TEAM_NAME_FILTER];
      this._jobNameLabel = new TextField();
      this._jobNameLabel.textColor = 16776960;
      this._jobNameLabel.width = 200;
      this._jobNameLabel.height = 23;
      addChild(this._jobNameLabel);
      this._jobNameLabel.filters = [JOB_NAME_FILTER];
      this.update(param1);
   }
   
   public function update(param1:UserInfo) : void
   {
      if(param1.fightTeamId > 0)
      {
         this._teamNameLabel.text = "【" + param1.fightTeamName + "】";
         this._jobNameLabel.text = param1.fightTeamJobName || "";
      }
      else
      {
         this._teamNameLabel.text = "";
         this._jobNameLabel.text = "";
      }
      this._teamNameLabel.width = this._teamNameLabel.textWidth + 5;
      this._jobNameLabel.width = this._jobNameLabel.textWidth + 5;
      this.layoutSelf();
      this._userInfo = param1;
      this._teamIcon.id = param1.fightTeamId;
   }
   
   public function updateIcon() : void
   {
      this._teamIcon.updateIcon();
   }
   
   private function loadResultHandle(param1:Boolean) : void
   {
      this._hasIcon = param1;
      this.layoutSelf();
   }
   
   private function layoutSelf() : void
   {
      this._teamNameLabel.x = this._hasIcon ? 30 : 0;
      this._jobNameLabel.x = this._teamNameLabel.x + this._teamNameLabel.width;
      this.x = this.width * -0.5;
   }
   
   public function destroy() : void
   {
      this._teamIcon.clearIcon();
      DisplayUtil.removeAllChild(this);
   }
}
