package com.gfp.core.uic
{
   import com.gfp.core.events.MapEvent;
   import com.gfp.core.manager.FocusManager;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.ui.IPanel;
   import com.gfp.core.utils.PanelType;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import org.taomee.manager.DepthManager;
   import org.taomee.utils.DisplayUtil;
   
   public class UIPanel extends Sprite implements IPanel
   {
      
      protected var _type:int = 2;
      
      protected var _mainUI:Sprite;
      
      private var _dragBtn:SimpleButton;
      
      protected var _closeBtn:SimpleButton;
      
      public function UIPanel(param1:Sprite)
      {
         super();
         this._mainUI = param1;
         this._dragBtn = this._mainUI["dragBtn"];
         this._closeBtn = this._mainUI["closeBtn"];
         addChild(this._mainUI);
      }
      
      public function get sprite() : Sprite
      {
         return this;
      }
      
      public function get type() : int
      {
         return this._type;
      }
      
      public function show(param1:DisplayObjectContainer = null) : void
      {
         if(param1 == null)
         {
            param1 = LayerManager.uiLevel;
         }
         param1.addChild(this);
         this.addEvent();
      }
      
      public function hide() : void
      {
         this.removeEvent();
         addEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveStage);
         DisplayUtil.removeForParent(this,false);
      }
      
      public function destroy() : void
      {
         this.removeEvent();
         if(DisplayUtil.hasParent(this))
         {
            addEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveStage);
         }
         DisplayUtil.removeForParent(this,true);
         this._dragBtn = null;
         this._closeBtn = null;
         this._mainUI = null;
      }
      
      protected function addEvent() : void
      {
         if(this._closeBtn)
         {
            this._closeBtn.addEventListener(MouseEvent.CLICK,this.onClose);
         }
         if(this._dragBtn)
         {
            this._dragBtn.addEventListener(MouseEvent.MOUSE_DOWN,this.onDragDown);
            this._dragBtn.addEventListener(MouseEvent.MOUSE_UP,this.onDragUp);
         }
         MapManager.addEventListener(MapEvent.MAP_SWITCH_OPEN,this.onMapSwitchOpen);
      }
      
      protected function removeEvent() : void
      {
         if(this._closeBtn)
         {
            this._closeBtn.removeEventListener(MouseEvent.CLICK,this.onClose);
         }
         if(this._dragBtn)
         {
            this._dragBtn.removeEventListener(MouseEvent.MOUSE_DOWN,this.onDragDown);
            this._dragBtn.removeEventListener(MouseEvent.MOUSE_UP,this.onDragUp);
         }
         MapManager.removeEventListener(MapEvent.MAP_SWITCH_OPEN,this.onMapSwitchOpen);
      }
      
      private function onDragDown(param1:MouseEvent) : void
      {
         DepthManager.bringToTop(this);
         startDrag();
      }
      
      private function onDragUp(param1:MouseEvent) : void
      {
         stopDrag();
      }
      
      protected function onClose(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      private function onRemoveStage(param1:Event) : void
      {
         removeEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveStage);
         FocusManager.setDefaultFocus();
      }
      
      private function onMapSwitchOpen(param1:MapEvent) : void
      {
         if(this.type == PanelType.HIDE)
         {
            this.hide();
         }
         else if(this.type == PanelType.DESTROY)
         {
            this.destroy();
         }
      }
   }
}

