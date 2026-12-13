package com.gfp.core.ui
{
   import com.gfp.core.manager.CustomEventMananger;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.UIManager;
   import com.gfp.core.utils.PvpTypeConstantUtil;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class FightWaitUI extends ExtenalUIPanel
   {
      
      private var _back:Sprite = UIManager.getMovieClip("Fight_WaitingPanel");
      
      private var _closeBtn:SimpleButton;
      
      private var _mode:int;
      
      private var _type:int;
      
      private var _leftTime:int;
      
      private var _leftTimeFeather:*;
      
      public function FightWaitUI(param1:int, param2:int)
      {
         var _loc3_:String = null;
         this._mode = param2;
         this._type = param1;
         this._back.width = LayerManager.stageWidth;
         this._back.height = LayerManager.stageHeight;
         addChild(this._back);
         this._closeBtn = this._back["closeBtn"];
         this._closeBtn.addEventListener(MouseEvent.CLICK,this.onCloseClick);
         if(param1 == PvpTypeConstantUtil.GROUP_QUICK_PVP || param1 == PvpTypeConstantUtil.PVP_BA_WANG_QUARTER || param1 == PvpTypeConstantUtil.PVP_BA_WANG_SEMI || param1 == PvpTypeConstantUtil.PVP_BA_WANG_FINAL)
         {
            this._closeBtn.visible = false;
         }
         switch(param1)
         {
            case PvpTypeConstantUtil.BLACK_PVP:
            case PvpTypeConstantUtil.BLACK_GROUP_PVP:
               _loc3_ = "fight_wait_black";
               break;
            case PvpTypeConstantUtil.PVP_BA_WANG_QUARTER:
            case PvpTypeConstantUtil.PVP_BA_WANG_SEMI:
            case PvpTypeConstantUtil.PVP_BA_WANG_FINAL:
               _loc3_ = "fight_wait_bawang";
               break;
            default:
               _loc3_ = "fight_wait_0";
         }
         super(_loc3_);
      }
      
      override protected function initUI() : void
      {
         super.initUI();
         setChildIndex(_ui,1);
         _ui.x = LayerManager.stageWidth - _ui.width >> 1;
         _ui.y = LayerManager.stageHeight - _ui.height >> 1;
         if(this._mode == 0)
         {
            _ui["waitingTip"].visible = true;
         }
         else
         {
            _ui["waitingTip"].visible = false;
         }
         if(this._type == PvpTypeConstantUtil.PVP_BA_WANG_QUARTER || this._type == PvpTypeConstantUtil.PVP_BA_WANG_SEMI || this._type == PvpTypeConstantUtil.PVP_BA_WANG_FINAL)
         {
            _ui["timerTxt"].visible = true;
            this.setTimerTxt();
         }
      }
      
      public function set leftTime(param1:int) : void
      {
         this._leftTime = param1;
         if(_ui != null)
         {
            this.setTimerTxt();
         }
      }
      
      private function setTimerTxt() : void
      {
         var _loc1_:Class = UIManager.getClass("com.gfp.app.feature.LeftTimeTxtFeater");
         this._leftTimeFeather = new _loc1_(this._leftTime,_ui["timerTxt"],null);
         this._leftTimeFeather.start();
      }
      
      override public function destory() : void
      {
         super.destory();
         this._closeBtn.removeEventListener(MouseEvent.CLICK,this.onCloseClick);
      }
      
      private function onCloseClick(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(CustomEventMananger.FIGHT_WAIT_CLOSE));
      }
   }
}

