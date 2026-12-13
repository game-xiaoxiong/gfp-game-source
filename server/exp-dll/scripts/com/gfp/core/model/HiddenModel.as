package com.gfp.core.model
{
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.action.normal.OpenAndAnimatAction;
   import com.gfp.core.action.normal.OpenAndStopAction;
   import com.gfp.core.config.xml.ActionXMLInfo;
   import com.gfp.core.config.xml.RoleXMLInfo;
   import com.gfp.core.controller.KeyController;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.manager.TeamFight3v3CityManager;
   import com.gfp.core.manager.UIManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.utils.HiddenState;
   import com.gfp.core.utils.SpriteType;
   import flash.events.Event;
   
   public class HiddenModel extends UserModel
   {
      
      private var _state:uint;
      
      public var ableFlag:Boolean = true;
      
      public function HiddenModel(param1:UserInfo, param2:uint)
      {
         super(param1);
         _spriteType = param2;
      }
      
      override protected function initial() : void
      {
         super.initial();
         _nickLvShow = false;
         upDateNickText();
         addEventListener(Event.ADDED_TO_STAGE,this.onAddedStage);
      }
      
      protected function onAddedStage(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddedStage);
         if(_spriteType == SpriteType.Z_HIDDEN_STOP || _spriteType == SpriteType.Z_HIDDEN_ANIMAT || _spriteType == SpriteType.TREASURE_BOX || _spriteType == SpriteType.CARRIER)
         {
            this.setHeadUI();
         }
      }
      
      public function checkSepecialOverSprite() : void
      {
         if(TeamFight3v3CityManager.isRoleType(_info.roleType))
         {
            if(KeyController.currentControlType == 1)
            {
               _overHeadSprite = MapManager.currentMap.libManager.getMovieClip("StageTakeBoxKeyZ");
            }
            else
            {
               _overHeadSprite = MapManager.currentMap.libManager.getMovieClip("StageTakeBoxKeyL");
            }
         }
         else if(KeyController.currentControlType == 1)
         {
            _overHeadSprite = UIManager.getMovieClip("Fight_UI_Z");
         }
         else
         {
            _overHeadSprite = UIManager.getMovieClip("Fight_UI_L");
         }
      }
      
      public function setHeadUI() : void
      {
         this.checkSepecialOverSprite();
         if(_overHeadSprite)
         {
            MapManager.currentMap.upLevel.addChild(_overHeadSprite);
            _overHeadSprite.x = this.x;
            _overHeadSprite.y = this.y - this.height;
            _overHeadSprite.visible = false;
         }
      }
      
      public function get state() : uint
      {
         return this._state;
      }
      
      public function set state(param1:uint) : void
      {
         this._state = param1;
         switch(this._state)
         {
            case HiddenState.STATE_HIDDEN:
               this.execHide();
               break;
            case HiddenState.STATE_OPEN:
            case HiddenState.STATE_OPENED:
               this.execOpen();
               break;
            case HiddenState.STATE_CHANGE_THREE:
               this.execChangeThree();
               break;
            case HiddenState.STATE_CHANGE_FOUR:
               this.execChangeFour();
         }
      }
      
      public function execChangeFour() : void
      {
         execAction(new BaseAction(ActionXMLInfo.getInfo(40016)));
         hideOverHeadSprite();
      }
      
      public function execChangeThree() : void
      {
         execAction(new BaseAction(ActionXMLInfo.getInfo(40015)));
         hideOverHeadSprite();
      }
      
      public function execOpen() : void
      {
         if(!MapManager.isFightMap)
         {
            if(RoleXMLInfo.isKeyboardType(_info.roleType))
            {
               execAction(new OpenAndStopAction());
               hideOverHeadSprite();
               return;
            }
         }
         if(_spriteType == SpriteType.Z_HIDDEN_STOP || _spriteType == SpriteType.HIDDEN_STOP || _spriteType == SpriteType.TREASURE_BOX)
         {
            execAction(new OpenAndStopAction());
         }
         else
         {
            execAction(new OpenAndAnimatAction());
         }
         hideOverHeadSprite();
      }
      
      public function execHide() : void
      {
         execAction(new BaseAction(ActionXMLInfo.getInfo(40014)));
      }
      
      override public function destroy() : void
      {
         super.destroy();
         destroyOverHeadSprite();
      }
   }
}

