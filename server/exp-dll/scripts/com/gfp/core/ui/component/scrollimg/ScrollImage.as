package com.gfp.core.ui.component.scrollimg
{
   import com.greensock.TweenLite;
   import com.greensock.easing.Expo;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getTimer;
   
   public class ScrollImage
   {
      
      private var _type:int = 0;
      
      private var _canShowArea:Rectangle;
      
      private var _imgList:Vector.<MovieClip>;
      
      private var _bindDataList:Vector.<Object>;
      
      private var _curRoundDataList:Vector.<Object>;
      
      private var _runStart:int = 0;
      
      private var _con:Sprite;
      
      private var _mask:Sprite;
      
      private var _curGrid:int;
      
      private var _gridParent:Sprite;
      
      private var _gap:int = 0;
      
      private var _size:int = 3;
      
      private var _runTime0:int;
      
      private var _imgLen:int;
      
      private var _movGridV:int;
      
      private var _posList:Vector.<Point>;
      
      private var _isStop:Boolean = false;
      
      private var _runDistance:int = 0;
      
      private var _runGrids:int = 0;
      
      private var _showStage:Stage;
      
      private var _displacementNum:Number = 0;
      
      private var _displacementUnit:Number = 0;
      
      private var _offtV:Number;
      
      private var _isRuning:Boolean;
      
      private var _gridHeight:int = 91;
      
      private var _runEndCallBack:Function;
      
      private var _targetObj:Object;
      
      private var _isGoTargetParse:Boolean = false;
      
      private var _scrollRoundCallBack:Function;
      
      private var _defaultV:int = 3;
      
      public function ScrollImage()
      {
         super();
      }
      
      public function setInfo(param1:int, param2:Rectangle, param3:Vector.<MovieClip>, param4:Vector.<Object>, param5:int, param6:Sprite) : void
      {
         this.type = param1;
         this.canShowArea = param2;
         this.imgList = param3;
         this._imgLen = this.imgList.length;
         this.bindDataList = param4;
         this.runStart = param5;
         this.con = param6;
         if(!this._mask)
         {
            this._mask = new Sprite();
         }
         if(!this._gridParent)
         {
            this._gridParent = new Sprite();
            this._posList = new Vector.<Point>();
            this.resert();
         }
         this._mask.cacheAsBitmap = true;
         this._mask.mouseChildren = this._mask.mouseEnabled = false;
         this._mask.graphics.clear();
         this._mask.graphics.beginFill(16711680,0);
         this._mask.graphics.drawRect(this.canShowArea.x - 5,this.canShowArea.y,this.canShowArea.width + 5,this.canShowArea.height);
         this._mask.graphics.endFill();
         this._gridParent.x = this.canShowArea.x;
         this._gridParent.y = this.canShowArea.y;
         this._gridParent.mask = this._mask;
      }
      
      public function show() : void
      {
         this.con.addChild(this._gridParent);
         this.con.addChild(this._mask);
      }
      
      public function resert() : void
      {
         var _loc2_:* = 0;
         var _loc4_:Point = null;
         if(this.runStart == this._imgLen)
         {
            this.runStart = this._imgLen - 1;
         }
         if(this.runStart < 0)
         {
            this.runStart = 0;
         }
         var _loc1_:int = 0;
         _loc2_ = this.runStart;
         while(_loc2_ < this._imgLen)
         {
            this.imgList[_loc2_].y = (this.gridHeight + this.gap) * _loc1_;
            this._gridParent.addChild(this.imgList[_loc2_]);
            _loc1_++;
            _loc2_++;
         }
         _loc2_ = this.runStart;
         while(_loc2_ > 0)
         {
            this.imgList[_loc2_].y = -this.gridHeight * _loc2_ - this.gap;
            this._gridParent.addChild(this.imgList[_loc2_]);
            _loc2_--;
         }
         var _loc3_:int = this._imgLen - this._size - (this._imgLen - this.runStart);
         this._posList.push(new Point(this.imgList[_loc2_].x,-this.gridHeight - this.gap));
         if(_loc3_ > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < this._imgLen)
            {
               this.imgList[_loc2_].y += this.gridHeight * _loc3_;
               this._gridParent.addChild(this.imgList[_loc2_]);
               _loc1_++;
               this.imgList[_loc2_].x = 0;
               _loc4_ = new Point(0,this.imgList[_loc2_].y);
               this._posList.push(_loc4_);
               this.imgList[_loc2_].bindData = this.bindDataList[_loc2_];
               if(_loc2_ > 0)
               {
                  this.imgList[_loc2_].preMc = this.imgList[_loc2_ - 1];
               }
               _loc2_++;
            }
         }
         else
         {
            _loc2_ = 0;
            while(_loc2_ < this._imgLen)
            {
               _loc4_ = new Point(0,this.imgList[_loc2_].y);
               this.imgList[_loc2_].bindData = this.bindDataList[_loc2_];
               this.imgList[_loc2_].x = 0;
               if(_loc2_ > 0)
               {
                  this.imgList[_loc2_].preMc = this.imgList[_loc2_ - 1];
               }
               this._posList.push(_loc4_);
               _loc2_++;
            }
         }
         this._movGridV = this._imgLen - this._size - this.runStart;
      }
      
      public function start(param1:Number = 600, param2:int = 5) : void
      {
         if(this._isRuning)
         {
            return;
         }
         this._isStop = false;
         if(!this._curRoundDataList)
         {
            this._curRoundDataList = new Vector.<Object>();
         }
         this._displacementUnit = 0;
         this.displacementNum = 0;
         this._runTime0 = getTimer();
         this._isRuning = true;
         TweenLite.to(this,param2,{
            "displacementNum":param1,
            "onUpdate":this.onTickHandler,
            "onComplete":this.onRunEnd,
            "ease":Expo.easeOut
         });
      }
      
      public function autoRun(param1:int = 3) : void
      {
         if(!this._curRoundDataList)
         {
            this._curRoundDataList = new Vector.<Object>();
         }
         this.offtV = param1;
         this._gridParent.addEventListener(Event.ENTER_FRAME,this.onTickHandler);
      }
      
      public function stopAutoRun() : void
      {
         this._gridParent.removeEventListener(Event.ENTER_FRAME,this.onTickHandler);
      }
      
      private function onRunEnd() : void
      {
         TweenLite.killTweensOf(this);
      }
      
      protected function onTickHandler(param1:Event = null) : void
      {
         var _loc3_:MovieClip = null;
         var _loc4_:int = 0;
         if(this.isStop)
         {
            return;
         }
         if(!param1)
         {
            if(this._displacementUnit != 0)
            {
               this.offtV = this.displacementNum - this._displacementUnit;
            }
            else
            {
               this.offtV = this.displacementNum;
            }
            this._displacementUnit = this.displacementNum;
         }
         var _loc2_:* = int(this._imgLen - 1);
         while(_loc2_ >= 0)
         {
            if(this.imgList[_loc2_].y >= this._posList[this._imgLen - 1].y + this.gridHeight)
            {
               if(this.scrollRoundCallBack != null)
               {
                  this.scrollRoundCallBack(this.imgList[_loc2_]);
               }
               this.imgList[_loc2_].y = this._posList[0].y;
               for each(_loc3_ in this.imgList)
               {
                  if(!_loc3_.preMc)
                  {
                     _loc3_.preMc = this.imgList[_loc2_];
                     this.imgList[_loc2_].preMc = null;
                     break;
                  }
               }
               if(!param1)
               {
                  _loc4_ = Math.floor(this.displacementNum / this.gridHeight);
               }
               else
               {
                  _loc4_ = Math.floor(this._runDistance / this.gridHeight);
               }
               if(_loc4_ - this._runGrids >= 1)
               {
                  this._runGrids = _loc4_;
               }
            }
            this.imgList[_loc2_].y += this.offtV;
            this.posFix();
            _loc2_--;
         }
         this._runDistance += this.offtV;
         if(this.offtV < this._defaultV && !param1)
         {
            this.onRunEnd();
            this.toGoTargetPos();
            this._isGoTargetParse = true;
         }
      }
      
      private function toGoTargetPos() : void
      {
         this.offtV = this._defaultV;
         this._gridParent.addEventListener(Event.ENTER_FRAME,this.onTickHandler);
      }
      
      private function posFix() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this._imgLen)
         {
            if(this._isGoTargetParse)
            {
               if(this.imgList[_loc1_].bindData == this.targetObj && Math.abs(this.imgList[_loc1_].y - this._posList[Math.ceil(this._imgLen / 2) - 1].y) <= 2)
               {
                  this._isGoTargetParse = false;
                  this._gridParent.removeEventListener(Event.ENTER_FRAME,this.onTickHandler);
                  this.stop();
                  if(this.runEndCallBack != null)
                  {
                     this._isRuning = false;
                     this.onRunEnd();
                     this.runEndCallBack();
                  }
                  return;
               }
            }
            if(this.imgList[_loc1_].preMc)
            {
               this.imgList[_loc1_].y = this.imgList[_loc1_].preMc.y + this.gridHeight;
            }
            _loc1_++;
         }
      }
      
      public function fastGoTargetPos() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this._imgLen)
         {
            if(this.imgList[_loc1_].bindData == this.targetObj && Math.abs(this.imgList[_loc1_].y - this._posList[Math.ceil(this._imgLen / 2) - 1].y) <= 2)
            {
               return;
            }
            this.imgList[_loc1_].y += 1;
            if(this.imgList[_loc1_].y >= this._posList[this._imgLen - 1].y + this.gridHeight)
            {
               this.imgList[_loc1_].y = this._posList[0].y;
            }
            _loc1_++;
         }
         this.fastGoTargetPos();
      }
      
      private function operCurRndData() : Object
      {
         var _loc1_:int = this._bindDataList.length - this._runGrids;
         this._curRoundDataList.length = 0;
         if(_loc1_ < 0)
         {
            _loc1_ = this._runGrids % this._bindDataList.length;
         }
         return this._bindDataList[_loc1_];
      }
      
      public function destroy() : void
      {
         var _loc1_:MovieClip = null;
         this._gridParent.removeEventListener(Event.ENTER_FRAME,this.onTickHandler);
         TweenLite.killTweensOf(this);
         this._gridParent.parent.removeChild(this._gridParent);
         this._gridParent = null;
         this.canShowArea = null;
         for each(_loc1_ in this.imgList)
         {
            _loc1_.parent.removeChild(_loc1_);
            _loc1_ = null;
         }
         this.imgList = null;
         this.bindDataList = null;
         this._mask.parent.removeChild(this._mask);
         this._mask.graphics.clear();
         this._mask = null;
         this._posList = null;
         this._isRuning = false;
      }
      
      public function stop() : void
      {
         this.isStop = true;
      }
      
      public function goOn() : void
      {
         this.isStop = false;
      }
      
      public function get type() : int
      {
         return this._type;
      }
      
      public function set type(param1:int) : void
      {
         this._type = param1;
      }
      
      public function get canShowArea() : Rectangle
      {
         return this._canShowArea;
      }
      
      public function set canShowArea(param1:Rectangle) : void
      {
         this._canShowArea = param1;
      }
      
      public function get imgList() : Vector.<MovieClip>
      {
         return this._imgList;
      }
      
      public function set imgList(param1:Vector.<MovieClip>) : void
      {
         this._imgList = param1;
      }
      
      public function get runStart() : int
      {
         return this._runStart;
      }
      
      public function set runStart(param1:int) : void
      {
         this._runStart = param1;
      }
      
      public function get con() : Sprite
      {
         return this._con;
      }
      
      public function set con(param1:Sprite) : void
      {
         this._con = param1;
      }
      
      public function get mask() : Sprite
      {
         return this._mask;
      }
      
      public function get bindDataList() : Vector.<Object>
      {
         return this._bindDataList;
      }
      
      public function set bindDataList(param1:Vector.<Object>) : void
      {
         this._bindDataList = param1;
      }
      
      public function get gridParent() : Sprite
      {
         return this._gridParent;
      }
      
      public function set gridParent(param1:Sprite) : void
      {
         this._gridParent = param1;
      }
      
      public function get gap() : int
      {
         return this._gap;
      }
      
      public function set gap(param1:int) : void
      {
         this._gap = param1;
      }
      
      public function get size() : int
      {
         return this._size;
      }
      
      public function set size(param1:int) : void
      {
         this._size = param1;
      }
      
      public function get isStop() : Boolean
      {
         return this._isStop;
      }
      
      public function set isStop(param1:Boolean) : void
      {
         this._isStop = param1;
      }
      
      public function get showStage() : Stage
      {
         return this._showStage;
      }
      
      public function set showStage(param1:Stage) : void
      {
         this._showStage = param1;
      }
      
      public function get displacementNum() : Number
      {
         return this._displacementNum;
      }
      
      public function set displacementNum(param1:Number) : void
      {
         this._displacementNum = param1;
      }
      
      public function get offtV() : Number
      {
         return this._offtV;
      }
      
      public function set offtV(param1:Number) : void
      {
         this._offtV = param1;
      }
      
      public function get isRuning() : Boolean
      {
         return this._isRuning;
      }
      
      public function get gridHeight() : int
      {
         return this._gridHeight;
      }
      
      public function set gridHeight(param1:int) : void
      {
         this._gridHeight = param1;
      }
      
      public function get runEndCallBack() : Function
      {
         return this._runEndCallBack;
      }
      
      public function set runEndCallBack(param1:Function) : void
      {
         this._runEndCallBack = param1;
      }
      
      public function get targetObj() : Object
      {
         return this._targetObj;
      }
      
      public function set targetObj(param1:Object) : void
      {
         this._targetObj = param1;
      }
      
      public function get scrollRoundCallBack() : Function
      {
         return this._scrollRoundCallBack;
      }
      
      public function set scrollRoundCallBack(param1:Function) : void
      {
         this._scrollRoundCallBack = param1;
      }
   }
}

