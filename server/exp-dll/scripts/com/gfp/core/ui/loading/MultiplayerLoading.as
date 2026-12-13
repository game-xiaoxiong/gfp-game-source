package com.gfp.core.ui.loading
{
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.ui.FightWaitUI;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import org.taomee.ds.HashMap;
   import org.taomee.manager.DepthManager;
   import org.taomee.utils.DisplayUtil;
   
   public class MultiplayerLoading extends EventDispatcher
   {
      
      public static const PVP_LOADING:int = 1;
      
      public static const PVE_TEAME_LOADING:int = 2;
      
      protected var _parent:DisplayObjectContainer;
      
      protected var _closeEnabled:Boolean;
      
      protected var _mainUI:Sprite;
      
      protected var _closeBtn:SimpleButton;
      
      private var _selfPercent:PlayerLoadingPercent;
      
      private var _playerNum:uint;
      
      private var percentMap:HashMap;
      
      private var _loadingType:int;
      
      public function MultiplayerLoading(param1:Array, param2:int, param3:DisplayObjectContainer = null, param4:Boolean = true)
      {
         var _loc6_:UserInfo = null;
         var _loc7_:PlayerLoadingPercent = null;
         super();
         this._loadingType = param2;
         if(this._loadingType == PVP_LOADING)
         {
            this._mainUI = new FightWaitUI(0,1);
         }
         else
         {
            this._mainUI = new MovieClip();
         }
         this._parent = param3;
         this.percentMap = new HashMap();
         this._closeBtn = new SimpleButton();
         this.closeEnabled = param4;
         this._playerNum = param1.length;
         var _loc5_:int = 0;
         while(_loc5_ < this._playerNum)
         {
            _loc6_ = param1[_loc5_];
            _loc7_ = new PlayerLoadingPercent("Fight_PlayerPercent",_loc6_);
            this.percentMap.add(_loc6_.userID,_loc7_);
            if(_loc6_.userID == MainManager.actorID)
            {
               this._selfPercent = _loc7_;
            }
            _loc7_.setPercent(0);
            _loc7_.x = 40 + _loc5_ % 2 * (LayerManager.stageWidth - _loc7_.width - 85);
            if(this._loadingType == PVP_LOADING)
            {
               _loc7_.y = 50 + 50 * Math.floor(_loc5_ / 2);
            }
            else if(this._loadingType == PVE_TEAME_LOADING)
            {
               _loc7_.y = 30 + 50 * Math.floor(_loc5_ / 2);
            }
            this._mainUI.addChild(_loc7_);
            _loc5_++;
         }
      }
      
      public function set closeEnabled(param1:Boolean) : void
      {
         this._closeEnabled = param1;
         if(this._closeBtn)
         {
            if(this._closeEnabled)
            {
               this._closeBtn.visible = this._closeEnabled;
               this._closeBtn.addEventListener(MouseEvent.CLICK,this.onCloseHandler);
            }
            else
            {
               this._closeBtn.visible = this._closeEnabled;
               this._closeBtn.removeEventListener(MouseEvent.CLICK,this.onCloseHandler);
            }
         }
      }
      
      public function setSelfPercent(param1:int) : void
      {
         this._selfPercent.setPercent(param1);
      }
      
      public function setEnemyPercent(param1:int, param2:int) : void
      {
         var _loc3_:PlayerLoadingPercent = this.percentMap.getValue(param1);
         _loc3_.setPercent(param2);
      }
      
      public function show() : void
      {
         if(this._parent)
         {
            this._parent.addChild(this._mainUI);
         }
      }
      
      public function bringToTop() : void
      {
         DepthManager.bringToTop(this._mainUI);
      }
      
      public function hide() : void
      {
         DisplayUtil.removeForParent(this._mainUI);
      }
      
      public function get closeEnabled() : Boolean
      {
         return this._closeEnabled;
      }
      
      public function get parent() : DisplayObjectContainer
      {
         return this._parent;
      }
      
      private function onCloseHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(Event.CLOSE));
         this.destroy();
      }
      
      public function destroy() : void
      {
         this.hide();
         if(this._mainUI is FightWaitUI)
         {
            (this._mainUI as FightWaitUI).destory();
         }
         this._closeBtn = null;
         this._mainUI = null;
      }
   }
}

