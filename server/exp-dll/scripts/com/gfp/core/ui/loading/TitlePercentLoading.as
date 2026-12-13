package com.gfp.core.ui.loading
{
   import com.gfp.core.config.WordConfig;
   import com.gfp.core.controller.StageResizeController;
   import com.gfp.core.manager.LayerManager;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class TitlePercentLoading extends TitleOnlyLoading implements ILoading
   {
      
      private static const KEY:String = "titlePercentLoading";
      
      private var _bgMC:MovieClip;
      
      private var _barWidth:Number;
      
      private var _rect:Rectangle;
      
      private var _tipTxt:TextField;
      
      private var _timer:Timer;
      
      private var _tips:Array;
      
      private var _prevChangeTime:int = 0;
      
      private var _currentFrame:int = 1;
      
      public function TitlePercentLoading(param1:DisplayObjectContainer, param2:String = "Loading...", param3:Boolean = false)
      {
         var _loc4_:uint = 0;
         super(param1,param2,param3);
         this._tipTxt = loadingBar["tip_txt"];
         this._bgMC = loadingBar["bgMC"];
         if(this._bgMC)
         {
            _loc4_ = uint(Math.random() * 2) + 1;
            this._bgMC.gotoAndStop(_loc4_);
         }
         this._barWidth = _percentBar.width;
         this._rect = new Rectangle(0,0,0,_percentBar.height);
         this._tips = this.getTips();
         if(this._tips.length > 0)
         {
            this.onChangeTip(null);
            this._timer = new Timer(2000);
            this._timer.addEventListener(TimerEvent.TIMER,this.onChangeTip);
            this._timer.start();
         }
      }
      
      protected function getTips() : Array
      {
         return WordConfig.loading.concat();
      }
      
      private function onChangeTip(param1:TimerEvent) : void
      {
         var _loc2_:uint = 0;
         if(this._tips)
         {
            _loc2_ = Math.floor(Math.random() * this._tips.length);
            this._tipTxt.text = this._tips[_loc2_];
         }
      }
      
      override public function setPercent(param1:Number, param2:Number) : void
      {
         super.setPercent(param1,param2);
         _percentText.text = _percent + "%";
         this._rect.width = this._barWidth * (_percent / 100);
         _percentBar.scrollRect = this._rect;
      }
      
      override public function show() : void
      {
         super.show();
         var _loc1_:int = getTimer();
         if(_loc1_ - this._prevChangeTime > 5000)
         {
            this._prevChangeTime = _loc1_;
            this._currentFrame = int(Math.random() * _loadingBar.totalFrames) + 1;
         }
         _loadingBar.gotoAndStop(this._currentFrame);
         this.layout();
         StageResizeController.instance.register(this.layout);
      }
      
      override public function hide() : void
      {
         super.hide();
         StageResizeController.instance.unregister(this.layout);
      }
      
      private function layout() : void
      {
         _loadingBar.x = LayerManager.stageWidth - LayerManager.MAX_WIDTH >> 1;
         _loadingBar.y = (LayerManager.stageHeight - LayerManager.MAX_HEIGHT) * 0.5;
      }
      
      override public function set title(param1:String) : void
      {
         super.title = param1;
      }
      
      override public function destroy() : void
      {
         StageResizeController.instance.unregister(this.layout);
         _percentText = null;
         _percentBar = null;
         this._rect = null;
         this._tipTxt = null;
         if(this._timer)
         {
            this._timer.stop();
            this._timer.removeEventListener(TimerEvent.TIMER,this.onChangeTip);
         }
         this._timer = null;
         super.destroy();
      }
      
      override public function get key() : String
      {
         return KEY;
      }
   }
}

