package com.gfp.core.ui.loading
{
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.UIManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   import org.taomee.utils.DisplayUtil;
   
   public class PlayerLoadingPercent extends Sprite
   {
      
      private var _resName:String;
      
      private var _mainUI:Sprite;
      
      private var _nameTxt:TextField;
      
      private var _numContainer:Sprite;
      
      private var _playerIcon:MovieClip;
      
      private var _teamLeader:Sprite;
      
      private var _secondTurnbackMC:MovieClip;
      
      public function PlayerLoadingPercent(param1:String, param2:UserInfo, param3:Boolean = true)
      {
         super();
         this._mainUI = UIManager.getSprite("Fight_PlayerPercent");
         this._nameTxt = this._mainUI["nameTxt"];
         this._secondTurnbackMC = this._mainUI["secondTurnbackMC"];
         this._secondTurnbackMC.gotoAndStop(param2.secondTurnBackType > 0 ? 1 : 2);
         if(param3 == false)
         {
            DisplayUtil.removeForParent(this._secondTurnbackMC);
         }
         this._numContainer = new Sprite();
         this._nameTxt.text = "战斗中显示";
         this._playerIcon = UIManager.getMovieClip("UI_RoleTypeMC");
         this._playerIcon.gotoAndStop(param2.roleType);
         this._playerIcon.x = 25;
         this._playerIcon.y = 25;
         this._mainUI.addChild(this._playerIcon);
         this._numContainer.x = 208;
         this._numContainer.y = 12;
         this._mainUI.addChild(this._numContainer);
         if(MainManager.leaderID == param2.userID)
         {
            this._teamLeader = UIManager.getSprite("Fight_Team_Leader");
            this._teamLeader.x = 240;
            this._teamLeader.y = 5;
            this._mainUI.addChild(this._teamLeader);
         }
         addChild(this._mainUI);
      }
      
      public function setPercent(param1:int) : void
      {
         var _loc4_:String = null;
         var _loc5_:Sprite = null;
         var _loc2_:Array = param1.toString().split("");
         DisplayUtil.removeAllChild(this._numContainer);
         _loc2_.reverse();
         var _loc3_:Number = 0;
         for each(_loc4_ in _loc2_)
         {
            _loc5_ = UIManager.getSprite("Number_Get_" + _loc4_);
            if(_loc5_)
            {
               _loc3_ += _loc5_.width;
               _loc5_.x = -_loc3_;
               this._numContainer.addChild(_loc5_);
            }
         }
      }
   }
}

