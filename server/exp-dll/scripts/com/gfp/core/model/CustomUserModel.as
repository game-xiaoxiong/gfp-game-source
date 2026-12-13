package com.gfp.core.model
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.action.events.ActionEvent;
   import com.gfp.core.action.normal.BaseSkillAction;
   import com.gfp.core.config.xml.ActionXMLInfo;
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.info.fight.SkillLevelInfo;
   import com.gfp.core.map.MapManager;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import org.taomee.utils.DisplayUtil;
   
   public class CustomUserModel extends Sprite
   {
      
      private var _userInfo:UserInfo;
      
      private var _userModel:UserModel;
      
      private var _followTimer:int;
      
      private var oldPos:Point;
      
      private var _nickTxt:TextField;
      
      public function CustomUserModel(param1:uint, param2:String = "")
      {
         super();
         this._userInfo = new UserInfo();
         this._userInfo.roleType = param1;
         this._userInfo.title = param2;
         this._userInfo.isVip = true;
      }
      
      public function setTopNickName(param1:String) : void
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
         this._nickTxt.text = param1;
         this._nickTxt.x = -this._nickTxt.textWidth / 2;
         this._nickTxt.y = -(this._userModel.height + 10);
         this._userModel.addChild(this._nickTxt);
      }
      
      public function getContent() : UserModel
      {
         return this._userModel;
      }
      
      public function showNick(param1:String) : void
      {
         if(this._userModel)
         {
            this._userModel.showNick();
            if(param1)
            {
               this._userModel.setNickText(param1);
            }
         }
      }
      
      public function show(param1:Point, param2:DisplayObjectContainer = null, param3:Boolean = false, param4:Number = 1, param5:Number = 1) : void
      {
         if(this._userModel == null)
         {
            this._userModel = new UserModel(this._userInfo);
            this._userModel.disableUserClick = true;
            this._userModel.hideNick();
            this._userModel.speed = 100;
         }
         this._userModel.pos = param1;
         this.oldPos = param1.clone();
         if(param2)
         {
            param2.addChild(this._userModel);
         }
         else
         {
            MapManager.currentMap.contentLevel.addChild(this._userModel);
         }
         this._userModel.scaleX = param4;
         this._userModel.scaleY = param5;
         this.exeStandAction();
         this._userModel.clickEnabled = param3;
      }
      
      public function get pos() : Point
      {
         if(this._userModel)
         {
            return this._userModel.pos;
         }
         return null;
      }
      
      override public function get visible() : Boolean
      {
         return this._userModel.visible;
      }
      
      override public function set visible(param1:Boolean) : void
      {
         this._userModel.visible = param1;
      }
      
      public function exeStandAction() : void
      {
         this._userModel.execStandAction(false);
      }
      
      public function exeAction(param1:BaseAction) : void
      {
         this._userModel.execAction(param1);
      }
      
      public function addEvent(param1:String, param2:Function) : void
      {
         if(this._userModel)
         {
            this._userModel.addEventListener(param1,param2);
         }
      }
      
      public function removeEvent(param1:String, param2:Function) : void
      {
         if(this._userModel)
         {
            this._userModel.removeEventListener(param1,param2);
         }
      }
      
      public function exeFollow(param1:UserModel) : void
      {
         this.stopFollow();
         this._followTimer = setInterval(this.followHandler,500,param1);
      }
      
      private function followHandler(param1:UserModel) : void
      {
         this._userModel.execFollow(param1);
      }
      
      public function stopFollow() : void
      {
         if(this._followTimer != 0)
         {
            clearInterval(this._followTimer);
            this._followTimer = 0;
         }
      }
      
      public function exeSkillAction(param1:uint) : void
      {
         var _loc2_:SkillLevelInfo = SkillXMLInfo.getLevelInfo(param1,1);
         var _loc3_:ActionInfo = ActionXMLInfo.getInfo(_loc2_.actionID);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc4_:BaseAction = new BaseSkillAction(_loc3_,_loc2_,0,false);
         this._userModel.execAction(_loc4_);
         this._userModel.addEventListener(ActionEvent.ACTION_FINISHED,this.onActionFinished);
      }
      
      private function onActionFinished(param1:ActionEvent) : void
      {
         this._userModel.removeEventListener(ActionEvent.ACTION_FINISHED,this.onActionFinished);
         this._userModel.pos = this.oldPos;
         this.exeStandAction();
         dispatchEvent(new ActionEvent(ActionEvent.ACTION_FINISHED,param1.info));
      }
      
      public function set modelScale(param1:Number) : void
      {
         this._userModel.scaleX = this._userModel.scaleY = param1;
      }
      
      public function destroy() : void
      {
         if(this._userModel)
         {
            DisplayUtil.removeForParent(this._userModel);
            this._userModel.destroy();
            this._userModel = null;
         }
      }
      
      override public function addChild(param1:DisplayObject) : DisplayObject
      {
         if(this._userModel)
         {
            this._userModel.addChild(param1);
         }
         return param1;
      }
      
      public function hideShadow() : void
      {
         this._userModel.hideShadow();
      }
      
      public function remove() : void
      {
         DisplayUtil.removeForParent(this._userModel);
      }
      
      public function set roleID(param1:int) : void
      {
         this._userModel.changeRoleView(param1);
      }
      
      public function showBox(param1:String) : void
      {
         this._userModel.showBox(param1);
      }
   }
}

