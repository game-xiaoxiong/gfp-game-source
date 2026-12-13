package com.gfp.core.ui.alert
{
   import com.gfp.core.cache.SwfCache;
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.controller.KeyController;
   import com.gfp.core.manager.FocusManager;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.ServerBuffManager;
   import com.gfp.core.manager.UIManager;
   import com.gfp.core.manager.alert.AlertInfo;
   import com.gfp.core.utils.ChatUtil;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormatAlign;
   import flash.ui.Keyboard;
   import org.taomee.utils.AlignType;
   import org.taomee.utils.DisplayUtil;
   
   public class BaseAlert extends EventDispatcher implements IAlert
   {
      
      protected var _info:AlertInfo;
      
      protected var _sprite:Sprite;
      
      protected var _txt:TextField;
      
      protected var _icon:Sprite;
      
      protected var _applyBtn:SimpleButton;
      
      protected var _bgmc:Sprite;
      
      protected var _iconOfftX:Number = 0;
      
      protected var _iconOfftY:Number = 0;
      
      protected var _iconName:String;
      
      protected var _mouseMask:Sprite;
      
      public function BaseAlert(param1:AlertInfo, param2:String, param3:String = "item", param4:Boolean = true, param5:Class = null)
      {
         super();
         this._info = param1;
         this._iconName = param3;
         if(param5)
         {
            this._sprite = new param5();
         }
         else
         {
            this._sprite = UIManager.getSprite(param2);
         }
         this._bgmc = this._sprite["background"];
         this._applyBtn = this._sprite["applyBtn"];
         this._txt = this._sprite["contentTxt"];
         if(param4)
         {
            this._mouseMask = UIManager.getSprite("UI_MouseMask");
         }
      }
      
      public function get info() : AlertInfo
      {
         return this._info;
      }
      
      public function get content() : Sprite
      {
         return this._sprite;
      }
      
      public function show() : void
      {
         if(this._mouseMask)
         {
            this._mouseMask.width = LayerManager.MAX_WIDTH;
            this._mouseMask.height = LayerManager.MAX_HEIGHT;
            LayerManager.stage.addChild(this._mouseMask);
         }
         LayerManager.stage.addChild(this._sprite);
         DisplayUtil.align(this._sprite,null,AlignType.MIDDLE_CENTER);
         if(this._txt)
         {
            this._txt.autoSize = TextFormatAlign.CENTER;
            this._txt.htmlText = this._info.str;
            if(this._info.iconURL == "" || this._info.iconURL == null)
            {
               DisplayUtil.align(this._txt,new Rectangle(40,50,this._txt.width,90),AlignType.MIDDLE_CENTER);
            }
         }
         if(this._bgmc)
         {
            this._bgmc.addEventListener(MouseEvent.MOUSE_DOWN,this.onDragDown);
            this._bgmc.addEventListener(MouseEvent.MOUSE_DOWN,this.onDragUp);
         }
         if(this._applyBtn)
         {
            this._applyBtn.addEventListener(MouseEvent.CLICK,this.onApply);
         }
         if(this._txt)
         {
            if(this._info.linkFun != null)
            {
               this._txt.addEventListener(TextEvent.LINK,this.onLink);
            }
            else
            {
               this._txt.addEventListener(TextEvent.LINK,this.onTextLink);
            }
         }
         if(this._info.iconURL != "" && this._info.iconURL != null)
         {
            SwfCache.getSwfInfo(this._info.iconURL,this.onLoadIcon,null,this._iconName);
         }
         FocusManager.setFocus(this._sprite);
         this._sprite.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyUp);
      }
      
      private function onTextLink(param1:TextEvent) : void
      {
         ChatUtil.charProcess(param1.text);
         this.hide();
         dispatchEvent(new Event(Event.CLOSE));
      }
      
      public function hide() : void
      {
         this._sprite.removeEventListener(KeyboardEvent.KEY_DOWN,this.onKeyUp);
         if(this._bgmc)
         {
            this._bgmc.removeEventListener(MouseEvent.MOUSE_DOWN,this.onDragDown);
            this._bgmc.removeEventListener(MouseEvent.MOUSE_DOWN,this.onDragUp);
         }
         if(this._applyBtn)
         {
            this._applyBtn.removeEventListener(MouseEvent.CLICK,this.onApply);
         }
         if(this._txt)
         {
            this._txt.removeEventListener(TextEvent.LINK,this.onLink);
         }
         if(this._info)
         {
            if(this._info.iconURL != "" && this._info.iconURL != null)
            {
               SwfCache.cancel(this._info.iconURL,this.onLoadIcon);
            }
         }
         LayerManager.openMouseEvent();
         if(this._mouseMask)
         {
            DisplayUtil.removeForParent(this._mouseMask);
         }
         DisplayUtil.removeForParent(this._sprite);
         FocusManager.setDefaultFocus();
      }
      
      public function destroy() : void
      {
         this.hide();
         this._info = null;
         this._sprite = null;
         this._bgmc = null;
         this._applyBtn = null;
         this._txt = null;
         this._icon = null;
      }
      
      protected function onDragDown(param1:MouseEvent) : void
      {
         this._sprite.startDrag();
      }
      
      protected function onDragUp(param1:MouseEvent) : void
      {
         this._sprite.stopDrag();
      }
      
      protected function onApply(param1:MouseEvent) : void
      {
         this.hide();
         if(Boolean(this._info) && this._info.applyFun != null)
         {
            this._info.applyFun();
         }
         dispatchEvent(new Event(Event.CLOSE));
      }
      
      protected function onCancel(param1:MouseEvent) : void
      {
         this.hide();
         if(this._info.cancelFun != null)
         {
            this._info.cancelFun();
         }
         dispatchEvent(new Event(Event.CLOSE));
      }
      
      protected function onLink(param1:TextEvent) : void
      {
         param1.stopImmediatePropagation();
         if(this._info != null && this._info.linkFun != null)
         {
            this._info.linkFun(param1);
         }
      }
      
      protected function onLoadIcon(param1:SwfInfo) : void
      {
         this._icon = param1.content as Sprite;
         this._icon.mouseChildren = false;
         this._icon.mouseEnabled = false;
         this._sprite.addChild(this._icon);
         DisplayUtil.align(this._icon,new Rectangle(20 + this._iconOfftX,50 + this._iconOfftY,210,90),AlignType.TOP_CENTER);
         if(this._iconName != "item")
         {
            DisplayUtil.stopAllMovieClip(this._icon);
            this._icon.x = 100;
            this._icon.y = 100;
         }
      }
      
      protected function onKeyUp(param1:KeyboardEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(ServerBuffManager.instance.keyBoardControlType == KeyController.CONTROL_WASD)
         {
            _loc2_ = int(Keyboard.J);
            _loc3_ = int(Keyboard.K);
         }
         else
         {
            _loc2_ = int(Keyboard.C);
            _loc3_ = int(Keyboard.X);
         }
         if(param1.keyCode == _loc2_)
         {
            this.onApply(null);
         }
         else if(param1.keyCode == _loc3_)
         {
            this.onCancel(null);
         }
      }
   }
}

