package com.gfp.core.ui.loading
{
   import com.gfp.core.controller.StageResizeController;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.map.MapManager;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.utils.getTimer;
   
   public class ExpDreamLoading extends TitleOnlyLoading
   {
      
      private var mRunComplete:Boolean = false;
      
      private var mTime:int;
      
      private var TOTAL_TIME:int = 1500;
      
      private var mTickMc:MovieClip;
      
      private var mCurrent:int;
      
      public function ExpDreamLoading(param1:DisplayObjectContainer, param2:String = "Loading...", param3:Boolean = false)
      {
         super(param1,param2,param3);
         this.mTickMc = new MovieClip();
      }
      
      override public function show() : void
      {
         super.show();
         this.mTickMc.addEventListener(Event.ENTER_FRAME,this.onTick);
         StageResizeController.instance.register(this.layout);
         this.mCurrent = getTimer();
         this.mTime = 0;
         this.layout();
      }
      
      private function onTick(param1:Event) : void
      {
         this.mTime = getTimer() - this.mCurrent;
         this.setPercent(this.mTime,this.TOTAL_TIME);
         if(this.mTime >= this.TOTAL_TIME)
         {
            this.mTickMc.removeEventListener(Event.ENTER_FRAME,this.onTick);
            this.mRunComplete = true;
            dispatchEvent(new Event(Event.COMPLETE));
         }
      }
      
      override public function setPercent(param1:Number, param2:Number) : void
      {
         if(this.mTime >= this.TOTAL_TIME)
         {
            this.mTime = this.TOTAL_TIME;
         }
         super.setPercent(this.mTime,this.TOTAL_TIME);
      }
      
      override public function hide() : void
      {
         super.hide();
         this.mTickMc.removeEventListener(Event.ENTER_FRAME,this.onTick);
         StageResizeController.instance.unregister(this.layout);
      }
      
      private function layout() : void
      {
         _loadingBar.x = LayerManager.stageWidth - 1200 >> 1;
         _loadingBar.y = (LayerManager.stageHeight - 660) * 0.5;
      }
      
      override protected function getLoadingBar() : MovieClip
      {
         return MapManager.currentMap.libManager.getMovieClip("LoadingBar");
      }
      
      public function get runComplete() : Boolean
      {
         return this.mRunComplete;
      }
   }
}

