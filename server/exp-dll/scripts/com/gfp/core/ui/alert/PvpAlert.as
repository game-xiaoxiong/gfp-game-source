package com.gfp.core.ui.alert
{
   import com.gfp.core.manager.FocusManager;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.UIManager;
   import com.gfp.core.manager.alert.AlertInfo;
   import com.gfp.core.map.CityMap;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import org.taomee.utils.AlignType;
   import org.taomee.utils.DisplayUtil;
   
   public class PvpAlert extends Sprite implements IAlert
   {
      
      private var _info:AlertInfo;
      
      private var _mainUI:Sprite;
      
      private var _applyBtn:SimpleButton;
      
      private var _cancelBtn:SimpleButton;
      
      private var _closeBtn:SimpleButton;
      
      private var _exchangeBtn:SimpleButton;
      
      private var _pvpID:uint;
      
      public function PvpAlert(param1:AlertInfo)
      {
         super();
         this._info = param1;
         this._pvpID = uint(this._info.data);
         this.initialize();
      }
      
      private function initialize() : void
      {
         this.initChildren();
         this.initEventListener();
      }
      
      private function initChildren() : void
      {
         this._mainUI = UIManager.getSprite("UI_PvpAlert_" + this._pvpID.toString());
         this._applyBtn = this._mainUI["applyBtn"];
         this._cancelBtn = this._mainUI["cancelBtn"];
         this._closeBtn = this._mainUI["closeBtn"];
         this._exchangeBtn = this._mainUI["exchangeBtn"];
      }
      
      private function initEventListener() : void
      {
         this._applyBtn.addEventListener(MouseEvent.CLICK,this.onApply);
         this._cancelBtn.addEventListener(MouseEvent.CLICK,this.onCancel);
         this._closeBtn.addEventListener(MouseEvent.CLICK,this.onClose);
         this._exchangeBtn.addEventListener(MouseEvent.CLICK,this.onExchange);
      }
      
      private function removeBtnEventListener() : void
      {
         this._applyBtn.removeEventListener(MouseEvent.CLICK,this.onApply);
         this._cancelBtn.removeEventListener(MouseEvent.CLICK,this.onCancel);
         this._closeBtn.removeEventListener(MouseEvent.CLICK,this.onClose);
      }
      
      private function onApply(param1:MouseEvent) : void
      {
         this.hide();
         if(this._info.applyFun != null)
         {
            this._info.applyFun(this._pvpID);
         }
         dispatchEvent(new Event(Event.CLOSE));
      }
      
      private function onCancel(param1:Event) : void
      {
         this.hide();
         if(this._info.cancelFun != null)
         {
            this._info.cancelFun();
         }
         dispatchEvent(new Event(Event.CLOSE));
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         this.hide();
         dispatchEvent(new Event(Event.CLOSE));
      }
      
      private function onExchange(param1:MouseEvent) : void
      {
         CityMap.instance.changeMap(2,0,1,new Point(1448,381));
         this.hide();
         dispatchEvent(new Event(Event.CLOSE));
      }
      
      public function get info() : AlertInfo
      {
         return this._info;
      }
      
      public function get content() : Sprite
      {
         return this._mainUI;
      }
      
      public function show() : void
      {
         LayerManager.root.addChild(this._mainUI);
         DisplayUtil.align(this._mainUI,null,AlignType.MIDDLE_CENTER);
         if(this._info.disMouse)
         {
            LayerManager.closeMouseEvent();
         }
         FocusManager.setFocus(this._mainUI);
      }
      
      public function hide() : void
      {
         this.removeBtnEventListener();
         LayerManager.openMouseEvent();
         DisplayUtil.removeForParent(this._mainUI);
         FocusManager.setDefaultFocus();
      }
      
      public function destroy() : void
      {
         this.hide();
         this._mainUI = null;
      }
   }
}

