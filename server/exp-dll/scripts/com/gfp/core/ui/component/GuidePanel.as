package com.gfp.core.ui.component
{
   import com.gfp.core.controller.StageResizeController;
   import com.gfp.core.info.GuideInfo;
   import com.gfp.core.info.GuideRectInfo;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.ui.ColorPanel;
   import flash.display.Sprite;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import org.taomee.utils.DisplayUtil;
   
   public class GuidePanel extends Sprite
   {
      
      private var _info:GuideInfo;
      
      private var _leftBack:ColorPanel;
      
      private var _rightBack:ColorPanel;
      
      private var _upBack:ColorPanel;
      
      private var _downBack:ColorPanel;
      
      private var _middleBack:ColorPanel;
      
      public var isShow:Boolean;
      
      private var _arrows:Vector.<GuideArrow>;
      
      private var _callBack:Function;
      
      public function GuidePanel()
      {
         super();
         this._arrows = new Vector.<GuideArrow>();
      }
      
      public function show(param1:GuideInfo, param2:Function = null) : void
      {
         if(!this.isShow)
         {
            this._callBack = param2;
            this._info = param1;
            this.isShow = true;
            this.drawBack();
            LayerManager.topLevel.addChild(this);
            this.addHighLightArea();
            this.addEvent();
         }
      }
      
      private function drawBack() : void
      {
         var _loc1_:GuideRectInfo = null;
         if(this._info.rect)
         {
            if(this._leftBack == null)
            {
               this._leftBack = new ColorPanel(0,0.7);
               addChild(this._leftBack);
               this._rightBack = new ColorPanel(0,0.7);
               addChild(this._rightBack);
               this._upBack = new ColorPanel(0,0.7);
               addChild(this._upBack);
               this._downBack = new ColorPanel(0,0.7);
               addChild(this._downBack);
            }
            if(this._info.rect.mouseNotThrougth)
            {
               if(this._middleBack == null)
               {
                  this._middleBack = new ColorPanel(0,0.01);
                  addChild(this._middleBack);
               }
            }
            else if(this._middleBack)
            {
               DisplayUtil.removeForParent(this._middleBack);
               this._middleBack == null;
            }
            if(this._leftBack)
            {
               _loc1_ = this._info.rect;
               this._leftBack.x = 0;
               this._leftBack.y = 0;
               this._leftBack.width = _loc1_.x;
               this._leftBack.height = LayerManager.stageHeight;
               this._rightBack.x = _loc1_.x + _loc1_.width;
               this._rightBack.y = 0;
               this._rightBack.width = LayerManager.stageWidth - this._rightBack.x;
               this._rightBack.height = LayerManager.stageHeight;
               this._upBack.x = _loc1_.x;
               this._upBack.y = 0;
               this._upBack.width = _loc1_.width;
               this._upBack.height = _loc1_.y;
               this._downBack.x = _loc1_.x;
               this._downBack.y = _loc1_.y + _loc1_.height;
               this._downBack.width = _loc1_.width;
               this._downBack.height = LayerManager.stageHeight - this._downBack.y;
            }
            if(this._middleBack)
            {
               this._middleBack.x = _loc1_.x;
               this._middleBack.y = _loc1_.y;
               this._middleBack.width = _loc1_.width;
               this._middleBack.height = _loc1_.height;
            }
         }
      }
      
      private function addHighLightArea() : void
      {
         this.clearHighLightArea();
         if(this._info.rect)
         {
            this.addArrow(this._info.rect);
         }
      }
      
      private function addArrow(param1:GuideRectInfo) : void
      {
         var _loc2_:GuideArrow = null;
         if(Boolean(param1.arrowInfo) && Boolean(param1.arrowInfo.direct))
         {
            _loc2_ = new GuideArrow(param1);
            this.addChild(_loc2_);
            this._arrows.push(_loc2_);
         }
      }
      
      private function getArrowByInfo(param1:GuideRectInfo) : GuideArrow
      {
         var _loc2_:GuideArrow = null;
         for each(_loc2_ in this._arrows)
         {
            if(_loc2_.info == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function clearHighLightArea() : void
      {
         var _loc1_:GuideArrow = null;
         for each(_loc1_ in this._arrows)
         {
            _loc1_.destory();
         }
         this._arrows = new Vector.<GuideArrow>();
      }
      
      public function hide() : void
      {
         if(this.isShow)
         {
            this.isShow = false;
            this.removeEvent();
            DisplayUtil.removeForParent(this,false);
         }
      }
      
      private function addEvent() : void
      {
         StageResizeController.instance.register(this.layout);
         LayerManager.stage.addEventListener(MouseEvent.CLICK,this.onStageClick,true,99);
         LayerManager.stage.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
      }
      
      private function removeEvent() : void
      {
         StageResizeController.instance.unregister(this.layout);
         LayerManager.stage.removeEventListener(MouseEvent.CLICK,this.onStageClick,true);
         LayerManager.stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         var _loc2_:GuideRectInfo = null;
         if(Boolean(this._info) && Boolean(this._info.rect))
         {
            _loc2_ = this._info.rect;
            if(Boolean(_loc2_) && Boolean(_loc2_.keyCode != 0) && _loc2_.keyCode == param1.keyCode)
            {
               this.handleRect(_loc2_);
            }
         }
      }
      
      protected function layout() : void
      {
         var _loc1_:GuideArrow = null;
         this.drawBack();
         for each(_loc1_ in this._arrows)
         {
            _loc1_.refresh();
         }
      }
      
      private function onStageClick(param1:MouseEvent) : void
      {
         var _loc2_:GuideRectInfo = null;
         if(Boolean(this._info) && Boolean(this._info.rect))
         {
            _loc2_ = this._info.rect;
            if(_loc2_.exchange().contains(param1.stageX,param1.stageY))
            {
               this.handleRect(_loc2_);
            }
         }
      }
      
      private function handleRect(param1:GuideRectInfo) : void
      {
         var _loc2_:GuideArrow = this.getArrowByInfo(param1);
         if(_loc2_)
         {
            _loc2_.destory();
         }
         this.hide();
         if(this._callBack != null)
         {
            this._callBack(this._info);
         }
      }
      
      public function destroy() : void
      {
         var _loc1_:GuideArrow = null;
         for each(_loc1_ in this._arrows)
         {
            _loc1_.destory();
         }
         DisplayUtil.removeForParent(this,true);
         this._info = null;
      }
   }
}

