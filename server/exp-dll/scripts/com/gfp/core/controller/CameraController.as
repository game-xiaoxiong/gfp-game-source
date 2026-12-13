package com.gfp.core.controller
{
   import com.gfp.core.events.MoveEvent;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.SightManager;
   import com.gfp.core.manager.UserManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.model.MapModel;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import org.taomee.utils.Tick;
   
   public class CameraController
   {
      
      public static const NORMAL_HOT_AREA:Rectangle = new Rectangle(298,256,298,192);
      
      public static const TRADE_HOT_AREA:Rectangle = new Rectangle(298,356,298,192);
      
      private var _totalArea:Rectangle = new Rectangle();
      
      private var _viewArea:Rectangle = new Rectangle(0,0,LayerManager.stageWidth,LayerManager.stageHeight);
      
      private var _mapModel:MapModel;
      
      private var _body:IActionSprite;
      
      private var _farMultiple:Number = 0.3;
      
      private var _nearMultiple:Number = 0.3;
      
      private var _cameraMode:int = 1;
      
      private var _edgeRect:Rectangle = NORMAL_HOT_AREA;
      
      private var _viewCenterPoint:Point = new Point(this._viewArea.width / 2,this._viewArea.height / 2);
      
      public var enabled:Boolean = true;
      
      private var _isUpDate:Boolean;
      
      private var _targetX:Number;
      
      private var _targetY:Number;
      
      private var _callBack:Function;
      
      public function CameraController()
      {
         super();
         StageResizeController.instance.register(this.reset);
      }
      
      private function reset() : void
      {
         this._viewArea = new Rectangle(0,0,LayerManager.stageWidth,LayerManager.stageHeight);
         this._viewCenterPoint = new Point(this._viewArea.width / 2,this._viewArea.height / 2);
         this.init(this._mapModel,this._body,this._totalArea);
      }
      
      public function set edgeRect(param1:Rectangle) : void
      {
         this._edgeRect = param1;
      }
      
      public function init(param1:MapModel, param2:IActionSprite, param3:Rectangle = null) : void
      {
         this._mapModel = param1;
         if(param3)
         {
            this._totalArea = param3;
         }
         else
         {
            this._totalArea = new Rectangle(0,0,LayerManager.stageWidth,LayerManager.stageHeight);
         }
         this._viewArea.x = this._totalArea.x;
         this._viewArea.y = this._totalArea.y;
         if(Boolean(this._mapModel) && Boolean(this._mapModel.root))
         {
            this.showArea(this._viewArea);
         }
         this._body = param2;
         if(this._body == null)
         {
            return;
         }
         this.upDateForTotalAreaPoint(this._body.pos);
         this._body.addEventListener(MoveEvent.MOVE,this.onWalkEnter);
      }
      
      public function clear() : void
      {
         if(this._body)
         {
            this._body.removeEventListener(MoveEvent.MOVE,this.onWalkEnter);
            this._body = null;
         }
         this._mapModel = null;
      }
      
      public function destroy() : void
      {
         this.clear();
         this._edgeRect = null;
         this._totalArea = null;
         this._viewArea = null;
         this._viewCenterPoint = null;
         StageResizeController.instance.unregister(this.reset);
      }
      
      public function set totalArea(param1:Rectangle) : void
      {
         this._totalArea = param1;
      }
      
      public function get totalArea() : Rectangle
      {
         return this._totalArea;
      }
      
      public function set viewArea(param1:Rectangle) : void
      {
         this._viewArea = param1;
         this._viewCenterPoint.x = this._viewArea.width / 2;
         this._viewCenterPoint.y = this._viewArea.height / 2;
      }
      
      public function get viewArea() : Rectangle
      {
         return this._viewArea;
      }
      
      public function totalToView(param1:Point) : Point
      {
         return new Point(param1.x - this._viewArea.x,param1.y - this._viewArea.y);
      }
      
      public function viewToTotal(param1:Point) : Point
      {
         return new Point(param1.x + this._viewArea.x,param1.y + this._viewArea.y);
      }
      
      public function upDateForViewAreaPoint(param1:Point) : void
      {
         param1.x += this._viewArea.x;
         param1.y += this._viewArea.y;
         this.upDateForTotalAreaPoint(param1);
      }
      
      public function upDateForTotalAreaPoint(param1:Point) : void
      {
         var _loc2_:Point = null;
         if(!this.enabled)
         {
            return;
         }
         if(!this._totalArea.containsPoint(param1))
         {
            return;
         }
         this._isUpDate = false;
         if(this._cameraMode == CameraMode.FOLLOW)
         {
            _loc2_ = param1.subtract(this._viewCenterPoint);
            if(_loc2_.x > this._viewArea.x)
            {
               if(this._viewArea.right < this._totalArea.right)
               {
                  if(_loc2_.x > this._totalArea.right - this._viewArea.width)
                  {
                     _loc2_.x = this._totalArea.right - this._viewArea.width;
                  }
                  this._viewArea.x = _loc2_.x;
                  this._isUpDate = true;
               }
            }
            else if(this._viewArea.x > this._totalArea.x)
            {
               this._viewArea.x = Math.max(_loc2_.x,this._totalArea.x);
               this._isUpDate = true;
            }
            if(_loc2_.y > this._viewArea.y)
            {
               if(this._viewArea.bottom < this._totalArea.bottom)
               {
                  if(_loc2_.y > this._totalArea.bottom - this._viewArea.height)
                  {
                     _loc2_.y = this._totalArea.bottom - this._viewArea.height;
                  }
                  this._viewArea.y = _loc2_.y;
                  this._isUpDate = true;
               }
            }
            else if(this._viewArea.y > this._totalArea.y)
            {
               this._viewArea.y = Math.max(_loc2_.y,this._totalArea.y);
               this._isUpDate = true;
            }
         }
         else if(this._cameraMode == CameraMode.FACING)
         {
            if(param1.x > this._viewArea.x + this._edgeRect.x)
            {
               if(this._viewArea.right < this._totalArea.right)
               {
                  if(param1.x > this._viewArea.right - this._edgeRect.width)
                  {
                     this._viewArea.x = param1.x - (this._viewArea.width - this._edgeRect.width);
                     if(this._viewArea.right > this._totalArea.right)
                     {
                        this._viewArea.x = this._totalArea.right - this._viewArea.width;
                     }
                     this._isUpDate = true;
                  }
               }
            }
            else if(this._viewArea.x > this._totalArea.x)
            {
               this._viewArea.x = param1.x - this._edgeRect.x;
               if(this._viewArea.x < this._totalArea.x)
               {
                  this._viewArea.x = this._totalArea.x;
               }
               this._isUpDate = true;
            }
            if(param1.y > this._viewArea.y + this._edgeRect.y)
            {
               if(this._viewArea.bottom < this._totalArea.bottom)
               {
                  if(param1.y > this._viewArea.bottom - this._edgeRect.height)
                  {
                     this._viewArea.y = param1.y - (this._viewArea.height - this._edgeRect.height);
                     if(this._viewArea.bottom > this._totalArea.bottom)
                     {
                        this._viewArea.y = this._totalArea.bottom - this._viewArea.height;
                     }
                     this._isUpDate = true;
                  }
               }
            }
            else if(this._viewArea.y > this._totalArea.y)
            {
               this._viewArea.y = param1.y - this._edgeRect.y;
               if(this._viewArea.y < this._totalArea.y)
               {
                  this._viewArea.y = this._totalArea.y;
               }
               this._isUpDate = true;
            }
         }
         if(this._isUpDate)
         {
            this.showArea(this._viewArea);
            this._mapModel.farLevel.x = this._viewArea.x;
            this._mapModel.farLevel.y = this._viewArea.y;
            this._mapModel.farNearLevel.x = this._viewArea.x * this._farMultiple;
            this._mapModel.farNearLevel.y = this._viewArea.y * this._farMultiple;
            this._mapModel.nearLevel.x = -this._viewArea.x * this._nearMultiple;
            if(MapManager.mapInfo.mapType == MapType.STAND)
            {
               SightManager.checkViewVisible();
               UserManager.checkViewVisible();
            }
         }
      }
      
      public function set cameraMode(param1:int) : void
      {
         if(param1 == CameraMode.FACING || param1 == CameraMode.FOLLOW)
         {
            this._cameraMode = param1;
         }
      }
      
      private function showArea(param1:Rectangle) : void
      {
         this._mapModel.root.x = -param1.x;
         this._mapModel.root.y = -param1.y;
      }
      
      public function scroll(param1:Number, param2:Number) : void
      {
         this._viewArea.x = param1;
         this._viewArea.y = param2;
         this.showArea(this._viewArea);
         this._mapModel.farLevel.x = this._viewArea.x;
         this._mapModel.farLevel.y = this._viewArea.y;
         this._mapModel.farNearLevel.x = this._viewArea.x * this._farMultiple;
         this._mapModel.farNearLevel.y = this._viewArea.y * this._farMultiple;
         this._mapModel.nearLevel.x = -this._viewArea.x * this._nearMultiple;
      }
      
      public function scrollTo(param1:Number, param2:Number, param3:Function = null) : void
      {
         this._callBack = param3;
         this._targetX = param1;
         this._targetY = param2;
         this.scrollStep();
         Tick.instance.addCallback(this.onCallBack);
      }
      
      private function scrollStep() : void
      {
         var _loc1_:Number = this._viewArea.x;
         var _loc2_:Number = this._viewArea.y;
         _loc1_ += (this._targetX - _loc1_) * 0.1;
         _loc2_ += (this._targetY - _loc2_) * 0.1;
         this.scroll(_loc1_,_loc2_);
      }
      
      private function onCallBack(param1:int) : void
      {
         if(this._viewArea == null)
         {
            Tick.instance.removeCallback(this.onCallBack);
            return;
         }
         if(Math.abs(this._viewArea.x - this._targetX) < 2 && Math.abs(this._viewArea.y - this._targetY) < 2 || KeyController.instance.isDownGongNeng())
         {
            if(!KeyController.instance.isDownGongNeng())
            {
               this.scroll(this._targetX,this._targetY);
            }
            Tick.instance.removeCallback(this.onCallBack);
            if(this._callBack != null)
            {
               this._callBack();
            }
         }
         else
         {
            this.scrollStep();
         }
      }
      
      private function setScrollRect(param1:Rectangle) : void
      {
         this._mapModel.root.x = -param1.x;
         this._mapModel.root.y = -param1.y;
      }
      
      private function onWalkEnter(param1:MoveEvent) : void
      {
         this.upDateForTotalAreaPoint(param1.pos);
      }
   }
}

