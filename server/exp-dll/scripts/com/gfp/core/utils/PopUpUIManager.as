package com.gfp.core.utils
{
   import com.gfp.core.events.GfpEvent;
   import com.gfp.core.events.MapEvent;
   import com.gfp.core.manager.FocusManager;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.map.MapManager;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import org.taomee.manager.DepthManager;
   import org.taomee.utils.DisplayUtil;
   
   public class PopUpUIManager extends EventDispatcher
   {
      
      private static var _instance:PopUpUIManager;
      
      private var _mainUI:Sprite;
      
      private var _dragBtn:SimpleButton;
      
      private var _closeBtn:SimpleButton;
      
      public function PopUpUIManager()
      {
         super();
      }
      
      public static function showFor(param1:Sprite, param2:DisplayObjectContainer = null, param3:uint = 4, param4:Number = 0, param5:Number = 0) : void
      {
         instance.showFor(param1,param2,param3,param4,param5);
      }
      
      public static function hide() : void
      {
         instance.hide();
      }
      
      public static function destroy() : void
      {
         instance.detroy();
         _instance = null;
      }
      
      public static function get instance() : PopUpUIManager
      {
         if(_instance == null)
         {
            _instance = new PopUpUIManager();
         }
         return _instance;
      }
      
      public function showFor(param1:Sprite, param2:DisplayObjectContainer = null, param3:uint = 4, param4:Number = 0, param5:Number = 0) : void
      {
         this._mainUI = param1;
         if(param1.hasOwnProperty("dragBtn"))
         {
            this._dragBtn = this._mainUI["dragBtn"];
         }
         if(param1.hasOwnProperty("closeBtn"))
         {
            this._closeBtn = this._mainUI["closeBtn"];
         }
         this.addEvent();
         if(param2 == null)
         {
            param2 = LayerManager.topLevel;
         }
         param2.addChild(this._mainUI);
         DisplayUtil.align(this._mainUI,null,param3);
         this._mainUI.y += param5;
         this._mainUI.x += param4;
         dispatchEvent(new GfpEvent(GfpEvent.SHOW));
      }
      
      public function hide() : void
      {
         this.removeEvnet();
         this._mainUI.addEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveStage);
         DisplayUtil.removeForParent(this._mainUI,false);
         dispatchEvent(new GfpEvent(GfpEvent.HIDE));
      }
      
      public function detroy() : void
      {
         this.removeEvnet();
         if(DisplayUtil.hasParent(this._mainUI))
         {
            this._mainUI.addEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveStage);
         }
         DisplayUtil.removeForParent(this._mainUI,true);
         this._dragBtn = null;
         this._closeBtn = null;
         this._mainUI = null;
         dispatchEvent(new GfpEvent(GfpEvent.DESTROY));
      }
      
      private function addEvent() : void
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
      
      private function removeEvnet() : void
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
         DepthManager.bringToTop(this._mainUI);
         this._mainUI.startDrag();
      }
      
      private function onDragUp(param1:MouseEvent) : void
      {
         this._mainUI.stopDrag();
      }
      
      private function onMapSwitchOpen(param1:MapEvent) : void
      {
         this.onClose(null);
      }
      
      private function onRemoveStage(param1:Event) : void
      {
         removeEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveStage);
         FocusManager.setDefaultFocus();
      }
      
      private function onClose(param1:Event) : void
      {
         this.detroy();
      }
   }
}

