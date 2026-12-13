package com.gfp.module
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.controller.StageResizeController;
   import com.gfp.core.events.GfpEvent;
   import com.gfp.core.events.MapEvent;
   import com.gfp.core.info.AlignInfo;
   import com.gfp.core.manager.FocusManager;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.ModuleManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.popup.PopUpManager;
   import com.gfp.core.utils.PanelType;
   import com.greensock.TweenLite;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import org.taomee.module.IDisplayModule;
   import org.taomee.motion.TTween;
   import org.taomee.utils.AlignType;
   import org.taomee.utils.DisplayUtil;
   
   public class BaseViewModule extends Sprite implements IDisplayModule
   {
      
      public static const AWARD_BTN:String = "awardBtn";
      
      protected var _type:int = 2;
      
      protected var _mainUI:Sprite;
      
      private var _dragBtn:SimpleButton;
      
      protected var _closeBtn:SimpleButton;
      
      protected var _emergeTween:TTween;
      
      protected var _tweenStartPoint:Point;
      
      protected var _tweenEndPoint:Point;
      
      protected var _callBackModule:String;
      
      private var _triggerPosition:AlignInfo;
      
      protected var _fadeIn:Boolean;
      
      protected var _fadeOut:Boolean;
      
      protected var _modalType:int = 0;
      
      private var _isCanOperate:Boolean = true;
      
      public function BaseViewModule()
      {
         super();
      }
      
      protected function setMainUI(param1:Sprite) : void
      {
         this._mainUI = param1;
         if(this._mainUI.hasOwnProperty("dragBtn"))
         {
            this._dragBtn = this._mainUI["dragBtn"];
         }
         if(this._mainUI.hasOwnProperty("closeBtn"))
         {
            this._closeBtn = this._mainUI["closeBtn"];
         }
      }
      
      protected function showFor(param1:DisplayObjectContainer = null) : void
      {
         if(!this.isCanOperate)
         {
            MainManager.closeOperate();
         }
         if(param1 == null)
         {
            param1 = LayerManager.topLevel;
         }
         PopUpManager.instance.catchScreen(this);
         param1.addChild(this._mainUI);
         PopUpManager.instance.add(this);
         this.layout();
         FocusManager.setFocus(this._mainUI);
         dispatchEvent(new GfpEvent(GfpEvent.SHOW));
         this.addEvent();
         this.showEffectStart();
      }
      
      protected function showEffectStart() : void
      {
         var _loc1_:Rectangle = null;
         var _loc2_:BitmapData = null;
         var _loc3_:Bitmap = null;
         if(Boolean(this._triggerPosition) || this._fadeIn)
         {
            _loc1_ = this._mainUI.getBounds(this._mainUI);
            _loc2_ = new BitmapData(this._mainUI.width,this._mainUI.height,true,0);
            _loc2_.draw(this._mainUI,new Matrix(1,0,0,1,-_loc1_.x,-_loc1_.y));
            _loc3_ = new Bitmap(_loc2_);
            if(this._triggerPosition)
            {
               _loc3_.x = AlignInfo.getXPosition(LayerManager.stageWidth,0,this._triggerPosition);
               _loc3_.y = AlignInfo.getYPosition(LayerManager.stageHeight,0,this._triggerPosition);
               _loc3_.scaleX = _loc3_.scaleY = 0;
               this._mainUI.visible = false;
               TweenLite.to(_loc3_,0.3,{
                  "scaleX":1,
                  "scaleY":1,
                  "x":this._mainUI.x + _loc1_.left,
                  "y":this._mainUI.y + _loc1_.top,
                  "onComplete":this.onShowEffectCompelte,
                  "onCompleteParams":[_loc3_]
               });
            }
            else
            {
               _loc3_.x = this._mainUI.x + _loc1_.left;
               _loc3_.y = this._mainUI.y + _loc1_.top;
               _loc3_.alpha = 0;
               TweenLite.to(_loc3_,0.5,{
                  "alpha":1,
                  "onComplete":this.onShowEffectCompelte,
                  "onCompleteParams":[_loc3_]
               });
            }
            LayerManager.topLevel.addChild(_loc3_);
         }
         else
         {
            this.showEffectComplete();
         }
      }
      
      private function onShowEffectCompelte(param1:Bitmap) : void
      {
         DisplayUtil.removeForParent(param1);
         param1.bitmapData.dispose();
         this.showEffectComplete();
      }
      
      protected function showEffectComplete() : void
      {
         if(this._mainUI)
         {
            this._mainUI.visible = true;
         }
      }
      
      protected function hideEffectStart() : void
      {
         var _loc1_:Rectangle = null;
         var _loc2_:BitmapData = null;
         var _loc3_:Bitmap = null;
         if(Boolean(this._triggerPosition) || this._fadeOut)
         {
            if(!this._mainUI)
            {
               return;
            }
            if(this._mainUI.width > 8191 || this._mainUI.height > 8191 || this._mainUI.width * this._mainUI.height > 16777215)
            {
               this.hideEffectComplete();
               return;
            }
            _loc1_ = this._mainUI.getBounds(this._mainUI);
            _loc2_ = new BitmapData(this._mainUI.width,this._mainUI.height,true,0);
            _loc2_.draw(this._mainUI,new Matrix(1,0,0,1,-_loc1_.x,-_loc1_.y));
            _loc3_ = new Bitmap(_loc2_);
            _loc3_.x = this._mainUI.x + _loc1_.left;
            _loc3_.y = this._mainUI.y + _loc1_.top;
            this._mainUI.visible = false;
            if(this._triggerPosition)
            {
               TweenLite.to(_loc3_,0.3,{
                  "scaleX":0,
                  "scaleY":0,
                  "x":AlignInfo.getXPosition(LayerManager.stageWidth,0,this._triggerPosition),
                  "y":AlignInfo.getYPosition(LayerManager.stageHeight,0,this._triggerPosition),
                  "onComplete":this.onHideEffectCompelte,
                  "onCompleteParams":[_loc3_]
               });
            }
            else
            {
               TweenLite.to(_loc3_,0.5,{
                  "alpha":0,
                  "onComplete":this.onHideEffectCompelte,
                  "onCompleteParams":[_loc3_]
               });
            }
            LayerManager.topLevel.addChild(_loc3_);
         }
         else
         {
            this.hideEffectComplete();
         }
      }
      
      private function onHideEffectCompelte(param1:Bitmap) : void
      {
         DisplayUtil.removeForParent(param1);
         param1.bitmapData.dispose();
         this.hideEffectComplete();
      }
      
      protected function hideEffectComplete() : void
      {
      }
      
      protected function layout() : void
      {
         if(Boolean(this._mainUI) && Boolean(this._mainUI.parent))
         {
            DisplayUtil.align(this._mainUI,null,AlignType.MIDDLE_CENTER);
         }
      }
      
      override public function set width(param1:Number) : void
      {
         this._mainUI.width = param1;
      }
      
      override public function get width() : Number
      {
         return this._mainUI.width;
      }
      
      override public function set height(param1:Number) : void
      {
         this._mainUI.height = param1;
      }
      
      override public function get height() : Number
      {
         return this._mainUI.height;
      }
      
      public function setup() : void
      {
      }
      
      public function init(param1:Object = null) : void
      {
         if(Boolean(param1) && param1.hasOwnProperty("callBackModule"))
         {
            this._callBackModule = param1["callBackModule"];
         }
         if(Boolean(param1) && param1.hasOwnProperty("triggerPosition"))
         {
            this._triggerPosition = param1["triggerPosition"];
         }
         if(Boolean(param1) && param1.hasOwnProperty("fadeIn"))
         {
            this._fadeIn = param1["fadeIn"];
         }
         if(Boolean(param1) && param1.hasOwnProperty("fadeOut"))
         {
            this._fadeOut = param1["fadeOut"];
         }
         if(Boolean(param1) && param1.hasOwnProperty("modalType"))
         {
            this._modalType = param1["modalType"];
         }
      }
      
      public function show() : void
      {
      }
      
      public function get sprite() : Sprite
      {
         return this._mainUI;
      }
      
      public function get parentContainer() : DisplayObjectContainer
      {
         return this._mainUI.parent;
      }
      
      public function hide() : void
      {
         PopUpManager.instance.remove(this);
         this.removeEvent();
         if(this._mainUI)
         {
            this._mainUI.addEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveStage);
            DisplayUtil.removeForParent(this._mainUI,false);
         }
         dispatchEvent(new GfpEvent(GfpEvent.HIDE));
      }
      
      public function destroy() : void
      {
         PopUpManager.instance.remove(this);
         if(!this.isCanOperate)
         {
            MainManager.openOperate();
         }
         this.removeEvent();
         if(this._mainUI)
         {
            this._mainUI.removeEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveStage);
            DisplayUtil.removeForParent(this._mainUI,true);
         }
         this._dragBtn = null;
         this._closeBtn = null;
         this._mainUI = null;
         dispatchEvent(new GfpEvent(GfpEvent.DESTROY));
         if(this._callBackModule)
         {
            ModuleManager.showModule(ClientConfig.getAppModule(this._callBackModule),"正在加载");
         }
         FocusManager.setDefaultFocus();
      }
      
      public function get modalType() : int
      {
         return this._modalType;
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
         }
         MapManager.addEventListener(MapEvent.MAP_SWITCH_OPEN,this.onMapSwitchOpen);
         StageResizeController.instance.register(this.layout);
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
            LayerManager.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onDragUp);
         }
         MapManager.removeEventListener(MapEvent.MAP_SWITCH_OPEN,this.onMapSwitchOpen);
         StageResizeController.instance.unregister(this.layout);
      }
      
      protected function removeCloseEvent() : void
      {
         if(this._closeBtn)
         {
            this._closeBtn.removeEventListener(MouseEvent.CLICK,this.onClose);
         }
      }
      
      private function getSimpleBtn(param1:DisplayObjectContainer, param2:String) : SimpleButton
      {
         return param1.getChildByName(param2) as SimpleButton;
      }
      
      private function onDragDown(param1:MouseEvent) : void
      {
         this._mainUI.startDrag();
         LayerManager.stage.addEventListener(MouseEvent.MOUSE_UP,this.onDragUp);
      }
      
      private function onDragUp(param1:MouseEvent) : void
      {
         LayerManager.stage.removeEventListener(MouseEvent.MOUSE_UP,this.onDragUp);
         this._mainUI.stopDrag();
      }
      
      protected function onClose(param1:MouseEvent) : void
      {
         this.hideEffectStart();
         if(this._type == PanelType.HIDE)
         {
            this.hide();
         }
         else if(this._type == PanelType.DESTROY)
         {
            this.destroy();
         }
      }
      
      private function onRemoveStage(param1:Event) : void
      {
         removeEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveStage);
         FocusManager.setDefaultFocus();
      }
      
      protected function onMapSwitchOpen(param1:MapEvent) : void
      {
         this.onClose(null);
      }
      
      protected function getTargetDailyId(param1:String) : int
      {
         if(param1.indexOf(AWARD_BTN) != -1)
         {
            return this.getSplitId(param1);
         }
         return 0;
      }
      
      protected function getSplitId(param1:String) : int
      {
         var _loc2_:Array = param1.split("_");
         if(_loc2_.length == 2)
         {
            return _loc2_[1];
         }
         return 0;
      }
      
      public function get isCanOperate() : Boolean
      {
         return this._isCanOperate;
      }
      
      public function set isCanOperate(param1:Boolean) : void
      {
         this._isCanOperate = param1;
      }
   }
}

