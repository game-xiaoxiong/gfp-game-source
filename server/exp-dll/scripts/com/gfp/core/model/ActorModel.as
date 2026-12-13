package com.gfp.core.model
{
   import com.gfp.core.action.ActionManager;
   import com.gfp.core.action.ActorActionManager;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.events.MapEvent;
   import com.gfp.core.events.UserEvent;
   import com.gfp.core.info.KeyInfo;
   import com.gfp.core.info.SkillStateInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.RideManager;
   import com.gfp.core.manager.SightManager;
   import com.gfp.core.manager.UserInfoManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.player.NpcPlayer;
   import com.gfp.core.ui.SkillStateIcon;
   import com.gfp.core.xmlconfig.SkillStateXMLInfo;
   import flash.display.Bitmap;
   import flash.events.Event;
   import org.taomee.utils.DisplayUtil;
   
   public class ActorModel extends PeopleModel
   {
      
      private var _selectJuan:Bitmap;
      
      private var _defSelectJuanY:Number;
      
      private var _battleSoulModel:NpcPlayer;
      
      private var _skillStateIcon:SkillStateIcon;
      
      public function ActorModel(param1:UserInfo)
      {
         super(param1);
      }
      
      override protected function initial() : void
      {
         super.initial();
         this._selectJuan = new Bitmap(new UI_ActorRing());
         this._selectJuan.scaleX = this._selectJuan.scaleY = 0.25;
         this._selectJuan.x = -this._selectJuan.width / 2;
         this._selectJuan.y = -this._selectJuan.height / 2;
         addChildAt(this._selectJuan,0);
         this._defSelectJuanY = this._selectJuan.y;
         MainManager.actorSpeed = _speed;
      }
      
      override protected function onAddToStage(param1:Event) : void
      {
         super.onAddToStage(param1);
         if(MapManager.mapInfo.mapType == MapType.STAND)
         {
            SightManager.refreshActorOver();
         }
      }
      
      override protected function addEvent() : void
      {
         super.addEvent();
         MapManager.addEventListener(MapEvent.MAP_SWITCH_COMPLETE,this.onMapSwitchComplete);
      }
      
      override protected function checkRidePro(param1:int) : void
      {
         super.checkRidePro(param1);
         if(MainManager.actorModel == this)
         {
            RideManager.isOnRide = param1 != 0;
         }
      }
      
      override public function changeCloths(param1:Vector.<SingleEquipInfo>) : void
      {
         super.changeCloths(param1);
         this.dispatchClothChangeEvent();
      }
      
      override public function set h(param1:Number) : void
      {
         if(super.h != param1)
         {
            super.h = param1;
            this._selectJuan.y = this._defSelectJuanY;
            this._selectJuan.y += h;
         }
      }
      
      override protected function getActionManager() : ActionManager
      {
         return new ActorActionManager(this);
      }
      
      override public function initHP(param1:int) : void
      {
         super.initHP(param1);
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
         info.hp = _hp;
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
         info.mp = param1;
         this.dispatchActorMP();
      }
      
      protected function dispatchActorHP() : void
      {
         if(hasEventListener(UserEvent.HP_CHANGE))
         {
            dispatchEvent(new UserEvent(UserEvent.HP_CHANGE,this));
         }
         UserInfoManager.ed.dispatchEvent(new UserEvent(UserEvent.HP_CHANGE,_info));
      }
      
      protected function dispatchActorMP() : void
      {
         if(hasEventListener(UserEvent.MP_CHANGE))
         {
            dispatchEvent(new UserEvent(UserEvent.MP_CHANGE,this));
         }
         UserInfoManager.ed.dispatchEvent(new UserEvent(UserEvent.MP_CHANGE,_info));
      }
      
      protected function dispatchClothChangeEvent() : void
      {
         if(hasEventListener(UserEvent.CLOTH_CHANGE))
         {
            addDispatcher(new UserEvent(UserEvent.CLOTH_CHANGE,this));
         }
      }
      
      override public function set x(param1:Number) : void
      {
         super.x = param1;
      }
      
      public function showBattleSoulModel() : void
      {
         var _loc1_:UserInfo = null;
         this.hideBattleSoulModel();
         if(info.heroSoulType)
         {
            _loc1_ = new UserInfo();
            _loc1_.roleType = info.heroSoulType;
            this._battleSoulModel = new NpcPlayer(info.heroSoulType);
            this._battleSoulModel.player.setRes(ClientConfig.getHeroSoulBattle(info.heroSoulType));
            addChild(this._battleSoulModel);
            this._battleSoulModel.y = -height;
         }
      }
      
      public function hideBattleSoulModel() : void
      {
         if(this._battleSoulModel)
         {
            this._battleSoulModel.destroy();
            this._battleSoulModel = null;
         }
      }
      
      private function onMapSwitchComplete(param1:MapEvent) : void
      {
         var _loc2_:uint = uint(MapManager.currentMap.info.mapType);
         if(_loc2_ != MapType.PVE && _loc2_ != MapType.PVP)
         {
            this.destroySkillStateIcon();
         }
         else
         {
            this.updateSkillStateIcon();
         }
      }
      
      public function updateSkillStateIcon() : void
      {
         var _loc1_:KeyInfo = null;
         var _loc2_:SkillStateInfo = null;
         var _loc3_:Vector.<SkillStateInfo> = null;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc6_:SkillStateInfo = null;
         this.destroySkillStateIcon();
         for each(_loc1_ in MainManager.actorInfo.skills)
         {
            _loc2_ = SkillStateXMLInfo.getInfo(_loc1_.dataID);
            if(Boolean(_loc2_) && _loc2_.needStateIcon > 0)
            {
               this._skillStateIcon = new SkillStateIcon(_loc2_);
               break;
            }
         }
         if(this._skillStateIcon == null)
         {
            _loc3_ = SkillStateXMLInfo.getFuncInfos();
            _loc4_ = (MainManager.actorInfo.secondTurnBackType > 0 ? (MainManager.actorInfo.secondTurnBackType + 1) * 10 : (MainManager.actorInfo.isTurnBack ? 10 : 0)) + MainManager.roleType;
            _loc5_ = _loc4_ >= 10 ? _loc4_.toString() : "0" + _loc4_;
            for each(_loc6_ in _loc3_)
            {
               if(_loc6_.roleTypes == "" || _loc6_.roleTypes.indexOf(_loc5_) != -1)
               {
                  this._skillStateIcon = new SkillStateIcon(_loc6_);
                  break;
               }
            }
         }
         if(this._skillStateIcon)
         {
            addChild(this._skillStateIcon);
            this._skillStateIcon.y = 90;
         }
      }
      
      private function destroySkillStateIcon() : void
      {
         if(this._skillStateIcon)
         {
            DisplayUtil.removeForParent(this._skillStateIcon);
            this._skillStateIcon.destroy();
            this._skillStateIcon = null;
         }
      }
      
      override public function destroy() : void
      {
         this.hideBattleSoulModel();
         super.destroy();
      }
   }
}

